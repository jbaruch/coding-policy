#!/usr/bin/env python3
"""worktree-backup.py backs up what a worktree removal would lose, and restores it.

Each case builds a throwaway repository and worktree; PRUNE_BACKUP_ROOT and
HOME point into the case's temp directory.
"""

import importlib.util
import json
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest
from typing import Any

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

    def manifest(self, result):
        with open(os.path.join(result["dir"], "manifest.json")) as handle:
            return json.load(handle)

    def test_backup_moves_the_work_out_and_keeps_it(self):
        self.git("-C", self.wt, "commit", "-q", "--allow-empty", "-m", "a commit only this worktree holds")
        self.head = self.out("git", "-C", self.wt, "rev-parse", "HEAD")
        self.write(self.wt, "tracked.txt", "two\n")
        self.write(self.wt, "notes/new.txt", "draft\n")
        self.write(self.wt, "run.sh", "#!/bin/sh\n")
        os.chmod(os.path.join(self.wt, "run.sh"), 0o755)
        self.write(self.wt, "run.log", "small\n")
        os.chmod(os.path.join(self.wt, "run.log"), 0o640)
        self.write(self.wt, "big.log", "x" * (65 * 1024))
        self.write(self.wt, "node_modules/pkg/index.log", "dep\n")
        result = self.create()
        manifest = self.manifest(result)
        self.assertEqual(manifest["schema_version"], 1)
        self.assertEqual(manifest["ignored"], [{"path": "run.log", "mode": 0o640}])
        self.assertEqual(manifest["ignored_skipped"], 2)
        self.assertEqual(stat.S_IMODE(os.stat(result["dir"]).st_mode), 0o700)
        self.assertEqual(self.out("git", "-C", self.repo, "rev-parse", result["head_ref"]), self.head)
        self.assertEqual(self.out("git", "-C", self.repo, "show", f"{result['stash_ref']}:tracked.txt"), "two")
        self.assertEqual(self.out("git", "-C", self.repo, "show", f"{result['stash_ref']}^3:notes/new.txt"), "draft")
        self.assertIn("100755", self.out("git", "-C", self.repo, "ls-tree", f"{result['stash_ref']}^3", "run.sh"))
        self.assertEqual(self.out("git", "-C", self.repo, "stash", "list"), "")  # the sole entry, removed
        self.assertEqual(self.out("git", "-C", self.wt, "status", "--porcelain"), "")

    def test_reapply_puts_the_work_back(self):
        self.write(self.wt, "tracked.txt", "two\n")
        self.write(self.wt, "notes/new.txt", "draft\n")
        result = self.create()
        out = self.run_script("reapply", result["dir"], self.wt)
        self.assertEqual(out.returncode, 0, out.stderr)
        self.assertEqual(sorted(line.strip() for line in self.out("git", "-C", self.wt, "status", "--porcelain").splitlines()),
                         ["?? notes/", "M tracked.txt"])

    def test_restore_brings_everything_back_with_modes(self):
        self.write(self.wt, "tracked.txt", "two\n")
        self.write(self.wt, "run.sh", "#!/bin/sh\n")
        os.chmod(os.path.join(self.wt, "run.sh"), 0o755)
        self.write(self.wt, "run.log", "small\n")
        os.chmod(os.path.join(self.wt, "run.log"), 0o640)
        result = self.create()
        self.git("-C", self.repo, "worktree", "remove", "--force", self.wt)
        self.git("-C", self.repo, "branch", "-D", "feat/x")
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 0, out.stderr)
        restored = json.loads(out.stdout)
        self.assertEqual((restored["restored"], restored["branch"], restored["stash_applied"]), (self.wt, "feat/x", True))
        with open(os.path.join(self.wt, "tracked.txt")) as handle:
            self.assertEqual(handle.read(), "two\n")
        self.assertEqual(stat.S_IMODE(os.stat(os.path.join(self.wt, "run.sh")).st_mode) & 0o111, 0o111)
        self.assertEqual(stat.S_IMODE(os.stat(os.path.join(self.wt, "run.log")).st_mode), 0o640)

    def test_private_untracked_mode_survives_reapply(self):
        self.write(self.wt, "secret-notes.txt", "mine\n")
        os.chmod(os.path.join(self.wt, "secret-notes.txt"), 0o600)
        result = self.create()
        self.assertEqual(self.manifest(result)["untracked"], [{"path": "secret-notes.txt", "mode": 0o600}])
        out = self.run_script("reapply", result["dir"], self.wt)
        self.assertEqual(out.returncode, 0, out.stderr)
        self.assertEqual(stat.S_IMODE(os.stat(os.path.join(self.wt, "secret-notes.txt")).st_mode), 0o600)

    def test_verify_catches_git_invisible_changes(self):
        self.write(self.wt, "notes.txt", "draft\n")
        result = self.create()
        os.makedirs(os.path.join(self.wt, "new-empty-dir"))
        self.assertEqual(self.run_script("verify", result["dir"], self.wt).returncode, 4)
        os.rmdir(os.path.join(self.wt, "new-empty-dir"))
        os.chmod(os.path.join(self.wt, "tracked.txt"), 0o600)
        self.assertEqual(self.run_script("verify", result["dir"], self.wt).returncode, 4)

    def test_private_and_empty_directories_survive_reapply(self):
        self.write(self.wt, "private/notes.txt", "mine\n")
        os.chmod(os.path.join(self.wt, "private"), 0o700)
        os.makedirs(os.path.join(self.wt, "empty"))
        os.chmod(os.path.join(self.wt, "empty"), 0o750)
        result = self.create()
        self.assertFalse(os.path.exists(os.path.join(self.wt, "private")))
        out = self.run_script("reapply", result["dir"], self.wt)
        self.assertEqual(out.returncode, 0, out.stderr)
        self.assertEqual(stat.S_IMODE(os.stat(os.path.join(self.wt, "private")).st_mode), 0o700)
        self.assertEqual(stat.S_IMODE(os.stat(os.path.join(self.wt, "empty")).st_mode), 0o750)

    def test_verify_catches_an_ignored_write_after_the_backup(self):
        self.write(self.wt, "notes.txt", "draft\n")
        result = self.create()
        self.assertEqual(self.run_script("verify", result["dir"], self.wt).returncode, 0)
        self.write(self.wt, "late.log", "written after\n")
        out = self.run_script("verify", result["dir"], self.wt)
        self.assertEqual(out.returncode, 4)
        self.assertIn("ignored file", json.loads(out.stdout)["why"])

    def test_someone_elses_stash_is_untouched(self):
        self.write(self.wt, "tracked.txt", "theirs\n")
        self.git("-C", self.wt, "stash", "push", "-q", "-m", "someone else's work")
        theirs = self.out("git", "-C", self.repo, "rev-parse", "refs/stash")
        self.write(self.wt, "tracked.txt", "mine\n")
        result = self.create()
        entries = self.out("git", "-C", self.repo, "stash", "list", "--format=%H").splitlines()
        self.assertEqual(entries, [self.manifest(result)["stash"], theirs])

    def test_out_of_range_mode_is_refused_before_anything_happens(self):
        self.write(self.wt, "run.log", "small\n")
        result = self.create()
        path = os.path.join(result["dir"], "manifest.json")
        manifest = self.manifest(result)
        for bad in ({"ignored": [{"path": "run.log", "mode": -1}]}, {"schema_version": True},
                    {"untracked": [{"path": ".", "mode": 0}]}, {"untracked": [{"path": "a\u0000b", "mode": 0}]},
                    {"created": "2026-13-45T99:00:00Z"}, {"created": "2026-1-1T1:2:3Z"}, {"id": "not-an-id"}):
            with self.subTest(bad=bad):
                with open(path, "w") as handle:
                    json.dump({**manifest, **bad}, handle)
                out = self.run_script("restore", result["dir"], "--to", os.path.join(self.tmp, "elsewhere"))
                self.assertEqual(out.returncode, 1)
                self.assertNotIn("Traceback", out.stderr)
                self.assertFalse(os.path.exists(os.path.join(self.tmp, "elsewhere")))

    #: The fixture's fixed clock: every backup is stamped with it, and expiry
    #: is judged at fixed offsets from it.
    FIXED = "2026-01-01T00:00:00Z"
    FIXED_EPOCH = 1767225600

    def stamp(self, result):
        manifest = self.manifest(result)
        with open(os.path.join(result["dir"], "manifest.json"), "w") as handle:
            json.dump({**manifest, "created": self.FIXED}, handle)

    def expire(self, seconds, *extra):
        out = self.run_script("expire", "--now", str(self.FIXED_EPOCH + seconds), *extra)
        self.assertIn(out.returncode, (0, 1), out.stderr)
        return json.loads(out.stdout)

    def test_expire_deletes_only_backups_30_days_old(self):
        day = 86400
        self.write(self.wt, "tracked.txt", "mine\n")
        result = self.create()
        self.stamp(result)
        half = os.path.join(self.root, "repo", "half-done")
        os.makedirs(half)
        os.utime(half, (self.FIXED_EPOCH, self.FIXED_EPOCH))
        self.assertEqual(self.expire(30 * day - 1)["expired"], [])
        dry = self.expire(30 * day, "--dry-run")
        self.assertEqual(sorted(e["dir"] for e in dry["expired"]), sorted([result["dir"], half]))
        self.assertTrue(os.path.isdir(result["dir"]))
        report = self.expire(30 * day)
        self.assertEqual(sorted(e["dir"] for e in report["expired"]), sorted([result["dir"], half]))
        self.assertEqual(report["failed"], [])
        self.assertFalse(os.path.exists(result["dir"]) or os.path.exists(half))
        self.assertEqual(self.out("git", "-C", self.repo, "for-each-ref", "refs/worktree-backups"), "")

    def test_expire_contains_one_broken_repository(self):
        self.write(self.wt, "tracked.txt", "mine\n")
        result = self.create()
        self.stamp(result)
        broken = os.path.join(self.tmp, "not-a-repo")
        os.mkdir(broken)
        path = os.path.join(result["dir"], "manifest.json")
        good = dict(self.manifest(result))
        other = os.path.join(os.path.dirname(result["dir"]), "20251201T000000Z-other-" + "a" * 12)
        shutil.copytree(result["dir"], other)
        with open(os.path.join(other, "manifest.json"), "w") as handle:
            json.dump({**good, "id": os.path.basename(other), "repository": broken}, handle)
        with open(path, "w") as handle:
            json.dump(good, handle)
        report = self.expire(31 * 86400)
        self.assertEqual([e["dir"] for e in report["failed"]], [other])
        self.assertEqual([e["dir"] for e in report["expired"]], [result["dir"]])

    def test_expire_keeps_a_shared_stash_entry_and_says_so(self):
        self.write(self.wt, "tracked.txt", "theirs\n")
        self.git("-C", self.wt, "stash", "push", "-q", "-m", "someone else's work")
        theirs = self.out("git", "-C", self.repo, "rev-parse", "refs/stash")
        self.write(self.wt, "tracked.txt", "mine\n")
        result = self.create()
        self.stamp(result)
        ours = self.manifest(result)["stash"]
        report = self.expire(31 * 86400)
        self.assertEqual(len(report["expired"]), 1)
        self.assertIn("other entries share refs/stash", report["expired"][0]["stash_entry"])
        self.assertFalse(os.path.exists(result["dir"]))
        self.assertEqual(self.out("git", "-C", self.repo, "stash", "list", "--format=%H").splitlines(), [ours, theirs])

    def test_sole_stash_entry_is_removed_and_a_shared_one_kept(self):
        self.write(self.wt, "tracked.txt", "mine\n")
        alone = self.create()
        self.assertEqual(self.out("git", "-C", self.repo, "stash", "list"), "")
        self.assertEqual(self.out("git", "-C", self.repo, "rev-parse", alone["stash_ref"]), self.manifest(alone)["stash"])

    def load(self):
        spec = importlib.util.spec_from_file_location("worktree_backup", _SCRIPT)
        assert spec and spec.loader
        module: Any = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        old_env = dict(os.environ)
        os.environ.update(self.env)
        self.addCleanup(lambda: (os.environ.clear(), os.environ.update(old_env)))
        return module

    def test_killed_right_after_the_stash_drop_leaves_a_restorable_backup(self):
        module = self.load()
        self.write(self.wt, "tracked.txt", "mine\n")
        real = module.run_git

        def dies_after_drop(cwd, *args):
            done = real(cwd, *args)
            if args[:3] == ("update-ref", "-d", "refs/stash"):
                raise KeyboardInterrupt("killed by the time budget")
            return done

        module.run_git = dies_after_drop
        with self.assertRaises(KeyboardInterrupt):
            module.create(self.repo, self.wt, "feat/x", self.head)
        self.assertEqual(self.out("git", "-C", self.repo, "stash", "list"), "")
        listing = json.loads(self.run_script("list").stdout)
        self.assertEqual(len(listing["backups"]), 1)
        out = self.run_script("restore", listing["backups"][0]["dir"], "--to", os.path.join(self.tmp, "back"))
        self.assertEqual(out.returncode, 0, out.stderr)
        with open(os.path.join(self.tmp, "back", "tracked.txt")) as handle:
            self.assertEqual(handle.read(), "mine\n")

    def test_failure_before_the_stash_touches_nothing(self):
        module = self.load()
        self.write(self.wt, "gone.txt", "untracked\n")
        self.write(self.wt, "run.log", "ignored\n")

        def racing_copy(src, dst, mode):
            os.remove(os.path.join(self.wt, "gone.txt"))
            raise OSError("disk full")

        module.copy_file = racing_copy
        with self.assertRaises(module.Failure):
            module.create(self.repo, self.wt, "feat/x", self.head)
        self.assertFalse(os.path.lexists(os.path.join(self.wt, "gone.txt")))
        self.assertTrue(os.path.isfile(os.path.join(self.wt, "run.log")))

    def test_concurrent_push_keeps_both_entries(self):
        spec = importlib.util.spec_from_file_location("worktree_backup", _SCRIPT)
        assert spec and spec.loader
        module: Any = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        self.write(self.wt, "tracked.txt", "mine\n")
        self.git("-C", self.wt, "stash", "push", "-q", "-m", "worktree-backup ours")
        ours = self.out("git", "-C", self.repo, "rev-parse", "refs/stash")
        real = module.run_git

        def racing(cwd, *args):
            if args[:2] == ("update-ref", "-d"):
                self.write(self.wt, "tracked.txt", "theirs\n")
                self.git("-C", self.wt, "stash", "push", "-q", "-m", "pushed meanwhile")
            return real(cwd, *args)

        old_env = dict(os.environ)
        os.environ.update(self.env)
        self.addCleanup(lambda: (os.environ.clear(), os.environ.update(old_env)))
        module.run_git = racing
        self.assertIn("moved while it was being dropped", module.drop_entry(self.repo, ours))
        listed = self.out("git", "-C", self.repo, "stash", "list", "--format=%H").splitlines()
        self.assertEqual(len(listed), 2)
        self.assertEqual(listed[1], ours)

    def test_restore_refuses_a_moved_ref(self):
        self.write(self.wt, "tracked.txt", "two\n")
        result = self.create()
        self.git("-C", self.repo, "worktree", "remove", "--force", self.wt)
        self.git("-C", self.repo, "update-ref", result["head_ref"], "main")
        self.git("-C", self.repo, "commit", "-q", "--allow-empty", "-m", "moves main")
        self.git("-C", self.repo, "update-ref", result["head_ref"], "main")
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 1)
        self.assertIn("not the recorded", out.stderr)
        self.assertFalse(os.path.exists(self.wt))

    def test_malformed_manifest_is_refused_and_listed(self):
        result = self.create()
        with open(os.path.join(result["dir"], "manifest.json"), "w") as handle:
            handle.write("{not json")
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 1)
        self.assertIn("not valid JSON", out.stderr)
        self.assertNotIn("Traceback", out.stderr)
        listing = json.loads(self.run_script("list").stdout)
        self.assertEqual([i["dir"] for i in listing["invalid"]], [result["dir"]])

    def test_restore_refuses_an_occupied_path(self):
        result = self.create()
        out = self.run_script("restore", result["dir"])
        self.assertEqual(out.returncode, 1)
        self.assertIn("already exists", out.stderr)

    def test_special_file_refuses_before_anything_changes(self):
        self.write(self.wt, "tracked.txt", "two\n")
        os.mkfifo(os.path.join(self.wt, "pipe.log"))
        result = self.create(expect=5)
        self.assertEqual((result["status"], result["entries"]), ("unsupported", ["pipe.log"]))
        self.assertFalse(os.path.exists(self.root))
        self.assertEqual(self.out("git", "-C", self.wt, "status", "--porcelain"), "M tracked.txt")

    @unittest.skipIf(os.geteuid() == 0, "root reads any directory")
    def test_unreadable_directory_fails_before_anything_changes(self):
        self.write(self.wt, "tracked.txt", "two\n")
        locked = os.path.join(self.wt, "locked")
        os.makedirs(locked)
        os.chmod(locked, 0)
        self.addCleanup(os.chmod, locked, 0o700)
        out = self.run_script("create", self.repo, self.wt, "--branch", "feat/x", "--head", self.head)
        self.assertEqual(out.returncode, 1)
        self.assertIn("cannot read", out.stderr)
        self.assertFalse(os.path.exists(self.root))
        self.assertIn("M tracked.txt", self.out("git", "-C", self.wt, "status", "--porcelain"))

    def test_too_many_untracked_bytes_writes_nothing(self):
        self.write(self.wt, "huge.bin", "x" * (50 * 1024 * 1024 + 1))
        result = self.create(expect=3)
        self.assertEqual(result["status"], "too-large")
        self.assertFalse(os.path.exists(self.root))
        self.assertEqual(self.out("git", "-C", self.repo, "for-each-ref", "refs/worktree-backups"), "")
        self.assertEqual(self.out("git", "-C", self.wt, "status", "--porcelain"), "?? huge.bin")

    def test_list_reports_complete_and_invalid(self):
        result = self.create()
        os.makedirs(os.path.join(self.root, "repo", "half-done"))
        out = self.run_script("list")
        listing = json.loads(out.stdout)
        self.assertEqual([b["dir"] for b in listing["backups"]], [result["dir"]])
        self.assertEqual([i["dir"] for i in listing["invalid"]], [os.path.join(self.root, "repo", "half-done")])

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
