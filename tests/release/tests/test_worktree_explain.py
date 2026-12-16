#!/usr/bin/env python3
"""worktree-explain.py names what each worktree-root entry is and who owns it.

Every case builds a throwaway root with HOME pointed at a temp directory, so
the cloud-storage paths it checks are fake ones under that HOME.
"""

import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest

_SCRIPT = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../skills/release/worktree-explain.py"))
_LOCK = os.path.join(os.path.dirname(_SCRIPT), "worktree-lock.py")


class Explain(unittest.TestCase):
    def setUp(self):
        self.tmp = os.path.realpath(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp)
        self.home = os.path.join(self.tmp, "home")
        os.makedirs(os.path.join(self.home, "Library", "Mobile Documents", "synced"))
        self.env = {**os.environ, "HOME": self.home, "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1",
                    "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@example.invalid",
                    "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@example.invalid"}
        self.repo = os.path.join(self.tmp, "repo")
        self.root = os.path.join(self.tmp, "root")
        os.mkdir(self.root)
        self.git("init", "-q", "-b", "main", self.repo)
        self.git("-C", self.repo, "commit", "-q", "--allow-empty", "-m", "base")

    def git(self, *args):
        subprocess.run(["git", *args], env=self.env, check=True, capture_output=True)

    def explain(self, root=None):
        out = subprocess.run([sys.executable, _SCRIPT, root or self.root], env=self.env, capture_output=True, text=True)
        return out

    def entries(self):
        out = self.explain()
        self.assertEqual(out.returncode, 0, out.stderr)
        return {os.path.basename(e["path"]): e for e in json.loads(out.stdout)["entries"]}

    def test_worktree_is_owned_by_its_repository(self):
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/x", os.path.join(self.root, "wt"))
        entry = self.entries()["wt"]
        self.assertEqual((entry["kind"], entry["owner_source"], entry["owner"]), ("worktree", "repository", self.repo))
        self.assertEqual(entry["branch"], "feat/x")
        self.assertFalse(entry["locked"])

    def test_holder_lock_names_the_holder(self):
        path = os.path.join(self.root, "held")
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/held", path)
        subprocess.run([sys.executable, _LOCK, "--lock", path, "--pid", str(os.getpid()), "--run-id", "task-7"],
                       cwd=self.repo, env=self.env, check=True, capture_output=True)
        entry = self.entries()["held"]
        self.assertEqual(entry["owner_source"], "lock-holder")
        self.assertIn("task-7", entry["owner"])
        self.assertTrue(entry["holder_alive"])

    def test_plain_directory_lists_names_only(self):
        scratch = os.path.join(self.root, ".git-gates.abc")
        os.makedirs(os.path.join(scratch, "venv"))
        with open(os.path.join(scratch, "pytest.log"), "w") as handle:
            handle.write("SECRET-CONTENT\n")
        out = self.explain()
        entry = {os.path.basename(e["path"]): e for e in json.loads(out.stdout)["entries"]}[".git-gates.abc"]
        self.assertEqual((entry["kind"], entry["owner_source"]), ("directory", "none"))
        self.assertEqual(entry["names"], ["pytest.log", "venv"])
        self.assertNotIn("SECRET-CONTENT", out.stdout)

    def test_orphan_clone_file_and_symlink(self):
        orphan = os.path.join(self.root, "orphan")
        os.mkdir(orphan)
        with open(os.path.join(orphan, ".git"), "w") as handle:
            handle.write("gitdir: /nonexistent/worktrees/orphan\n")
        self.git("clone", "-q", self.repo, os.path.join(self.root, "clone"))
        with open(os.path.join(self.root, "a.tar.gz"), "wb") as handle:
            handle.write(b"x" * 5)
        os.symlink(os.path.join(self.home, "Library", "Mobile Documents", "synced"), os.path.join(self.root, "link"))
        entries = self.entries()
        self.assertEqual(entries["orphan"]["kind"], "orphan-worktree")
        self.assertEqual((entries["clone"]["kind"], entries["clone"]["branch"]), ("repository", "main"))
        self.assertEqual((entries["a.tar.gz"]["kind"], entries["a.tar.gz"]["what"]), ("file", "a 5-byte file"))
        self.assertEqual(entries["link"]["kind"], "symlink")
        self.assertIn("cloud-synced", entries["link"]["what"])
        self.assertNotIn("names", entries["link"])

    def test_broken_worktree_is_unreadable_and_the_rest_still_described(self):
        broken = os.path.join(self.root, "broken")
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/broken", broken)
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/fine", os.path.join(self.root, "fine"))
        with open(os.path.join(self.repo, ".git", "worktrees", "broken", "HEAD"), "w") as handle:
            handle.write("garbage\n")
        entries = self.entries()
        self.assertEqual(entries["broken"]["kind"], "unreadable")
        self.assertIn("git rev-parse failed", entries["broken"]["what"])
        self.assertIn(f"rerun `git -C {broken} rev-parse", entries["broken"]["what"])
        self.assertEqual(entries["fine"]["kind"], "worktree")

    def test_unreadable_lock_is_unreadable_with_its_cause(self):
        path = os.path.join(self.root, "wt")
        self.git("-C", self.repo, "worktree", "add", "-q", "-b", "feat/x", path)
        helper_dir = os.path.join(self.tmp, "helper")
        os.mkdir(helper_dir)
        script = os.path.join(helper_dir, "worktree-explain.py")
        shutil.copy(_SCRIPT, script)
        with open(os.path.join(helper_dir, "worktree-lock.py"), "w") as handle:
            handle.write("import sys\nsys.stderr.write('lock listing broke\\n')\nsys.exit(1)\n")
        out = subprocess.run([sys.executable, script, self.root], env=self.env, capture_output=True, text=True)
        self.assertEqual(out.returncode, 0, out.stderr)
        entry = json.loads(out.stdout)["entries"][0]
        self.assertEqual(entry["kind"], "unreadable")
        self.assertIn("lock listing broke", entry["what"])
        self.assertIn("rerun", entry["what"])

    def test_missing_git_is_a_precondition(self):
        bare_path = os.path.join(self.tmp, "nogit")
        os.mkdir(bare_path)
        out = subprocess.run([sys.executable, _SCRIPT, self.root], env={**self.env, "PATH": bare_path},
                             capture_output=True, text=True)
        self.assertEqual(out.returncode, 1)
        self.assertIn("git not found", out.stderr)
        self.assertNotIn("Traceback", out.stderr)

    def test_root_inside_cloud_storage_is_refused(self):
        out = self.explain(os.path.join(self.home, "Library", "Mobile Documents", "synced"))
        self.assertEqual(out.returncode, 1)
        self.assertIn("cloud-synced", out.stderr)

    def test_usage(self):
        out = subprocess.run([sys.executable, _SCRIPT], env=self.env, capture_output=True, text=True)
        self.assertEqual(out.returncode, 1)


if __name__ == "__main__":
    unittest.main()
