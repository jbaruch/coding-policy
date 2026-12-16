#!/usr/bin/env python3
"""worktree-backup.py backs up what a worktree removal would lose, and restores it.

Each case builds a throwaway repository and worktree; PRUNE_BACKUP_ROOT and
HOME point into the case's temp directory.
"""

import json
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest

_SCRIPT = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../skills/release/worktree-backup.py"))


class Backup(unittest.TestCase):
    def setUp(self):
        self.tmp = os.path.realpath(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp)
        self.root = os.path.join(self.tmp, "backups")
        self.env = {**os.environ, "HOME": os.path.join(self.tmp, "home"), "PRUNE_BACKUP_ROOT": self.root,
                    "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1",
                    "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@example.invalid",
                    "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@example.invalid"}
        self.repo = os.path.join(self.tmp, "repo")
        self.git("init", "-q", "-b", "main", self.repo)
        self.write(self.repo, "tracked.txt", "one\n")
        self.write(self.repo, ".gitignore", "*.log\nnode_modules/\n")
        self.git("-C", self.repo, "add", ".")
        self.git("-C", self.repo, "commit", "-q", "-m", "base")
        self.wt = os.path.join(self.tmp, "wt")
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/x", self.wt)
        self.head = self.out("git", "-C", self.wt, "rev-parse", "HEAD")

    def git(self, *args):
        subprocess.run(["git", *args], env=self.env, check=True, capture_output=True)

    def out(self, *args):
        return subprocess.run(args, env=self.env, check=True, capture_output=True, text=True).stdout.strip()

    def write(self, base, rel, text):
        path = os.path.join(base, rel)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as handle:
            handle.write(text)

    def run_script(self, *args):
        return subprocess.run([sys.executable, _SCRIPT, *args], env=self.env, capture_output=True, text=True)

    def create(self, expect=0):
        out = self.run_script("create", self.repo, self.wt, "--branch", "feat/x", "--head", self.head)
        self.assertEqual(out.returncode, expect, out.stderr)
        return json.loads(out.stdout)

    def test_backup_holds_changes_untracked_and_small_ignored_files(self):
        self.git("-C", self.wt, "commit", "-q", "--allow-empty", "-m", "a commit only this worktree holds")
        self.head = self.out("git", "-C", self.wt, "rev-parse", "HEAD")
        self.write(self.wt, "tracked.txt", "two\n")
        self.write(self.wt, "notes/new.txt", "draft\n")
        self.write(self.wt, "run.log", "small\n")
        self.write(self.wt, "big.log", "x" * (65 * 1024))
        self.write(self.wt, "node_modules/pkg/index.log", "dep\n")
        os.symlink("/nonexistent/target", os.path.join(self.wt, "link"))
        result = self.create()
        self.assertEqual(result["status"], "created")
        with open(os.path.join(result["dir"], "manifest.json")) as handle:
            manifest = json.load(handle)
        self.assertEqual(sorted(manifest["files"]), ["link", "notes/new.txt", "run.log"])
        self.assertEqual(manifest["ignored_skipped"], 2)
        self.assertEqual(stat.S_IMODE(os.stat(result["dir"]).st_mode), 0o700)
        self.assertTrue(os.path.islink(os.path.join(result["dir"], "files", "link")))
        self.assertEqual(self.out("git", "-C", self.repo, "rev-parse", result["head_ref"]), self.head)
        self.assertEqual(self.out("git", "-C", self.repo, "show", f"{result['stash_ref']}:tracked.txt"), "two")
        self.assertEqual(self.out("git", "-C", self.repo, "stash", "list"), "")
        self.assertEqual(self.out("git", "-C", self.wt, "status", "--porcelain", "--", "tracked.txt"), "M tracked.txt")

    def test_restore_brings_everything_back(self):
        self.write(self.wt, "tracked.txt", "two\n")
        self.write(self.wt, "notes/new.txt", "draft\n")
        result = self.create()
        self.git("-C", self.repo, "worktree", "remove", "--force", self.wt)
        self.git("-C", self.repo, "branch", "-D", "feat/x")
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 0, out.stderr)
        restored = json.loads(out.stdout)
        self.assertEqual((restored["restored"], restored["branch"], restored["stash_applied"]), (self.wt, "feat/x", True))
        for rel, text in (("tracked.txt", "two\n"), ("notes/new.txt", "draft\n")):
            with open(os.path.join(self.wt, rel)) as handle:
                self.assertEqual(handle.read(), text)

    def test_restore_refuses_an_occupied_path(self):
        result = self.create()
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 1)
        self.assertIn("already exists", out.stderr)

    def test_too_many_untracked_bytes_writes_nothing(self):
        self.write(self.wt, "huge.bin", "x" * (50 * 1024 * 1024 + 1))
        result = self.create(expect=3)
        self.assertEqual(result["status"], "too-large")
        self.assertFalse(os.path.exists(self.root))
        self.assertEqual(self.out("git", "-C", self.repo, "for-each-ref", "refs/worktree-backups"), "")

    def test_list_reports_complete_and_incomplete(self):
        result = self.create()
        os.makedirs(os.path.join(self.root, "repo", "half-done"))
        out = self.run_script("list")
        listing = json.loads(out.stdout)
        self.assertEqual([b["dir"] for b in listing["backups"]], [result["dir"]])
        self.assertEqual(listing["incomplete"], [os.path.join(self.root, "repo", "half-done")])

    def test_cloud_worktree_is_refused(self):
        cloud = os.path.join(self.tmp, "home", "Library", "Mobile Documents")
        os.makedirs(cloud)
        moved = os.path.join(cloud, "wt")
        self.git("-C", self.repo, "worktree", "move", self.wt, moved)
        out = self.run_script("create", self.repo, moved, "--head", self.head)
        self.assertEqual(out.returncode, 1)
        self.assertIn("cloud-synced", out.stderr)
        self.assertFalse(os.path.exists(self.root))


if __name__ == "__main__":
    unittest.main()
