#!/usr/bin/env python3
"""Report whether a worktree is locked, its lock reason and its holder's liveness;
or lock a worktree with a reason that carries that liveness.

Release Step 7 path (B) and the agent-worktree-isolation Cleanup order leave a
locked worktree to its lock holder (#831). The script reads
`git worktree list --porcelain -z`, so a path or reason holding a newline
stays inside its own NUL-terminated field, and picks the stanza whose
`worktree` path resolves to the same directory as the argument.

Holder lock reason — this script owns the format; every reader parses it here:
  coding-policy-holder/v1 pid=<pid> start=<start> run=<run-id>
    v1     : the format version; a reason with any other version is not a
             holder reason.
    pid    : the holder process, a positive integer.
    start  : that process's start time, whole epoch seconds, read from
             `ps -o lstart=` under TZ=UTC and LC_ALL=C.
    run-id : the holder's own run identifier, 1-128 of [A-Za-z0-9._-].
  The holder is dead when no process has <pid>, or the process that has it
  started at another time (the pid was reused). It is alive when that process
  started at <start>. Anything else — ps failing or printing an unreadable
  time — is unknown, never dead. Liveness is judged on this host only.
  A reason in any other shape — free text, an older convention, none — has no
  holder; nothing infers liveness from it.

Contract:
  cwd   : any checkout of the repository that owns the worktree
  argv  : <worktree-path>
            report the worktree's lock.
          --lock <worktree-path> --pid <pid> --run-id <run-id>
            lock the worktree with a holder reason for the live process
            <pid>, then report it. Refused when <pid> is not a live process,
            <run-id> is malformed, or git refuses the lock (already locked
            included).
  stdout: one JSON object — {"path": "<resolved path>", "locked": <bool>,
          "reason": "<lock reason>" | null, "holder": <holder> | null}
          locked with a reason: "locked": true, "reason": "<text>"
          locked, no reason supplied: "locked": true, "reason": null
          unlocked: "locked": false, "reason": null
          holder: {"pid": <int>, "start": <int>, "run_id": "<run-id>",
                   "alive": true | false | null} when the reason is a holder
                   reason, "alive" null when liveness is unknown; null
                   otherwise.
  stderr: diagnostics only.
  exit  : 0 reported (or locked and reported),
          1 usage, git or ps absent, git failed, no listed worktree resolves
            to the argument's path, or the lock was refused.
"""

import calendar
import json
import os
import re
import subprocess
import sys
import time

HOLDER_RE = re.compile(r"coding-policy-holder/v1 pid=([1-9][0-9]*) start=([0-9]+) run=([A-Za-z0-9._-]{1,128})")
RUN_ID_RE = re.compile(r"[A-Za-z0-9._-]{1,128}")
USAGE = "usage: worktree-lock.py <worktree-path> | --lock <worktree-path> --pid <pid> --run-id <run-id>"


class Unknown(Exception):
    """A process's start time could not be read."""


def stanzas(raw):
    """Yield each worktree stanza of `--porcelain -z` output as {field: value or None}."""
    stanza = {}
    for field in raw.split(b"\0"):
        if not field:
            if stanza:
                yield stanza
            stanza = {}
            continue
        key, sep, value = field.partition(b" ")
        stanza[os.fsdecode(key)] = os.fsdecode(value) if sep else None
    if stanza:
        yield stanza


def process_start(pid):
    """Epoch start time of <pid>, None when no process has it; raises Unknown."""
    try:
        os.kill(pid, 0)
    except ProcessLookupError:
        return None
    except PermissionError:
        pass  # Another user's process: it exists, and ps still reads its start.
    env = dict(os.environ, TZ="UTC", LC_ALL="C")
    try:
        done = subprocess.run(["ps", "-o", "lstart=", "-p", str(pid)], capture_output=True, text=True,
                              env=env, check=False)
    except FileNotFoundError:
        raise Unknown("ps not found on PATH")
    text = done.stdout.strip()
    if done.returncode != 0 and not text:
        try:
            os.kill(pid, 0)
        except ProcessLookupError:
            return None  # It exited between the two reads.
        except PermissionError:
            pass
        raise Unknown("`ps -o lstart= -p {}` exited {}: {}".format(pid, done.returncode, done.stderr.strip()))
    try:
        return calendar.timegm(time.strptime(text, "%a %b %d %H:%M:%S %Y"))
    except ValueError:
        raise Unknown("`ps -o lstart= -p {}` printed an unreadable time {!r}".format(pid, text))


def holder(reason):
    """The holder a lock reason names, with its liveness, or None for any other reason."""
    match = HOLDER_RE.fullmatch(reason or "")
    if match is None:
        return None
    pid, start = int(match.group(1)), int(match.group(2))
    try:
        now = process_start(pid)
        alive = now == start
    except Unknown as exc:
        print("worktree-lock: liveness of pid {} unknown: {}".format(pid, exc), file=sys.stderr)
        alive = None
    return {"pid": pid, "start": start, "run_id": match.group(3), "alive": alive}


def holder_reason(pid, start, run_id):
    return "coding-policy-holder/v1 pid={} start={} run={}".format(pid, start, run_id)


def lock_state(raw, target):
    """{"path", "locked", "reason", "holder"} for the stanza whose path resolves to target, None if none does."""
    resolved = os.path.realpath(target)
    for stanza in stanzas(raw):
        path = stanza.get("worktree")
        if path is not None and os.path.realpath(path) == resolved:
            locked = "locked" in stanza
            reason = stanza["locked"] if locked else None
            return {"path": resolved, "locked": locked, "reason": reason,
                    "holder": holder(reason) if locked else None}
    return None


def fail(message):
    print("worktree-lock: {}".format(message), file=sys.stderr)
    return 1


def git(args):
    """Run git; (CompletedProcess, "") or (None, diagnostic)."""
    command = ["git"] + args
    try:
        done = subprocess.run(command, capture_output=True, check=False)
    except FileNotFoundError:
        return None, "git not found on PATH — install git 2.36 or later, then re-run"
    if done.returncode != 0:
        return None, "`{}` exited {} in {}: {} — run it from a checkout of the repository that owns the " \
                     "worktree; git 2.36 or later is required for -z".format(
                         " ".join(command), done.returncode, os.getcwd(), os.fsdecode(done.stderr).strip())
    return done, ""


def report(target):
    command = ["worktree", "list", "--porcelain", "-z"]
    done, error = git(command)
    if done is None:
        return fail(error)
    state = lock_state(done.stdout, target)
    if state is None:
        return fail("no worktree listed by `git {}` in {} resolves to {} — pass the worktree's path and run "
                    "from a checkout of the repository that owns it".format(
                        " ".join(command), os.getcwd(), os.path.realpath(target)))
    print(json.dumps(state))
    return 0


def lock(target, pid_text, run_id):
    if not pid_text.isdigit() or int(pid_text) <= 0:
        return fail("--pid {!r} is not a positive integer — pass the holder process's pid".format(pid_text))
    if RUN_ID_RE.fullmatch(run_id) is None:
        return fail("--run-id {!r} must be 1-128 of [A-Za-z0-9._-] — pass the holder's run identifier".format(run_id))
    pid = int(pid_text)
    try:
        start = process_start(pid)
    except Unknown as exc:
        return fail("cannot read the start time of pid {}: {} — fix ps, then re-run".format(pid, exc))
    if start is None:
        return fail("no process has pid {} — pass the pid of the live process that holds the worktree".format(pid))
    done, error = git(["worktree", "lock", "--reason", holder_reason(pid, start, run_id), target])
    if done is None:
        return fail(error)
    return report(target)


def main(argv):
    if len(argv) == 1 and not argv[0].startswith("--"):
        return report(argv[0])
    if len(argv) == 6 and argv[0] == "--lock" and argv[2] == "--pid" and argv[4] == "--run-id":
        return lock(argv[1], argv[3], argv[5])
    return fail(USAGE)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
