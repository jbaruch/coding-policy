#!/usr/bin/env python3
"""Back up a worktree before cleanup removes it, list backups, restore one.

`lib/prune-worktrees.sh` removes an idle worktree whose commits origin holds
or whose HEAD landed on origin's default branch. When that worktree still
holds uncommitted work, or commits only it holds (a squash-landed HEAD), it
first calls `create` here, and removes the worktree only once the backup is
complete. What a backup holds and how it is restored is one answer per
worktree, so it lives here (`rules/script-delegation.md`).

A backup is a directory `<root>/<repo>/<id>/`, mode 0700, where <root> is
$PRUNE_BACKUP_ROOT or ~/.worktree-backups and <id> is
`<UTC yyyymmddTHHMMSSZ>-<worktree name>-<short head>`. It holds:
  manifest.json  written last, so a directory without it is an incomplete
                 backup that `list` reports as such and `restore` refuses.
                 {"version": 1, "id", "created", "repository": <shared
                 checkout>, "worktree": <path>, "branch": <name>|null,
                 "head": <sha>, "head_ref", "stash": <sha>|null, "stash_ref",
                 "files": [<rel>], "ignored_skipped": <int>}
  files/         untracked files and small ignored files, at their relative
                 paths, mode 0600; symlinks are copied as symlinks, never
                 followed.
In the repository, `refs/worktree-backups/<id>/head` keeps HEAD's commits
and `refs/worktree-backups/<id>/stash` keeps `git stash create`'s commit of
staged and unstaged tracked changes, so git's garbage collection keeps both.
Nothing touches refs/stash or the worktree itself.

Limits (constants below): every untracked file must fit UNTRACKED_BYTES and
UNTRACKED_FILES, or nothing is written and `create` exits 3, so the caller
keeps the worktree. Ignored files are reproducible by the ignore's own claim:
only regular files or symlinks up to IGNORED_FILE_BYTES, outside CACHE_DIRS,
up to IGNORED_FILES and IGNORED_BYTES in all, are copied; the rest are
counted in ignored_skipped. A worktree or backup root inside cloud-synced
storage (~/Library/CloudStorage, ~/Library/Mobile Documents), by its
resolved path, is refused.

Contract:
  argv  : create <shared> <worktree> [--branch <name>] --head <sha>
          list
          restore <backup-dir> [--to <path>]
  stdout: create  {"status": "created", "dir", "id", "head_ref",
                   "stash_ref"|null, "files": <int>, "ignored_skipped": <int>}
                  or, exit 3, {"status": "too-large", "untracked_bytes",
                   "untracked_files", "limit_bytes", "limit_files"}
          list    {"root", "backups": [<manifest + "dir">],
                   "incomplete": [<dir>]}
          restore {"restored": <path>, "branch": <name>|null,
                   "stash_applied": bool, "files": <int>}
  stderr: diagnostics only; file contents are never printed.
  exit  : 0 done; 1 failure (a partial backup is removed with its refs);
          2 usage; 3 create refused: untracked files exceed the limits.
"""

import argparse
import datetime
import json
import os
import re
import shutil
import subprocess
import sys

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


class Failure(Exception):
    """Exit 1 with this message."""


def git(cwd, *args, input_bytes=None):
    run = subprocess.run(["git", "-c", "core.hooksPath=/dev/null", "-C", cwd, *args], input=input_bytes,
                         capture_output=True)
    if run.returncode != 0:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise Failure(f"git {' '.join(args[:2])} failed (exit {run.returncode}): {err[-1] if err else 'no message'}")
    return run.stdout.decode("utf-8", "surrogateescape")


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


def size_of(path):
    st = os.lstat(path)
    return st.st_size, os.path.islink(path)


def choose_files(worktree):
    untracked = others(worktree, ignored=False)
    total = 0
    for rel in untracked:
        size, _ = size_of(os.path.join(worktree, rel))
        total += size
    if total > UNTRACKED_BYTES or len(untracked) > UNTRACKED_FILES:
        return None, {"status": "too-large", "untracked_bytes": total, "untracked_files": len(untracked),
                      "limit_bytes": UNTRACKED_BYTES, "limit_files": UNTRACKED_FILES}
    chosen, skipped, ignored_bytes = list(untracked), 0, 0
    for rel in others(worktree, ignored=True):
        parts = rel.split("/")
        size, _ = size_of(os.path.join(worktree, rel))
        if (CACHE_DIRS.intersection(parts[:-1]) or size > IGNORED_FILE_BYTES
                or len(chosen) - len(untracked) >= IGNORED_FILES or ignored_bytes + size > IGNORED_BYTES):
            skipped += 1
            continue
        chosen.append(rel)
        ignored_bytes += size
    return (chosen, skipped), None


def copy_into(src_root, dst_root, rel):
    src, dst = os.path.join(src_root, rel), os.path.join(dst_root, rel)
    parent = os.path.dirname(dst)
    private_dir(parent)
    if os.path.islink(src):
        os.symlink(os.readlink(src), dst)
    else:
        shutil.copyfile(src, dst, follow_symlinks=False)
        os.chmod(dst, 0o600)


def create(shared, worktree, branch, head):
    root = backup_root()
    for path in (worktree, root):
        if in_cloud(path):
            raise Failure(f"{path} resolves into cloud-synced storage; refusing to back up there")
    resolved = git(worktree, "rev-parse", "--verify", f"{head}^{{commit}}").strip()
    picked, refusal = choose_files(worktree)
    if refusal or picked is None:
        return 3, refusal
    files, skipped = picked
    common = git(shared, "rev-parse", "--path-format=absolute", "--git-common-dir").strip()
    repo = os.path.basename(os.path.dirname(common) if os.path.basename(common) == ".git" else common)
    name = re.sub(r"[^A-Za-z0-9._-]", "_", os.path.basename(worktree.rstrip("/"))).strip(".") or "worktree"
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    ident = f"{stamp}-{name}-{resolved[:12]}"
    target = os.path.join(root, re.sub(r"[^A-Za-z0-9._-]", "_", repo) or "repo", ident)
    private_dir(root)
    private_dir(os.path.dirname(target))
    os.mkdir(target, 0o700)
    refs = []
    try:
        head_ref = f"{REF_PREFIX}/{ident}/head"
        git(worktree, "update-ref", head_ref, resolved)
        refs.append(head_ref)
        stash = git(worktree, "stash", "create").strip() or None
        stash_ref = None
        if stash:
            stash_ref = f"{REF_PREFIX}/{ident}/stash"
            git(worktree, "update-ref", stash_ref, stash)
            refs.append(stash_ref)
        for rel in files:
            copy_into(worktree, os.path.join(target, "files"), rel)
        manifest = {"version": 1, "id": ident,
                    "created": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                    "repository": os.path.abspath(shared), "worktree": os.path.abspath(worktree),
                    "branch": branch or None, "head": resolved, "head_ref": head_ref, "stash": stash,
                    "stash_ref": stash_ref, "files": files, "ignored_skipped": skipped}
        partial = os.path.join(target, "manifest.json.tmp")
        with open(partial, "w", encoding="utf-8") as handle:
            json.dump(manifest, handle, indent=1, sort_keys=True)
        os.chmod(partial, 0o600)
        os.replace(partial, os.path.join(target, "manifest.json"))
    except (Failure, OSError) as exc:
        for ref in refs:
            subprocess.run(["git", "-C", worktree, "update-ref", "-d", ref], capture_output=True)
        shutil.rmtree(target, ignore_errors=True)
        raise Failure(f"backup of {worktree} failed and was removed: {exc}") from exc
    return 0, {"status": "created", "dir": target, "id": ident, "head_ref": head_ref, "stash_ref": stash_ref,
               "files": len(files), "ignored_skipped": skipped}


def list_backups():
    root = backup_root()
    found, incomplete = [], []
    if os.path.isdir(root):
        for repo in sorted(os.listdir(root)):
            repo_dir = os.path.join(root, repo)
            if not os.path.isdir(repo_dir) or os.path.islink(repo_dir):
                continue
            for ident in sorted(os.listdir(repo_dir)):
                target = os.path.join(repo_dir, ident)
                manifest = os.path.join(target, "manifest.json")
                if not os.path.isfile(manifest):
                    incomplete.append(target)
                    continue
                with open(manifest, encoding="utf-8") as handle:
                    found.append({**json.load(handle), "dir": target})
    return {"root": root, "backups": found, "incomplete": incomplete}


def restore(target, to):
    manifest_path = os.path.join(target, "manifest.json")
    if not os.path.isfile(manifest_path):
        raise Failure(f"{target} has no manifest.json; it is not a complete backup")
    with open(manifest_path, encoding="utf-8") as handle:
        manifest = json.load(handle)
    if manifest.get("version") != 1:
        raise Failure(f"{manifest_path} has version {manifest.get('version')!r}; this script reads version 1")
    dest = os.path.abspath(to or manifest["worktree"])
    if os.path.lexists(dest):
        raise Failure(f"{dest} already exists; pass --to <free path>")
    repo, branch = manifest["repository"], manifest["branch"]
    exists = subprocess.run(["git", "-C", repo, "show-ref", "--verify", "--quiet", f"refs/heads/{branch}"],
                            capture_output=True).returncode == 0 if branch else True
    if branch and not exists:
        git(repo, "worktree", "add", "-b", branch, dest, manifest["head_ref"])
    else:
        git(repo, "worktree", "add", "--detach", dest, manifest["head_ref"])
        branch = None
    applied = False
    if manifest["stash_ref"]:
        git(dest, "stash", "apply", "--index", manifest["stash_ref"])
        applied = True
    for rel in manifest["files"]:
        if os.path.lexists(os.path.join(dest, rel)):
            raise Failure(f"{rel} already exists in {dest}; restore stopped before overwriting it")
        src = os.path.join(target, "files", rel)
        dst = os.path.join(dest, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        if os.path.islink(src):
            os.symlink(os.readlink(src), dst)
        else:
            shutil.copyfile(src, dst, follow_symlinks=False)
    return {"restored": dest, "branch": branch, "stash_applied": applied, "files": len(manifest["files"])}


def main(argv):
    parser = argparse.ArgumentParser(prog="worktree-backup.py")
    sub = parser.add_subparsers(dest="command", required=True)
    make = sub.add_parser("create")
    make.add_argument("shared")
    make.add_argument("worktree")
    make.add_argument("--branch", default="")
    make.add_argument("--head", required=True)
    sub.add_parser("list")
    back = sub.add_parser("restore")
    back.add_argument("backup")
    back.add_argument("--to")
    args = parser.parse_args(argv)
    try:
        if args.command == "create":
            code, result = create(args.shared, os.path.abspath(args.worktree), args.branch, args.head)
        elif args.command == "list":
            code, result = 0, list_backups()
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
