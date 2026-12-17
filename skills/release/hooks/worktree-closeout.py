#!/usr/bin/env python3
"""Retire the session's own linked worktree once the session has ended.

`launch` runs inside the native SessionEnd hook (`../native-hook.sh`), which
some agents bound to a few seconds (Codex: 3), so it only decides whether
there is anything to close out and starts a detached `run`:
  * the session's cwd (the native input's "cwd", else the hook's own) is
    inside a linked worktree, not a main checkout;
  * that worktree holds no `.factory-input`: a worktree carrying one belongs
    to the software-factory foreman, which owns its closeout, so the two
    session-end sweeps never act on the same path.
`run` waits for the session to let go of the worktree, then judges just that
worktree with `../lib/prune-worktrees.sh <shared> --only <worktree>` and the
idle window waived (PRUNE_IDLE_HOURS=0): the session ended, and every other
safeguard holds (landed proof, review guards, backup before removal, the
process probe). While the worktree is reported in use, not idle or
idle-unknown, `run` retries every POLL_SECONDS until WAIT_SECONDS pass, then
leaves the worktree to the next session-start cleanup.

Each `run` appends one JSON line per attempt to <root>/closeout.log, where
<root> is $PRUNE_BACKUP_ROOT or ~/.worktree-backups (the backup helper's
root): {"time", "worktree", "attempt", "outcome", "detail"}; outcome is
removed, kept (with the reason), failed or gave-up.

Contract:
  argv  : launch            native SessionEnd input on stdin (JSON, at most
                            MAX_INPUT_CHARS); prints nothing to stdout
          run <shared> <worktree>
  stderr: diagnostics only, never input contents.
  exit  : 0 launched or nothing to do; 1 the closeout could not start
          (stderr says why). `run` exits 0 once it logged removed, kept or
          gave-up, and 1 with a stderr diagnostic (into the same log) when
          the worktree could not be judged.
  cwd   : `run` works in the shared checkout, never the worktree it retires.
"""

import datetime
import json
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
PRUNE = os.path.join(HERE, "..", "lib", "prune-worktrees.sh")
FACTORY_MARK = ".factory-input"
MAX_INPUT_CHARS = 65_536
#: How long `run` waits for the session to let go of its worktree.
WAIT_SECONDS = 600
POLL_SECONDS = 15
#: Reasons that mean "not yet": the session or its children still hold it.
RETRY = frozenset({"in-use", "idle-unknown", "not-idle"})


def log_path():
    root = os.environ.get("PRUNE_BACKUP_ROOT") or os.path.expanduser("~/.worktree-backups")
    return os.path.join(os.path.abspath(root), "closeout.log")


def git(cwd, *args):
    done = subprocess.run(["git", "-c", "core.hooksPath=/dev/null", "--no-optional-locks", "-C", cwd, *args],
                          capture_output=True, text=True)
    return done.returncode, done.stdout.strip()


def session_worktree(payload):
    """(shared checkout, worktree) when the session's cwd is in a linked worktree, else None."""
    cwd = payload.get("cwd") if isinstance(payload, dict) else None
    if not (isinstance(cwd, str) and os.path.isabs(cwd) and "\0" not in cwd):
        cwd = os.getcwd()
    rc, out = git(cwd, "rev-parse", "--path-format=absolute", "--git-dir", "--git-common-dir", "--show-toplevel")
    lines = out.splitlines()
    if rc != 0 or len(lines) != 3:
        return None
    git_dir, common, top = lines
    if os.path.realpath(git_dir) == os.path.realpath(common) or os.path.basename(common) != ".git":
        return None  # a main checkout, or a bare repository's worktree
    return os.path.dirname(common), top


def spawn(argv, log, cwd):
    """Start <argv> detached from the hook: its own session, no stdin, output to
    <log>, working in <cwd>. Never the worktree being retired: a process whose
    cwd is inside it makes the in-use probe keep it."""
    subprocess.Popen(argv, stdin=subprocess.DEVNULL, stdout=log, stderr=log, start_new_session=True, close_fds=True,
                     cwd=cwd)


def launch(raw):
    try:
        payload = json.loads(raw) if raw.strip() else {}
    except ValueError:
        payload = {}
    found = session_worktree(payload)
    if found is None:
        return 0
    shared, worktree = found
    if os.path.lexists(os.path.join(worktree, FACTORY_MARK)):
        return 0  # the software-factory foreman's to close out
    path = log_path()
    try:
        os.makedirs(os.path.dirname(path), mode=0o700, exist_ok=True)
        log = open(path, "a", encoding="utf-8")
    except OSError as exc:
        print(f"worktree-closeout: cannot open {path}: {exc.strerror}; the next session-start cleanup judges "
              f"{worktree} instead", file=sys.stderr)
        return 1
    with log:
        try:
            spawn([sys.executable, os.path.abspath(__file__), "run", shared, worktree], log, shared)
        except OSError as exc:
            print(f"worktree-closeout: cannot start the closeout for {worktree}: {exc.strerror}; the next "
                  "session-start cleanup judges it instead", file=sys.stderr)
            return 1
    return 0


def record(log, worktree, attempt, outcome, detail):
    line = {"time": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            "worktree": worktree, "attempt": attempt, "outcome": outcome, "detail": detail}
    log.write(json.dumps(line, sort_keys=True) + "\n")
    log.flush()


def judge(shared, worktree):
    """(outcome, detail) of one `prune-worktrees.sh --only` run."""
    env = {**os.environ, "PRUNE_IDLE_HOURS": "0"}
    done = subprocess.run(["bash", PRUNE, shared, "--only", worktree], capture_output=True, text=True, env=env)
    try:
        result = json.loads(done.stdout)
    except ValueError:
        tail = done.stderr.strip().splitlines()
        return "failed", f"prune-worktrees.sh exited {done.returncode}: {tail[-1] if tail else 'no diagnostic'}"
    real = os.path.realpath(worktree)
    failures = [row.get("error", "") for row in result.get("failed", [])]
    for row in result.get("worktrees_removed", []):
        if os.path.realpath(row.get("path", "")) == real and failures:
            # Removed, but something after it failed (its branch deletion).
            return "failed", "removed, then: " + "; ".join(failures)
        if os.path.realpath(row.get("path", "")) == real:
            return "removed", row.get("backup") or "no backup needed"
    for row in result.get("worktrees_kept", []):
        if os.path.realpath(row.get("path", "")) == real:
            return "kept", row.get("reason", "")
    return "failed", "; ".join(failures) or "the worktree was not judged"


def run(shared, worktree, clock=time.monotonic, sleep=time.sleep):
    # Out of the worktree first, whatever started us: our own cwd inside it
    # would read as a process still working there.
    os.chdir(shared)
    deadline = clock() + WAIT_SECONDS
    attempt = 0
    os.makedirs(os.path.dirname(log_path()), mode=0o700, exist_ok=True)
    with open(log_path(), "a", encoding="utf-8") as log:
        while True:
            attempt += 1
            outcome, detail = judge(shared, worktree)
            if outcome == "kept" and detail in RETRY and clock() + POLL_SECONDS < deadline:
                record(log, worktree, attempt, outcome, detail)
                sleep(POLL_SECONDS)
                continue
            if outcome == "kept" and detail in RETRY:
                outcome, detail = "gave-up", f"still {detail} after {WAIT_SECONDS}s; left to the next session-start cleanup"
            record(log, worktree, attempt, outcome, detail)
            if outcome == "failed":
                print(f"worktree-closeout: could not judge {worktree}: {detail}; the next session-start cleanup "
                      "tries again", file=sys.stderr)
                return 1
            return 0


def main(argv):
    if argv[:1] == ["launch"] and len(argv) == 1:
        return launch(sys.stdin.read(MAX_INPUT_CHARS + 1)[:MAX_INPUT_CHARS])
    if argv[:1] == ["run"] and len(argv) == 3:
        return run(argv[1], argv[2])
    print("usage: worktree-closeout.py launch | run <shared> <worktree>", file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
