#!/usr/bin/env python3
"""landed-proof.py proves, step by step, that work landed on the default branch.

Each case builds a throwaway origin and clone. Cases that must not reach the
network pass the default branch and tip explicitly; the merged-pr cases put a
fake `gh` first on PATH and point origin's URL at a GitHub name only after the
clone, so nothing contacts GitHub.
"""

import json
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest

_SCRIPT = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../../skills/release/landed-proof.py"))

_ENV = {
    **os.environ,
    "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@example.invalid",
    "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@example.invalid",
    "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1",
}


def run(*args, cwd=None, env=None):
    return subprocess.run(args, cwd=cwd, env=env or _ENV, capture_output=True, text=True, check=True).stdout.strip()


class Repo(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        self.addCleanup(shutil.rmtree, self.tmp)
        self.origin = os.path.join(self.tmp, "origin.git")
        self.clone = os.path.join(self.tmp, "clone")
        run("git", "init", "-q", "--bare", "-b", "main", self.origin)
        run("git", "clone", "-q", self.origin, self.clone)
        self.commit("base.txt", "a\nb\nc\n", "base")
        self.git("push", "-q", "origin", "main")

    def git(self, *args):
        return run("git", "-C", self.clone, *args)

    def commit(self, name, text, message):
        with open(os.path.join(self.clone, name), "w") as handle:
            handle.write(text)
        self.git("add", name)
        self.git("commit", "-q", "-m", message)
        return self.git("rev-parse", "HEAD")

    def feature(self, name="f.txt", text="feature\n", branch="feat"):
        self.git("switch", "-q", "-c", branch, "main")
        head = self.commit(name, text, "feature")
        self.git("switch", "-q", "main")
        return head

    def invoke(self, *args, env=None):
        return subprocess.run([sys.executable, _SCRIPT, self.clone, *args], env=env or _ENV, capture_output=True, text=True)

    def proof(self, *args, env=None) -> dict:
        out = self.invoke(*args, env=env)
        self.assertEqual(out.returncode, 0, out.stderr)
        return json.loads(out.stdout)

    def refused(self, *args, expect):
        out = self.invoke(*args)
        self.assertEqual(out.returncode, expect, out.stderr)
        return out

    def local(self, *args, steps="ancestor,tree-equal"):
        tip = self.git("rev-parse", "main")
        return self.proof(*args, "--default-branch", "main", "--default-tip", tip, "--steps", steps)


class Steps(Repo):
    def test_ancestor(self):
        head = self.feature()
        self.git("merge", "-q", "--ff-only", "feat")
        result = self.local("--head", head)
        self.assertEqual((result["landed"], result["step"]), (True, "ancestor"))
        self.assertTrue(result["complete"])

    def test_squash_merge_is_tree_equal(self):
        head = self.feature()
        self.git("merge", "-q", "--squash", "feat")
        self.git("commit", "-q", "-m", "squash")
        self.commit("other.txt", "x\n", "later work")
        result = self.local("--branch", "feat")
        self.assertEqual((result["landed"], result["step"]), (True, "tree-equal"))
        self.assertEqual(result["head"], head)

    def test_patch_landed_elsewhere_in_a_repeated_block_is_not_landed(self):
        block = "x = 1\n"
        self.commit("rep.txt", block + "sep\n" + block, "two identical blocks")
        self.git("push", "-q", "origin", "main")
        self.feature(name="rep.txt", text=block + "sep\n" + "x = 2\n")
        self.commit("rep.txt", "x = 2\n" + "sep\n" + block, "the same edit to the other block")
        result = self.local("--branch", "feat")
        self.assertFalse(result["landed"])

    def test_squash_then_conflicting_rework_is_not_landed(self):
        self.feature(name="base.txt", text="a\nB\nc\n")
        self.commit("other.txt", "x\n", "unrelated work first")
        self.git("cherry-pick", "feat")
        self.commit("base.txt", "a\nBB\nc\n", "rework the line")
        self.assertFalse(self.local("--branch", "feat")["landed"])

    def test_unmerged_work_is_not_landed(self):
        head = self.feature()
        result = self.local("--head", head)
        self.assertFalse(result["landed"])
        self.assertIsNone(result["step"])
        self.assertTrue(result["complete"])

    def test_one_extra_commit_after_a_squash_is_not_landed(self):
        self.feature()
        self.git("merge", "-q", "--squash", "feat")
        self.git("commit", "-q", "-m", "squash")
        self.git("switch", "-q", "feat")
        self.commit("late.txt", "late\n", "after review")
        self.git("switch", "-q", "main")
        self.assertFalse(self.local("--branch", "feat")["landed"])

    def test_empty_commits_are_not_landed(self):
        self.git("switch", "-q", "-c", "feat", "main")
        self.git("commit", "-q", "--allow-empty", "-m", "notes only")
        self.git("switch", "-q", "main")
        result = self.local("--branch", "feat")
        self.assertFalse(result["landed"])
        self.assertIn("changes nothing", result["checks"][1]["detail"])

    def test_reads_origin_default_when_not_given(self):
        head = self.feature()
        self.git("merge", "-q", "--ff-only", "feat")
        self.git("push", "-q", "origin", "main")
        result = self.proof("--head", head, "--steps", "ancestor")
        self.assertEqual((result["landed"], result["default_branch"]), (True, "main"))


class MergedPr(Repo):
    def setUp(self):
        super().setUp()
        self.bin = os.path.join(self.tmp, "bin")
        os.mkdir(self.bin)
        self.env = {**_ENV, "PATH": self.bin + os.pathsep + _ENV["PATH"]}

    def fake_gh(self, pr_list, pulls, fail=False):
        listing = os.path.join(self.tmp, "list.json")
        commits = os.path.join(self.tmp, "pulls.json")
        with open(listing, "w") as handle:
            json.dump(pr_list, handle)
        with open(commits, "w") as handle:
            json.dump(pulls, handle)
        gh = os.path.join(self.bin, "gh")
        body = "echo 'HTTP 502' >&2; exit 1" if fail else (
            f'case "$1" in pr) cat {listing} ;; api) cat {commits} ;; *) exit 9 ;; esac')
        with open(gh, "w") as handle:
            handle.write(f"#!/bin/sh\n{body}\n")
        os.chmod(gh, os.stat(gh).st_mode | stat.S_IEXEC)
        self.git("remote", "set-url", "origin", "https://github.com/acme/widgets.git")

    def merged(self, *args):
        tip = self.git("rev-parse", "main")
        return self.proof(*args, "--default-branch", "main", "--default-tip", tip, "--steps", "merged-pr", env=self.env)

    def test_pr_head_equals_head(self):
        head = self.feature()
        self.fake_gh([{"number": 7, "headRefOid": head, "baseRefName": "main"}], [])
        result = self.merged("--branch", "feat")
        self.assertEqual((result["landed"], result["step"]), (True, "merged-pr"))
        self.assertIn("PR #7", result["detail"])

    def test_found_by_commit_without_branch(self):
        head = self.feature()
        self.fake_gh([], [{"number": 8, "merged_at": "2026-12-01T00:00:00Z", "head": {"sha": head}, "base": {"ref": "main"}}])
        self.assertTrue(self.merged("--head", head)["landed"])

    def test_local_commit_after_pr_head(self):
        pr_head = self.feature()
        self.git("switch", "-q", "feat")
        self.commit("late.txt", "late\n", "after merge")
        self.git("switch", "-q", "main")
        self.fake_gh([{"number": 7, "headRefOid": pr_head, "baseRefName": "main"}], [])
        result = self.merged("--branch", "feat")
        self.assertFalse(result["landed"])
        self.assertIn("1 local commit(s) after PR #7", result["checks"][0]["detail"])

    def test_pr_into_another_base(self):
        head = self.feature()
        self.fake_gh([{"number": 7, "headRefOid": head, "baseRefName": "release"}], [])
        self.assertFalse(self.merged("--branch", "feat")["landed"])

    def test_copy_without_its_sibling_names_the_fix(self):
        head = self.feature()
        self.fake_gh([{"number": 7, "headRefOid": head, "baseRefName": "main"}], [])
        alone = os.path.join(self.tmp, "alone")
        os.mkdir(alone)
        shutil.copy(_SCRIPT, alone)
        tip = self.git("rev-parse", "main")
        out = subprocess.run([sys.executable, os.path.join(alone, "landed-proof.py"), self.clone, "--branch", "feat",
                              "--default-branch", "main", "--default-tip", tip, "--steps", "merged-pr"],
                             env=self.env, capture_output=True, text=True)
        result = json.loads(out.stdout)
        self.assertFalse(result["complete"])
        self.assertIn("origin-repo.py not found beside landed-proof.py", result["checks"][0]["detail"])

    def test_gh_failure_is_incomplete(self):
        self.feature()
        self.fake_gh([], [], fail=True)
        result = self.merged("--branch", "feat")
        self.assertFalse(result["landed"])
        self.assertFalse(result["complete"])
        self.assertEqual(result["checks"][0]["result"], "error")


class Refusals(Repo):
    def test_usage(self):
        self.refused(expect=2)
        self.refused("--head", "HEAD", "--steps", "bogus", expect=2)
        self.refused("--head", "HEAD", "--steps", "upstream-gone", expect=2)
        self.refused("--head", "HEAD", "--steps", "cherry", expect=2)
        self.refused("--head", "HEAD", "--default-tip", "HEAD", expect=2)

    def test_unknown_branch(self):
        out = self.refused("--branch", "nope", "--default-branch", "main", "--default-tip", "HEAD", expect=1)
        self.assertIn("branch nope is not present", out.stderr)

    def test_default_tip_not_held(self):
        out = self.refused("--head", "HEAD", "--default-branch", "main", "--default-tip", "0" * 40, expect=1)
        self.assertIn("fetch origin", out.stderr)


if __name__ == "__main__":
    unittest.main()
