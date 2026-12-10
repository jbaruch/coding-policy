#!/usr/bin/env python3
"""worktree-lock.py reports a worktree's lock, its reason and its holder's
liveness (#831), and locks a worktree with a holder reason.

Each case runs the script against a throwaway `git init` with real
`git worktree add` and `git worktree lock` fixtures; nothing reaches the
network or the operator's git config.
"""

import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest

_SCRIPT = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../skills/release/worktree-lock.py"))


class WorktreeLock(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        self.addCleanup(shutil.rmtree, self.tmp)
        empty = os.path.join(self.tmp, "gitconfig")
        with open(empty, "w", encoding="utf-8"):
            pass
        self.env = dict(os.environ, GIT_CONFIG_GLOBAL=empty, GIT_CONFIG_NOSYSTEM="1")
        self.repo = os.path.join(self.tmp, "repo")
        self.git("init", "-q", self.repo)
        self.git("-C", self.repo, "-c", "user.name=fixture", "-c", "user.email=fixture@example.com",
                 "commit", "-q", "--allow-empty", "-m", "init")

    def git(self, *args):
        subprocess.run(["git"] + list(args), check=True, env=self.env, capture_output=True)

    def add_worktree(self, path, lock=None):
        """Add a detached worktree; lock=[] locks it bare, lock=[reason] locks it with that reason."""
        self.git("-C", self.repo, "worktree", "add", "-q", "--detach", path)
        if lock is not None:
            self.git("-C", self.repo, "worktree", "lock", *(["--reason"] + lock if lock else []), path)

    def run_script(self, *argv):
        return subprocess.run([sys.executable, _SCRIPT] + list(argv), capture_output=True, text=True,
                              cwd=self.repo, env=self.env, check=False)

    def assert_reports(self, target, locked, reason):
        done = self.run_script(target)
        self.assertEqual(done.returncode, 0, done.stderr)
        self.assertEqual(json.loads(done.stdout),
                         {"path": os.path.realpath(target), "locked": locked, "reason": reason, "holder": None})

    def dead_pid(self):
        child = subprocess.Popen([sys.executable, "-c", "pass"])
        child.wait()
        return child.pid

    def report(self, target):
        done = self.run_script(target)
        self.assertEqual(done.returncode, 0, done.stderr)
        return json.loads(done.stdout)

    def test_lock_with_reason(self):
        path = os.path.join(self.tmp, "held")
        self.add_worktree(path, ["factory task 831"])
        self.assert_reports(path, True, "factory task 831")

    def test_bare_lock_has_no_reason(self):
        path = os.path.join(self.tmp, "bare")
        self.add_worktree(path, [])
        self.assert_reports(path, True, None)

    def test_unlocked(self):
        path = os.path.join(self.tmp, "loose")
        self.add_worktree(path)
        self.assert_reports(path, False, None)

    def test_path_with_newline(self):
        # Line-based parsing splits this stanza at the newline and misses the lock.
        path = os.path.join(self.tmp, "nl\nlocked spoof")
        self.add_worktree(path, ["factory task 831"])
        self.assert_reports(path, True, "factory task 831")

    def test_symlinked_directory(self):
        real = os.path.join(self.tmp, "real")
        os.mkdir(real)
        link = os.path.join(self.tmp, "link")
        os.symlink(real, link)
        self.add_worktree(os.path.join(link, "held"), ["factory task 831"])
        self.assert_reports(os.path.join(link, "held"), True, "factory task 831")

    def test_neighbour_lock_does_not_leak(self):
        self.add_worktree(os.path.join(self.tmp, "held"), ["factory task 831"])
        path = os.path.join(self.tmp, "loose")
        self.add_worktree(path)
        self.assert_reports(path, False, None)

    def test_unlisted_path_fails(self):
        stray = os.path.join(self.tmp, "stray")
        os.mkdir(stray)
        done = self.run_script(stray)
        self.assertEqual(done.returncode, 1)
        self.assertEqual(done.stdout, "")
        self.assertIn("resolves to", done.stderr)

    def test_lock_records_a_live_holder(self):
        path = os.path.join(self.tmp, "held")
        self.add_worktree(path)
        done = self.run_script("--lock", path, "--pid", str(os.getpid()), "--run-id", "factory-831.w1")
        self.assertEqual(done.returncode, 0, done.stderr)
        state = json.loads(done.stdout)
        self.assertTrue(state["locked"])
        self.assertRegex(state["reason"], r"^coding-policy-holder/v1 pid=%d start=[0-9]+ run=factory-831\.w1$" % os.getpid())
        self.assertEqual(state["holder"]["pid"], os.getpid())
        self.assertEqual(state["holder"]["run_id"], "factory-831.w1")
        self.assertIs(state["holder"]["alive"], True)
        self.assertEqual(self.report(path), state)

    def test_dead_holder(self):
        path = os.path.join(self.tmp, "held")
        pid = self.dead_pid()
        self.add_worktree(path, ["coding-policy-holder/v1 pid=%d start=1600000000 run=gone" % pid])
        self.assertEqual(self.report(path)["holder"], {"pid": pid, "start": 1600000000, "run_id": "gone", "alive": False})

    def test_reused_pid_is_dead(self):
        # A live pid whose process started at another time holds nothing.
        path = os.path.join(self.tmp, "held")
        self.add_worktree(path, ["coding-policy-holder/v1 pid=%d start=1 run=old" % os.getpid()])
        self.assertIs(self.report(path)["holder"]["alive"], False)

    def test_other_reasons_have_no_holder(self):
        for name, reason in (("free", "factory-831-writer-ab12"), ("v2", "coding-policy-holder/v2 pid=1 start=1 run=x"),
                             ("tail", "coding-policy-holder/v1 pid=1 start=1 run=x extra")):
            path = os.path.join(self.tmp, name)
            self.add_worktree(path, [reason])
            self.assert_reports(path, True, reason)

    def test_lock_refuses_a_dead_pid(self):
        path = os.path.join(self.tmp, "loose")
        self.add_worktree(path)
        done = self.run_script("--lock", path, "--pid", str(self.dead_pid()), "--run-id", "r1")
        self.assertEqual(done.returncode, 1)
        self.assertEqual(done.stdout, "")
        self.assertIn("no process has pid", done.stderr)
        self.assert_reports(path, False, None)

    def test_lock_refuses_a_bad_run_id(self):
        path = os.path.join(self.tmp, "loose")
        self.add_worktree(path)
        done = self.run_script("--lock", path, "--pid", str(os.getpid()), "--run-id", "has space")
        self.assertEqual(done.returncode, 1)
        self.assertIn("--run-id", done.stderr)
        self.assert_reports(path, False, None)

    def test_lock_refuses_a_locked_worktree(self):
        path = os.path.join(self.tmp, "held")
        self.add_worktree(path, ["someone else"])
        done = self.run_script("--lock", path, "--pid", str(os.getpid()), "--run-id", "r1")
        self.assertEqual(done.returncode, 1)
        self.assertEqual(done.stdout, "")
        self.assert_reports(path, True, "someone else")

    def test_usage(self):
        done = self.run_script()
        self.assertEqual(done.returncode, 1)
        self.assertIn("usage:", done.stderr)


if __name__ == "__main__":
    unittest.main()
