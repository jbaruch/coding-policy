#!/usr/bin/env python3
"""Say what each entry of the worktree root is and who owns it.

`lib/prune-worktrees.sh` judges one repository's registered worktrees. The
worktree root (`~/.worktrees`) also collects entries no single repository's
cleanup sees: other repositories' worktrees, directories that were never
worktrees (a check run's venv and logs), stray files and symlinks. An alert or
an operator listing what is left names an owner for each from here instead of
guessing (`rules/script-delegation.md`).

Read only, one level deep: each direct child of <root> is described from its
own metadata, its `.git` file and the owning repository's worktree list.
Directory contents are listed by name only (at most NAMES_LISTED names) and
no file is opened, except a worktree's `.git` file and git's own metadata.
Symlinks are reported with their target and never followed. An entry that
resolves into cloud-synced storage (~/Library/CloudStorage, iCloud's
~/Library/Mobile Documents) is reported as such and not read further.

Owner, by kind:
  worktree       the lock holder when `../worktree-lock.py` reports a holder
                 reason; otherwise the repository's main checkout, whose
                 session keeps its worktrees cleaned up
                 (`rules/agent-worktree-isolation.md`).
  orphan-worktree a `.git` file naming a gitdir that no longer exists: no
                 repository owns it.
  repository     a directory holding its own `.git` directory, a standalone
                 clone rather than a worktree: whoever works in it owns it;
                 no worktree cleanup judges it.
  directory, file, symlink
                 none: nothing in coding-policy created or removes it. The
                 names listed are the evidence for finding its creator.

Contract:
  argv  : <root>
  stdout: one JSON object —
          {"root": "<abs>", "entries": [{"path", "kind", "owner",
            "owner_source": "lock-holder"|"repository"|"none",
            "what": "<one line>", "modified": "<ISO 8601 UTC>",
            ["repository", "branch", "head", "locked", "lock_reason",
             "holder_alive"] (worktree), ["branch"] (repository),
            ["names", "more_names"] (directory),
            ["target"] (symlink)}]}
          entries are sorted by path.
  stderr: diagnostics only.
  exit  : 0 every entry described (one that could not be read, including a
          git or lock-helper call that failed or ran past CALL_TIMEOUT
          seconds, is described as kind "unreadable" with the cause and the
          command to rerun in "what"),
          1 precondition unmet (usage, <root> not a readable directory,
            git or the lock helper missing).
"""

import datetime
import json
import os
import shlex
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

#: The most directory entry names listed for one entry.
NAMES_LISTED = 12

CLOUD_DIRS = (os.path.join("~", "Library", "CloudStorage"), os.path.join("~", "Library", "Mobile Documents"))


class Precondition(Exception):
    """Nothing can be described (exit 1)."""


def in_cloud(path):
    real = os.path.realpath(path)
    for cloud in CLOUD_DIRS:
        expanded = os.path.expanduser(cloud)
        for root in {expanded, os.path.realpath(expanded)}:
            if real == root or real.startswith(root.rstrip(os.sep) + os.sep):
                return True
    return False


#: Seconds one git or lock-helper call may take before its entry is unreadable.
CALL_TIMEOUT = 30


class Unreadable(Exception):
    """One entry could not be read; it is described as kind "unreadable"."""


def git(cwd, *args, ok=(0,)):
    """Return (exit code, stdout); raise Unreadable for any exit outside ok."""
    rerun = "rerun `" + shlex.join(["git", "-C", cwd, *args]) + "` to see why"
    try:
        run = subprocess.run(["git", "-c", "core.hooksPath=/dev/null", "--no-optional-locks", "-C", cwd, *args],
                             capture_output=True, timeout=CALL_TIMEOUT)
    except subprocess.TimeoutExpired as exc:
        raise Unreadable(f"git {args[0]} timed out after {CALL_TIMEOUT}s; {rerun}") from exc
    if run.returncode not in ok:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise Unreadable(f"git {args[0]} failed (exit {run.returncode}): {err[-1] if err else 'no message'}; {rerun}")
    return run.returncode, run.stdout.decode("utf-8", "surrogateescape").strip()


def modified(stat):
    return datetime.datetime.fromtimestamp(stat.st_mtime, datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def gitdir_of(path):
    """The gitdir a worktree's `.git` file names, or None when it is not one."""
    dotgit = os.path.join(path, ".git")
    if not os.path.isfile(dotgit) or os.path.islink(dotgit):
        return None
    with open(dotgit, encoding="utf-8", errors="surrogateescape") as handle:
        first = handle.readline().strip()
    if not first.startswith("gitdir: "):
        return None
    gitdir = first[len("gitdir: "):]
    return gitdir if os.path.isabs(gitdir) else os.path.normpath(os.path.join(path, gitdir))


def lock_of(main, path):
    """The lock helper's report; raise Unreadable with the cause and the rerun."""
    helper = os.path.join(HERE, "worktree-lock.py")
    rerun = "rerun `" + shlex.join(["cd", main]) + " && " + shlex.join(["python3", helper, path]) + "` to see why"
    try:
        run = subprocess.run([sys.executable, helper, path], cwd=main, capture_output=True, timeout=CALL_TIMEOUT)
    except subprocess.TimeoutExpired as exc:
        raise Unreadable(f"worktree-lock.py timed out after {CALL_TIMEOUT}s; {rerun}") from exc
    except OSError as exc:
        raise Unreadable(f"worktree-lock.py could not start: {exc.strerror}; {rerun}") from exc
    if run.returncode != 0:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise Unreadable(f"worktree-lock.py failed (exit {run.returncode}): {err[-1] if err else 'no message'}; {rerun}")
    try:
        lock = json.loads(run.stdout.decode("utf-8"))
    except ValueError as exc:
        raise Unreadable(f"worktree-lock.py printed malformed JSON; {rerun}") from exc
    if not isinstance(lock, dict) or not isinstance(lock.get("locked"), bool):
        raise Unreadable(f"worktree-lock.py printed an unexpected report; {rerun}")
    return lock


def describe_worktree(entry, path, gitdir):
    if not os.path.isdir(gitdir):
        entry.update(kind="orphan-worktree", owner="none", owner_source="none",
                     what=f"worktree files whose gitdir {gitdir} no longer exists; no repository tracks it")
        return
    _, common = git(path, "rev-parse", "--path-format=absolute", "--git-common-dir")
    main = os.path.dirname(common) if os.path.basename(common) == ".git" else common
    _, branch = git(path, "symbolic-ref", "--quiet", "--short", "HEAD", ok=(0, 1))
    _, head = git(path, "rev-parse", "--verify", "--quiet", "HEAD", ok=(0, 1))
    entry.update(kind="worktree", repository=main, branch=branch or None, head=head or None,
                 owner=main, owner_source="repository",
                 what=f"worktree of {main} on {branch or 'a detached HEAD'}")
    lock = lock_of(main, path)
    entry.update(locked=lock["locked"], lock_reason=lock.get("reason"))
    holder = lock.get("holder")
    if isinstance(holder, dict) and {"pid", "run_id", "alive"} <= holder.keys():
        entry.update(owner=f"pid {holder['pid']} (run {holder['run_id']})", owner_source="lock-holder",
                     holder_alive=holder["alive"])


def describe(path):
    entry = {"path": path}
    try:
        stat = os.lstat(path)
    except OSError as exc:
        return {**entry, "kind": "unreadable", "owner": "none", "owner_source": "none", "what": f"cannot stat: {exc.strerror}"}
    entry["modified"] = modified(stat)
    if os.path.islink(path):
        entry.update(kind="symlink", target=os.readlink(path), owner="none", owner_source="none",
                     what="symlink" + (" into cloud-synced storage" if in_cloud(path) else ""))
        return entry
    if in_cloud(path):
        return {**entry, "kind": "directory", "owner": "none", "owner_source": "none", "what": "inside cloud-synced storage; not read"}
    if not os.path.isdir(path):
        return {**entry, "kind": "file", "owner": "none", "owner_source": "none", "what": f"a {stat.st_size}-byte file"}
    try:
        gitdir = gitdir_of(path)
    except OSError as exc:
        return {**entry, "kind": "unreadable", "owner": "none", "owner_source": "none", "what": f"cannot read .git: {exc.strerror}"}
    try:
        if gitdir:
            describe_worktree(entry, path, gitdir)
            return entry
        dotgit = os.path.join(path, ".git")
        branch = None
        if os.path.isdir(dotgit) and not os.path.islink(dotgit):
            _, branch = git(path, "symbolic-ref", "--quiet", "--short", "HEAD", ok=(0, 1))
    except Unreadable as exc:
        return {"path": path, "modified": entry["modified"], "kind": "unreadable", "owner": "none",
                "owner_source": "none", "what": str(exc)}
    if branch is not None:
        return {**entry, "kind": "repository", "branch": branch or None, "owner": "none", "owner_source": "none",
                "what": "a standalone clone with its own .git directory, not a worktree; no worktree cleanup judges it"}
    try:
        names = sorted(os.listdir(path))
    except OSError as exc:
        return {**entry, "kind": "unreadable", "owner": "none", "owner_source": "none", "what": f"cannot list: {exc.strerror}"}
    entry.update(kind="directory", names=names[:NAMES_LISTED], more_names=max(0, len(names) - NAMES_LISTED),
                 owner="none", owner_source="none",
                 what="not a git worktree; nothing in coding-policy created or removes it")
    return entry


def main(argv):
    if len(argv) != 1:
        print("usage: worktree-explain.py <root>", file=sys.stderr)
        return 1
    root = os.path.abspath(argv[0])
    try:
        if not os.path.isdir(root):
            raise Precondition(f"{root} is not a directory")
        if in_cloud(root):
            raise Precondition(f"{root} resolves into cloud-synced storage; refusing to read it")
        try:
            children = sorted(os.listdir(root))
        except OSError as exc:
            raise Precondition(f"cannot list {root}: {exc.strerror}") from exc
        if shutil.which("git") is None:
            raise Precondition("git not found on PATH; install it")
        if not os.path.isfile(os.path.join(HERE, "worktree-lock.py")):
            raise Precondition(f"worktree-lock.py not found beside {HERE}; reinstall the plugin")
    except Precondition as exc:
        print(f"worktree-explain: {exc}", file=sys.stderr)
        return 1
    entries = [describe(os.path.join(root, name)) for name in children]
    json.dump({"root": root, "entries": entries}, sys.stdout, sort_keys=True)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
