"""Shape checks for the local cleanup result rendered by the session-start hook."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str((Path(__file__).resolve().parents[3] / "skills/release/lib")))

from prune_result import prune_schema_error


def prune_doc(**over):
    doc = {"worktrees_removed": [], "worktrees_kept": [], "branches_deleted": [], "branches_kept": [], "failed": []}
    doc.update(over)
    return doc


class PruneResultTest(unittest.TestCase):
    def test_whole_prune_result_passes(self):
        kept = [{"path": "/w/a", "reason": "dirty", "age_hours": 30, "dirty_files": 2, "command": "git -C /w/a status"},
                {"path": "/w/b", "reason": "locked"},
                {"path": "/w/d", "reason": "operation-in-progress", "operation": "rebase", "command": "git -C /w/d status"},
                {"path": "/w/e", "reason": "credential-files", "credential_files": [".env"], "command": "git -C /w/e status --ignored"},
                {"path": "/w/f", "reason": "cloud-storage"},
                {"path": "/w/g", "reason": "backup-too-large", "untracked_bytes": 9, "untracked_files": 1, "command": "c"},
                {"path": "/w/h", "reason": "backup-unsupported", "special_entries": ["p"], "special_count": 1, "command": "c"}]
        branches = [{"branch": "feat/x", "reason": "unpushed", "unpushed_commits": 1, "age_hours": 40, "command": "git push"}]
        self.assertIsNone(prune_schema_error(prune_doc(worktrees_kept=kept, branches_kept=branches,
                                                       failed=[{"target": "/w/c", "error": "busy"}])))

    def test_malformed_prune_results_are_named(self):
        cases = {
            "not a JSON object": [],
            "no failed list": prune_doc(failed=None),
            "a malformed worktrees_removed entry": prune_doc(worktrees_removed=[None]),
            "a malformed branches_deleted entry": prune_doc(branches_deleted=[{}]),
            "a malformed worktrees_kept entry": prune_doc(worktrees_kept=[None]),
            "a malformed dirty worktree entry": prune_doc(worktrees_kept=[{"path": "/w/a", "reason": "dirty"}]),
            "a malformed operation-in-progress worktree entry": prune_doc(worktrees_kept=[{"path": "/w/a", "reason": "operation-in-progress"}]),
            "a malformed credential-files worktree entry": prune_doc(worktrees_kept=[
                {"path": "/w/a", "reason": "credential-files", "credential_files": [1], "command": "c"}]),
            "a malformed backup-unsupported worktree entry": prune_doc(worktrees_kept=[{"path": "/w/a", "reason": "backup-unsupported"}]),
            "a malformed backup-too-large worktree entry": prune_doc(worktrees_kept=[{"path": "/w/a", "reason": "backup-too-large"}]),
            "a malformed branches_kept entry": prune_doc(branches_kept=[{"reason": "unpushed"}]),
            "a malformed unpushed branch entry": prune_doc(branches_kept=[{"branch": "b", "reason": "unpushed"}]),
            "a malformed failed entry": prune_doc(failed=[{"target": "/w/a"}]),
        }
        for why, doc in cases.items():
            with self.subTest(why=why):
                self.assertEqual(prune_schema_error(doc), why)


if __name__ == "__main__":
    unittest.main()
