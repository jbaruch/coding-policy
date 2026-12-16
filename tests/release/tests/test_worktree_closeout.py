#!/usr/bin/env python3
"""worktree-closeout.py launches a session-end closeout only for the session's
own linked worktree, and its run retires that worktree through
prune-worktrees.sh --only, retrying while it is still in use."""

import importlib.util
import json
import os
import shutil
import subprocess
import tempfile
import unittest
from typing import Any

_SCRIPT = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../skills/release/hooks/worktree-closeout.py"))


def load():
    spec = importlib.util.spec_from_file_location("worktree_closeout", _SCRIPT)
    assert spec and spec.loader
    module: Any = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class Closeout(unittest.TestCase):
    def setUp(self):
        self.tmp = os.path.realpath(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp)
        self.env = {"HOME": os.path.join(self.tmp, "home"), "PRUNE_BACKUP_ROOT": os.path.join(self.tmp, "backups"),
                    "WORKTREE_ROOT": os.path.join(self.tmp, "worktrees"),
                    "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1",
                    "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@example.invalid",
                    "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@example.invalid"}
        old = dict(os.environ)
        os.environ.update(self.env)
        self.addCleanup(lambda: (os.environ.clear(), os.environ.update(old)))
        os.makedirs(self.env["WORKTREE_ROOT"])
        self.origin = os.path.join(self.tmp, "origin.git")
        self.shared = os.path.join(self.tmp, "shared")
        self.git("init", "-q", "--bare", "-b", "main", self.origin)
        self.git("clone", "-q", self.origin, self.shared)
        with open(os.path.join(self.shared, "f"), "w") as handle:
            handle.write("x\n")
        self.git("-C", self.shared, "add", "f")
        self.git("-C", self.shared, "commit", "-q", "-m", "base")
        self.git("-C", self.shared, "push", "-q", "origin", "main")
        self.git("-C", self.shared, "remote", "set-head", "origin", "--auto")
        self.wt = os.path.join(self.env["WORKTREE_ROOT"], "task")
        self.git("-C", self.shared, "worktree", "add", "-q", "-b", "review/task", self.wt, "origin/main")

    def git(self, *args):
        subprocess.run(["git", *args], check=True, capture_output=True)

    def test_launch_starts_a_run_only_for_a_linked_worktree(self):
        module = load()
        started = []
        module.spawn = lambda argv, _log: started.append(argv)
        self.assertEqual(module.launch(json.dumps({"cwd": self.shared})), 0)
        self.assertEqual(started, [])
        self.assertEqual(module.launch(json.dumps({"cwd": os.path.join(self.wt)})), 0)
        self.assertEqual([a[-3:] for a in started], [["run", self.shared, self.wt]])

    def test_launch_leaves_a_factory_worktree_alone(self):
        module = load()
        started = []
        module.spawn = lambda argv, _log: started.append(argv)
        os.makedirs(os.path.join(self.wt, ".factory-input"))
        self.assertEqual(module.launch(json.dumps({"cwd": self.wt})), 0)
        self.assertEqual(started, [])

    def test_run_retires_the_landed_worktree_and_logs_it(self):
        module = load()
        self.assertEqual(module.run(self.shared, self.wt), 0)
        self.assertFalse(os.path.exists(self.wt))
        with open(module.log_path()) as handle:
            lines = [json.loads(line) for line in handle]
        self.assertEqual([(entry["worktree"], entry["outcome"]) for entry in lines], [(self.wt, "removed")])

    def test_run_only_judges_its_own_worktree(self):
        module = load()
        other = os.path.join(self.env["WORKTREE_ROOT"], "other")
        self.git("-C", self.shared, "worktree", "add", "-q", "-b", "review/other", other, "origin/main")
        module.run(self.shared, self.wt)
        self.assertTrue(os.path.isdir(other))

    def test_run_retries_while_in_use_then_gives_up(self):
        module = load()
        module.judge = lambda _shared, _worktree: ("kept", "in-use")
        now = [0.0]
        naps = []

        def sleep(seconds):
            naps.append(seconds)
            now[0] += seconds

        module.run(self.shared, self.wt, clock=lambda: now[0], sleep=sleep)
        with open(module.log_path()) as handle:
            lines = [json.loads(line) for line in handle]
        self.assertEqual(len(naps), len(lines) - 1)
        self.assertTrue(all(entry["outcome"] == "kept" for entry in lines[:-1]))
        self.assertEqual(lines[-1]["outcome"], "gave-up")
        self.assertLessEqual(now[0], module.WAIT_SECONDS)
        self.assertTrue(os.path.isdir(self.wt))


if __name__ == "__main__":
    unittest.main()
