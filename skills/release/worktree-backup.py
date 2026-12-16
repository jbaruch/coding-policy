#!/usr/bin/env python3
"""Back up a worktree before cleanup removes it, list backups, restore one.

`lib/prune-worktrees.sh` removes an idle worktree whose commits origin holds
or whose HEAD landed on origin's default branch. When that worktree still
holds uncommitted work, or commits only it holds (a squash-landed HEAD), it
first calls `create` here. What a backup holds and how it is restored is one
answer per worktree, so it lives here (`rules/script-delegation.md`).

`create` moves the work out instead of copying it: `git stash push
--include-untracked` takes every staged, unstaged and untracked change out of
the worktree into one commit in a single git operation, so nothing written
before it is missed. The worktree is then clean. Right before removing it,
the caller runs `verify`, which fails when any entry changed since, ignored
files, empty directories and permission-only changes included (compared by
a digest of every entry's path, type, permission bits, size and mtime). The caller then removes it
with a plain `git worktree remove`, which git also refuses for new changes.
On either failure the caller runs `reapply`, which puts the work back.

A backup is a directory `<root>/<repo>/<id>/`, mode 0700, where <root> is
$PRUNE_BACKUP_ROOT or ~/.worktree-backups and <id> is
`<UTC yyyymmddTHHMMSSZ>-<worktree name>-<short head>`. It holds:
  manifest.json  written last; a directory without a valid one is reported
                 by `list` and refused by `restore`. Schema version 1:
                 {"schema_version": 1, "id": <the directory name, format
                 above>, "created": <yyyy-mm-ddTHH:MM:SSZ>, "repository": <shared
                 checkout>, "worktree": <path>, "branch": <name>|null,
                 "head": <sha>, "head_ref", "stash": <sha>|null,
                 "stash_ref": <ref>|null, "untracked": [{"path", "mode"}],
                 "ignored": [{"path", "mode"}], "ignored_skipped": <int>,
                 "tree_digest": <sha256 hex>}
                 tree_digest covers every entry under the worktree but
                 .git (path, type, permission bits, size, mtime), taken
                 right after the stash; `verify` compares against it.
                 untracked lists every untracked directory (empty ones
                 included) and non-symlink file with its full permission
                 bits; the stash keeps only files, with git's 0644/0755, so
                 reapply and restore recreate the directories and set every
                 mode again. Every path is relative and normalized: no
                 empty, "." or ".." segment and no NUL.
  ignored/       small ignored files at their relative paths, mode 0600 here,
                 their own mode recorded and reapplied on restore; symlinks
                 are copied as symlinks, never followed.
In the repository, `refs/worktree-backups/<id>/head` keeps HEAD and
`refs/worktree-backups/<id>/stash` keeps the stash commit, so git's garbage
collection keeps both. The stash entry `create` pushed is found by its
unique tag (`worktree-backup <id>`), never by its position. Once the backup's
own ref holds it, it is removed from refs/stash only when it is the sole
entry there, by one compare-and-swap `git update-ref -d refs/stash <sha>`:
git has no atomic way to drop one entry among others. Otherwise it stays,
reported, and `expire` tries again.

Limits (constants below): every untracked file must fit UNTRACKED_BYTES and
UNTRACKED_FILES, or nothing is changed and `create` exits 3, so the caller
keeps the worktree. Ignored files are reproducible by the ignore's own claim:
only regular files or symlinks up to IGNORED_FILE_BYTES, outside CACHE_DIRS,
up to IGNORED_FILES and IGNORED_BYTES in all, are copied; the rest are
counted in ignored_skipped. A worktree holding a socket, FIFO or device
anywhere outside .git is refused before anything changes (exit 5): no backup
can hold one, and removal would delete it. A worktree or backup root inside
cloud-synced
storage (~/Library/CloudStorage, ~/Library/Mobile Documents), by its
resolved path, is refused.

`expire` deletes every backup created more than RETENTION_DAYS (30) days ago,
restored or not (operator decision, 2026-12-16): its tagged refs/stash entry
when it is the sole entry there (as above; otherwise the entry stays and the
row says so in "stash_entry"), its refs (compare-and-swap `update-ref -d`),
then its directory. A directory without
a valid manifest goes by its modification time. Anything that cannot be
removed safely is kept and named. `lib/prune-worktrees.sh` runs it on every
live run.

Contract:
  argv  : create <shared> <worktree> [--branch <name>] --head <sha>
          verify <backup-dir> <worktree>
          reapply <backup-dir> <worktree>
          list
          expire [--dry-run] [--now <epoch seconds>]
          restore <backup-dir> [--to <path>]
  stdout: create  {"status": "created", "dir", "id", "head_ref",
                   "stash_ref"|null, "ignored": <int>, "ignored_skipped"}
                  or, exit 3, {"status": "too-large", "untracked_bytes",
                   "untracked_files", "limit_bytes", "limit_files"}
                  or, exit 5, {"status": "unsupported", "entries": [<rel>,
                   at most 10], "count": <int>}
          verify  {"unchanged": true} or, exit 4, {"unchanged": false, "why"}
          reapply {"reapplied": <worktree>, "stash_applied": bool}
          list    {"root", "backups": [<manifest + "dir">],
                   "invalid": [{"dir", "error"}]}
          expire  {"retention_days": 30, "dry_run": bool,
                   "expired": [{"dir", "id", "created"[, "stash_entry"]}],
                   "failed": [{"dir", "id", "created", "error"}]}
                  (id and created are null for an invalid directory;
                  stash_entry says why a tagged refs/stash entry stays;
                  exit 1 when anything failed)
          restore {"restored": <path>, "branch": <name>|null,
                   "stash_applied": bool, "ignored": <int>}
  stderr: diagnostics only; file contents are never printed.
  exit  : 0 done; 1 failure, with what was undone and what remains named
          (a create that fails after its stash puts the work back first, and
          keeps its refs and directory if it cannot); 2 usage; 3 create
          refused: untracked files exceed the limits, nothing changed;
          4 verify: the worktree changed since its backup; 5 create
          refused: the worktree holds a socket, FIFO or device, nothing
          changed.
"""

import argparse
import datetime
import hashlib
import json
import os
import re
import shutil
import stat
import subprocess
import sys

SCHEMA_VERSION = 1
#: A backup nobody restored within this many days is deleted by `expire`
#: (operator decision, 2026-12-16: "if nobody asked for it, it can go").
RETENTION_DAYS = 30
UNTRACKED_BYTES = 50 * 1024 * 1024
UNTRACKED_FILES = 5000
IGNORED_FILE_BYTES = 64 * 1024
IGNORED_FILES = 2000
IGNORED_BYTES = 20 * 1024 * 1024
#: Ignored directories that only hold rebuildable caches or dependencies.
CACHE_DIRS = frozenset({"node_modules", ".venv", "venv", "__pycache__", ".pytest_cache", ".mypy_cache",
                        ".ruff_cache", ".tox", ".gradle", ".next", "dist", "build", "target", ".cache"})
CLOUD_DIRS = (os.path.join("~", "Library", "CloudStorage"), os.path.join("~", "Library", "Mobile Documents"))
REF_PREFIX = "refs/worktree-backups"
SHA = re.compile(r"^[0-9a-f]{40}([0-9a-f]{24})?$")
#: <UTC yyyymmddTHHMMSSZ>-<worktree name>-<12 hex of HEAD>
ID_FORMAT = re.compile(r"\d{8}T\d{6}Z-[A-Za-z0-9_-][A-Za-z0-9._-]*-[0-9a-f]{12}")


class Failure(Exception):
    """Exit 1 with this message."""


class Retained(Failure):
    """A failure after which nothing is undone, because the work's location is uncertain."""


def run_git(cwd, *args):
    return subprocess.run(["git", "-c", "core.hooksPath=/dev/null", "-C", cwd, *args], capture_output=True)


def git(cwd, *args):
    done = run_git(cwd, *args)
    if done.returncode != 0:
        err = done.stderr.decode("utf-8", "replace").strip().splitlines()
        raise Failure(f"git {' '.join(args[:2])} in {cwd} failed (exit {done.returncode}): {err[-1] if err else 'no message'}")
    return done.stdout.decode("utf-8", "surrogateescape")


def resolve(cwd, ref):
    """The object <ref> names, None when it names nothing; Failure on any other git error."""
    done = run_git(cwd, "rev-parse", "--verify", "--quiet", "--end-of-options", ref)
    if done.returncode == 0:
        return done.stdout.decode("ascii", "replace").strip()
    if done.returncode == 1 and not done.stderr.strip():
        return None
    err = done.stderr.decode("utf-8", "replace").strip().splitlines()
    raise Failure(f"git rev-parse {ref} in {cwd} failed (exit {done.returncode}): {err[-1] if err else 'no message'}")


def unreadable(error):
    """os.walk's error hook: a directory a scan cannot read fails the scan
    instead of being skipped, so no check passes on a partial tree."""
    raise Failure(f"cannot read {error.filename}: {error.strerror}")


def in_cloud(path):
    real = os.path.realpath(path)
    for cloud in CLOUD_DIRS:
        expanded = os.path.expanduser(cloud)
        for root in {expanded, os.path.realpath(expanded)}:
            if real == root or real.startswith(root.rstrip(os.sep) + os.sep):
                return True
    return False


def backup_root():
    return os.path.abspath(os.environ.get("PRUNE_BACKUP_ROOT") or os.path.expanduser("~/.worktree-backups"))


def private_dir(path):
    os.makedirs(path, mode=0o700, exist_ok=True)
    os.chmod(path, 0o700)


def others(worktree, ignored):
    extra = ["--ignored"] if ignored else []
    listing = git(worktree, "ls-files", "-z", "--others", "--exclude-standard", *extra)
    return [rel for rel in listing.split("\0") if rel]


def ignored_digest(worktree):
    """A digest of every ignored file's path, type, size, mode and mtime."""
    digest = hashlib.sha256()
    for rel in sorted(others(worktree, ignored=True)):
        try:
            st = os.lstat(os.path.join(worktree, rel))
        except FileNotFoundError:
            continue
        digest.update(f"{rel}\0{st.st_mode}\0{st.st_size}\0{st.st_mtime_ns}\n".encode("utf-8", "surrogateescape"))
    return digest.hexdigest()


def untracked_dirs(worktree):
    """Every directory no tracked file is under, empty ones included, with its mode.

    The stash keeps files, not directories: empty ones vanish and the rest
    come back with the umask's mode, so both are recorded here.
    """
    listing = git(worktree, "ls-files", "-z", "--others", "--exclude-standard", "--directory")
    found = []
    for top in (rel.rstrip("/") for rel in listing.split("\0") if rel.endswith("/")):
        for current, dirs, _files in os.walk(os.path.join(worktree, top), followlinks=False, onerror=unreadable):
            found.append({"path": os.path.relpath(current, worktree), "mode": stat.S_IMODE(os.lstat(current).st_mode)})
            dirs.sort()
    return found


def tree_digest(worktree):
    """A digest of every entry under the worktree but its .git: path, type,
    permission bits, size and mtime, for files, directories and symlinks
    alike, so empty directories and permission-only changes count."""
    digest = hashlib.sha256()
    for current, dirs, files in os.walk(worktree, followlinks=False, onerror=unreadable):
        dirs.sort()
        if current == worktree and ".git" in files:
            files = [name for name in files if name != ".git"]
        for name in sorted(dirs + files):
            path = os.path.join(current, name)
            try:
                st = os.lstat(path)
            except FileNotFoundError:
                continue
            rel = os.path.relpath(path, worktree)
            digest.update(f"{rel}\0{st.st_mode}\0{st.st_size}\0{st.st_mtime_ns}\n".encode("utf-8", "surrogateescape"))
    return digest.hexdigest()


#: The most unsupported entries named in a refusal.
NAMED = 10


def special_entries(worktree):
    """Entries a backup cannot hold (sockets, FIFOs, devices), anywhere but .git."""
    found = []
    for current, dirs, files in os.walk(worktree, followlinks=False, onerror=unreadable):
        if current == worktree:
            dirs[:] = [d for d in dirs if d != ".git"]
        for name in files:
            mode = os.lstat(os.path.join(current, name)).st_mode  # once per entry
            if not (stat.S_ISREG(mode) or stat.S_ISLNK(mode)):
                found.append(os.path.relpath(os.path.join(current, name), worktree))
    return sorted(found)


def choose(worktree):
    """(untracked modes, ignored files to copy, skipped count), or a refusal."""
    special = special_entries(worktree)
    if special:
        return None, {"status": "unsupported", "entries": special[:NAMED], "count": len(special)}
    untracked = others(worktree, ignored=False)
    modes, total = untracked_dirs(worktree), 0
    for rel in untracked:
        st = os.lstat(os.path.join(worktree, rel))
        total += st.st_size
        if not stat.S_ISLNK(st.st_mode):
            modes.append({"path": rel, "mode": stat.S_IMODE(st.st_mode)})
    if total > UNTRACKED_BYTES or len(untracked) > UNTRACKED_FILES:
        return None, {"status": "too-large", "untracked_bytes": total, "untracked_files": len(untracked),
                      "limit_bytes": UNTRACKED_BYTES, "limit_files": UNTRACKED_FILES}
    chosen, skipped, used = [], 0, 0
    for rel in others(worktree, ignored=True):
        st = os.lstat(os.path.join(worktree, rel))
        if (CACHE_DIRS.intersection(rel.split("/")[:-1]) or st.st_size > IGNORED_FILE_BYTES
                or len(chosen) >= IGNORED_FILES or used + st.st_size > IGNORED_BYTES):
            skipped += 1
            continue
        chosen.append({"path": rel, "mode": stat.S_IMODE(st.st_mode)})
        used += st.st_size
    return (modes, chosen, skipped), None


def copy_file(src, dst, mode):
    os.makedirs(os.path.dirname(dst), mode=0o700, exist_ok=True)
    if os.path.islink(src):
        os.symlink(os.readlink(src), dst)
    else:
        shutil.copyfile(src, dst, follow_symlinks=False)
        os.chmod(dst, mode)


def stash_entries(worktree):
    """Every refs/stash entry as (sha, subject), newest first."""
    if resolve(worktree, "refs/stash") is None:
        return []
    listing = git(worktree, "log", "-g", "--format=%H%x00%gs", "refs/stash")
    return [tuple(line.split("\0", 1)) for line in listing.splitlines() if "\0" in line]


def own_stash(worktree, ident):
    """The sha of the one entry tagged with <ident>, or None; Failure if tagged twice."""
    tag = f"worktree-backup {ident}"
    mine = [sha for sha, subject in stash_entries(worktree) if subject.endswith(tag)]
    if len(mine) > 1:
        raise Failure(f"refs/stash holds {len(mine)} entries tagged {tag!r}")
    return mine[0] if mine else None


def drop_entry(repo, sha):
    """Delete this backup's refs/stash entry only when it is the sole entry,
    with one compare-and-swap `git update-ref -d refs/stash <sha>`: git has
    no atomic way to drop one entry among others, and dropping by index can
    delete an entry a concurrent push shifted under it. Return None when it
    is gone, else why it stays and how to drop it by hand."""
    entries = stash_entries(repo)
    if not any(each == sha for each, _subject in entries):
        return None
    keep = (f"its stash entry {sha} stays in refs/stash; drop it by hand with `git -C {repo} stash drop "
            f"stash@{{<n>}}` after finding <n> in `git -C {repo} stash list`")
    if [each for each, _subject in entries] != [sha]:
        return keep + " (other entries share refs/stash, so it is not dropped automatically)"
    if run_git(repo, "update-ref", "-d", "refs/stash", sha).returncode != 0:
        return keep + " (refs/stash moved while it was being dropped)"
    return None


def undo(worktree, refs, target, stash, untracked=()):
    """Undo a failed create; return what could not be undone."""
    left = []
    restored = True
    if stash:
        # Only a stash moved anything out; without one, nothing is touched.
        try:
            apply_stash(worktree, {"stash": stash, "untracked": list(untracked)})
        except (Failure, OSError):
            restored = False
    if stash and not restored:
        left.append(f"the worktree's changes are not back in place; they stay in commit {stash}, under "
                    f"{', '.join(refs) or 'refs/stash'}, with the backup directory {target}: "
                    f"run `git -C {worktree} stash apply --index {stash}`")
        return left
    for ref in refs:
        if run_git(worktree, "update-ref", "-d", ref).returncode != 0:
            left.append(f"ref {ref} remains")
    try:
        shutil.rmtree(target)
    except OSError as exc:
        left.append(f"directory {target} remains: {exc}")
    return left


def create(shared, worktree, branch, head):
    root = backup_root()
    for path in (worktree, root):
        if in_cloud(path):
            raise Failure(f"{path} resolves into cloud-synced storage; refusing to back up there")
    resolved = resolve(worktree, f"{head}^{{commit}}")
    if not resolved or resolve(worktree, "HEAD^{commit}") != resolved:
        raise Failure(f"HEAD of {worktree} is not {head}; judge it again")
    picked, refusal = choose(worktree)
    if refusal or picked is None:
        return (5 if refusal and refusal["status"] == "unsupported" else 3), refusal
    untracked_modes, ignored, skipped = picked
    common = git(shared, "rev-parse", "--path-format=absolute", "--git-common-dir").strip()
    repo = os.path.basename(os.path.dirname(common) if os.path.basename(common) == ".git" else common)
    name = re.sub(r"[^A-Za-z0-9._-]", "_", os.path.basename(worktree.rstrip("/"))).strip(".") or "worktree"
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    ident = f"{stamp}-{name}-{resolved[:12]}"
    target = os.path.join(root, re.sub(r"[^A-Za-z0-9._-]", "_", repo) or "repo", ident)
    private_dir(root)
    private_dir(os.path.dirname(target))
    os.mkdir(target, 0o700)
    refs, stash, warnings = [], None, []
    try:
        head_ref = f"{REF_PREFIX}/{ident}/head"
        git(worktree, "update-ref", head_ref, resolved)
        refs.append(head_ref)
        snapshot = ignored_digest(worktree)
        for entry in ignored:
            copy_file(os.path.join(worktree, entry["path"]), os.path.join(target, "ignored", entry["path"]), 0o600)
        if ignored_digest(worktree) != snapshot:
            raise Failure("ignored files changed while they were being copied; judge it again")
        pushed = run_git(worktree, "-c", "user.name=worktree-backup", "-c", "user.email=worktree-backup@localhost",
                         "stash", "push", "--quiet", "--include-untracked", "-m", f"worktree-backup {ident}")
        # Found by its unique tag, never by the shared stack's top: another
        # push may land between these commands.
        try:
            stash = own_stash(worktree, ident)
        except Failure as exc:
            # The push may have moved the work out; nothing is undone, so it
            # stays findable under its tag.
            raise Retained(f"{exc}; nothing was undone. The work may now be only in refs/stash, tagged "
                           f"'worktree-backup {ident}': find it with `git -C {worktree} stash list` and apply it with "
                           f"`git -C {worktree} stash apply --index stash@{{<n>}}`. Also retained: HEAD under "
                           f"{head_ref} and the backup directory {target} (no manifest). Once the work is back, "
                           f"remove them with `git -C {worktree} update-ref -d {head_ref}` and `rm -r {target}`") from exc
        if pushed.returncode != 0:
            err = pushed.stderr.decode("utf-8", "replace").strip().splitlines()
            raise Failure(f"git stash push failed (exit {pushed.returncode}): {err[-1] if err else 'no message'}")
        stash_ref = None
        if stash:
            stash_ref = f"{REF_PREFIX}/{ident}/stash"
            git(worktree, "update-ref", stash_ref, stash)
            refs.append(stash_ref)
            # Dropped from refs/stash only once manifest.json is in place:
            # a run killed before that still finds the work there.
        # After the stash the worktree holds only tracked, unchanged files and
        # ignored ones; verify compares against this.
        after_stash = tree_digest(worktree)
        manifest = {"schema_version": SCHEMA_VERSION, "id": ident,
                    "created": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                    "repository": os.path.abspath(shared), "worktree": os.path.abspath(worktree),
                    "branch": branch or None, "head": resolved, "head_ref": head_ref, "stash": stash,
                    "stash_ref": stash_ref, "untracked": untracked_modes, "ignored": ignored,
                    "ignored_skipped": skipped, "tree_digest": after_stash}
        partial = os.path.join(target, "manifest.json.tmp")
        with open(partial, "w", encoding="utf-8") as handle:
            json.dump(manifest, handle, indent=1, sort_keys=True)
        os.chmod(partial, 0o600)
        os.replace(partial, os.path.join(target, "manifest.json"))
        if stash:
            warning = drop_entry(worktree, stash)
            if warning:
                warnings.append(warning)
    except Retained:
        raise
    except (Failure, OSError) as exc:
        left = undo(worktree, refs, target, stash, untracked_modes)
        if stash and not left and any(each == stash for each, _subject in stash_entries(worktree)):
            left.append(f"its stash entry stays in refs/stash, tagged 'worktree-backup {ident}' (the work is back in "
                        f"place, so it is a duplicate): drop it with `git -C {worktree} stash drop stash@{{<n>}}` "
                        f"after finding <n> with `git -C {worktree} stash list`")
        raise Failure(f"backup of {worktree} failed: {exc}; "
                      + ("undone completely" if not left else "undone except: " + "; ".join(left))) from exc
    for warning in warnings:
        print(f"worktree-backup: {warning}", file=sys.stderr)
    return 0, {"status": "created", "dir": target, "id": ident, "head_ref": head_ref, "stash_ref": stash_ref,
               "ignored": len(ignored), "ignored_skipped": skipped}


def is_sha(value):
    return isinstance(value, str) and bool(SHA.match(value))


def load_manifest(target):
    """The validated manifest of <target>; Failure names what is wrong."""
    path = os.path.join(target, "manifest.json")
    try:
        with open(path, encoding="utf-8") as handle:
            manifest = json.load(handle)
    except FileNotFoundError as exc:
        raise Failure(f"{target} has no manifest.json; it is not a complete backup") from exc
    except ValueError as exc:
        raise Failure(f"{path} is not valid JSON: {exc}") from exc
    if not isinstance(manifest, dict) or type(manifest.get("schema_version")) is not int \
            or manifest["schema_version"] != SCHEMA_VERSION:
        raise Failure(f"{path} is not schema_version {SCHEMA_VERSION}; this script reads only that version")
    def relative(p):
        parts = p.split("/") if isinstance(p, str) else []
        return bool(parts) and "\0" not in p and all(part not in ("", ".", "..") for part in parts)

    def entries(v):
        return isinstance(v, list) and all(
            isinstance(e, dict) and set(e) == {"path", "mode"} and relative(e["path"])
            and type(e["mode"]) is int and 0 <= e["mode"] <= 0o7777 for e in v)

    def ident_ok(v):
        if not isinstance(v, str) or not ID_FORMAT.fullmatch(v):
            return False
        try:
            datetime.datetime.strptime(v[:16], "%Y%m%dT%H%M%SZ")
        except ValueError:
            return False
        return True

    def timestamp(v):
        if not isinstance(v, str) or not re.fullmatch(r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z", v):
            return False
        try:
            datetime.datetime.strptime(v, "%Y-%m-%dT%H:%M:%SZ")
        except (TypeError, ValueError):
            return False
        return True

    checks = {
        "id": ident_ok,
        "created": timestamp,
        "repository": lambda v: isinstance(v, str) and os.path.isabs(v),
        "worktree": lambda v: isinstance(v, str) and os.path.isabs(v),
        "branch": lambda v: v is None or (isinstance(v, str) and bool(v)),
        "head": is_sha,
        "head_ref": lambda v: isinstance(v, str) and v.startswith(REF_PREFIX + "/"),
        "stash": lambda v: v is None or is_sha(v),
        "stash_ref": lambda v: v is None or (isinstance(v, str) and v.startswith(REF_PREFIX + "/")),
        "untracked": entries,
        "ignored": entries,
        "ignored_skipped": lambda v: type(v) is int and v >= 0,
        "tree_digest": lambda v: isinstance(v, str) and bool(re.fullmatch(r"[0-9a-f]{64}", v)),
    }
    bad = [key for key, ok in checks.items() if not ok(manifest.get(key))]
    if bad or (manifest["stash"] is None) != (manifest["stash_ref"] is None):
        raise Failure(f"{path} has missing or malformed fields: {', '.join(bad) or 'stash and stash_ref disagree'}")
    return manifest


def verified_refs(repo, manifest):
    """Refuse when a recalled ref no longer names the commit the manifest recorded."""
    for ref_key, sha_key in (("head_ref", "head"), ("stash_ref", "stash")):
        if manifest[ref_key] is None:
            continue
        now = resolve(repo, manifest[ref_key])
        if now != manifest[sha_key]:
            raise Failure(f"{manifest[ref_key]} now names {now or 'nothing'}, not the recorded {manifest[sha_key]}; "
                          f"the backup's {sha_key} is not reachable through it, so nothing was restored")


def apply_stash(worktree, manifest):
    """Apply the backup's stash, recreate empty untracked directories, then
    give every untracked file and directory its recorded mode, deepest first."""
    applied = manifest["stash"] is not None
    if applied:
        git(worktree, "stash", "apply", "--index", manifest["stash"])
    for entry in sorted(manifest["untracked"], key=lambda e: e["path"].count("/"), reverse=True):
        path = os.path.join(worktree, entry["path"])
        if not os.path.lexists(path):
            os.makedirs(path, exist_ok=True)  # an empty untracked directory
        if not os.path.islink(path):
            os.chmod(path, entry["mode"])
    return applied


def reapply(target, worktree):
    manifest = load_manifest(target)
    verified_refs(worktree, manifest)
    return {"reapplied": os.path.abspath(worktree), "stash_applied": apply_stash(worktree, manifest)}


def verify(target, worktree):
    """Exit 4 unless every entry of the worktree is as it was right after the backup."""
    manifest = load_manifest(target)
    if tree_digest(worktree) != manifest["tree_digest"]:
        return 4, {"unchanged": False,
                   "why": "a file, directory or permission changed since the backup, ignored files included"}
    return 0, {"unchanged": True}


def expire_refs(repo, manifest, row, problems):
    """Remove an expiring backup's stash entry (when it is the sole one) and
    its refs, compare-and-swap; note why anything stays."""
    if manifest["stash"]:
        left = drop_entry(repo, manifest["stash"])
        if left:
            row["stash_entry"] = left
    for ref_key, sha_key in (("head_ref", "head"), ("stash_ref", "stash")):
        if manifest[ref_key]:
            done = run_git(repo, "update-ref", "-d", manifest[ref_key], manifest[sha_key])
            if done.returncode != 0 and resolve(repo, manifest[ref_key]) is not None:
                problems.append(f"{manifest[ref_key]} moved; left in place")


def expire(now, dry_run):
    """Delete every backup created more than RETENTION_DAYS ago: its
    refs/stash entry, its refs (compare-and-swap) and its directory. An
    invalid backup directory goes by its modification time."""
    cutoff = now - RETENTION_DAYS * 86400
    expired, failed = [], []
    listing = list_backups()
    for manifest in listing["backups"]:
        created = datetime.datetime.strptime(manifest["created"], "%Y-%m-%dT%H:%M:%SZ").replace(
            tzinfo=datetime.timezone.utc).timestamp()
        if created > cutoff:
            continue
        row = {"dir": manifest["dir"], "id": manifest["id"], "created": manifest["created"]}
        if dry_run:
            expired.append(row)
            continue
        repo, problems = manifest["repository"], []
        try:
            if os.path.isdir(repo):
                expire_refs(repo, manifest, row, problems)
        except Failure as exc:
            problems.append(str(exc))
        if problems:
            failed.append({**row, "error": "; ".join(problems) + "; the directory is kept"})
            continue
        try:
            shutil.rmtree(manifest["dir"])
        except OSError as exc:
            failed.append({**row, "error": f"directory not removed: {exc}"})
            continue
        expired.append(row)
    for bad in listing["invalid"]:
        try:
            if os.lstat(bad["dir"]).st_mtime > cutoff:
                continue
            row = {"dir": bad["dir"], "id": None, "created": None}
            if not dry_run:
                shutil.rmtree(bad["dir"])
            expired.append(row)
        except OSError as exc:
            failed.append({"dir": bad["dir"], "id": None, "created": None, "error": f"directory not removed: {exc}"})
    return {"retention_days": RETENTION_DAYS, "dry_run": dry_run, "expired": expired, "failed": failed}


def list_backups():
    root = backup_root()
    found, invalid = [], []
    if os.path.isdir(root):
        for repo in sorted(os.listdir(root)):
            repo_dir = os.path.join(root, repo)
            if not os.path.isdir(repo_dir) or os.path.islink(repo_dir):
                continue
            for ident in sorted(os.listdir(repo_dir)):
                target = os.path.join(repo_dir, ident)
                try:
                    found.append({**load_manifest(target), "dir": target})
                except (Failure, OSError) as exc:
                    invalid.append({"dir": target, "error": str(exc)})
    return {"root": root, "backups": found, "invalid": invalid}


def restore(target, to):
    manifest = load_manifest(target)
    repo = manifest["repository"]
    verified_refs(repo, manifest)
    dest = os.path.abspath(to or manifest["worktree"])
    if os.path.lexists(dest):
        raise Failure(f"{dest} already exists; pass --to <free path>")
    for entry in manifest["ignored"]:
        if not os.path.lexists(os.path.join(target, "ignored", entry["path"])):
            raise Failure(f"{target}/ignored/{entry['path']} is missing; the backup is damaged, nothing was restored")
    branch = manifest["branch"]
    if branch and resolve(repo, f"refs/heads/{branch}") is None:
        git(repo, "worktree", "add", "-b", branch, dest, manifest["head"])
    else:
        git(repo, "worktree", "add", "--detach", dest, manifest["head"])
        branch = None
    apply_stash(dest, manifest)
    for entry in manifest["ignored"]:
        dst = os.path.join(dest, entry["path"])
        if os.path.lexists(dst):
            raise Failure(f"{entry['path']} already exists in {dest}; restore stopped before overwriting it")
        copy_file(os.path.join(target, "ignored", entry["path"]), dst, entry["mode"])
    return {"restored": dest, "branch": branch, "stash_applied": manifest["stash"] is not None,
            "ignored": len(manifest["ignored"])}


def main(argv):
    parser = argparse.ArgumentParser(prog="worktree-backup.py")
    sub = parser.add_subparsers(dest="command", required=True)
    make = sub.add_parser("create")
    make.add_argument("shared")
    make.add_argument("worktree")
    make.add_argument("--branch", default="")
    make.add_argument("--head", required=True)
    check = sub.add_parser("verify")
    check.add_argument("backup")
    check.add_argument("worktree")
    again = sub.add_parser("reapply")
    again.add_argument("backup")
    again.add_argument("worktree")
    sub.add_parser("list")
    old = sub.add_parser("expire")
    old.add_argument("--dry-run", action="store_true")
    old.add_argument("--now", type=float, help="epoch seconds; the current time when omitted")
    back = sub.add_parser("restore")
    back.add_argument("backup")
    back.add_argument("--to")
    args = parser.parse_args(argv)
    try:
        if args.command == "create":
            code, result = create(args.shared, os.path.abspath(args.worktree), args.branch, args.head)
        elif args.command == "verify":
            code, result = verify(os.path.abspath(args.backup), os.path.abspath(args.worktree))
        elif args.command == "reapply":
            code, result = 0, reapply(os.path.abspath(args.backup), os.path.abspath(args.worktree))
        elif args.command == "list":
            code, result = 0, list_backups()
        elif args.command == "expire":
            result = expire(args.now if args.now is not None else datetime.datetime.now().timestamp(), args.dry_run)
            code = 1 if result["failed"] else 0
        else:
            code, result = 0, restore(os.path.abspath(args.backup), args.to)
    except (Failure, OSError) as exc:
        print(f"worktree-backup: {exc}", file=sys.stderr)
        return 1
    json.dump(result, sys.stdout, sort_keys=True)
    sys.stdout.write("\n")
    return code


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
