"""The merge guard denies raw PR merges and allows everything else."""

import json
import subprocess
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HOOK = ROOT / "skills/release/hooks/merge-guard.py"


def run(payload):
    data = payload if isinstance(payload, str) else json.dumps(payload)
    return subprocess.run([sys.executable, str(HOOK)], input=data,
                          capture_output=True, text=True, check=False)


def shell(command, tool="Bash"):
    return run({"tool_name": tool, "tool_input": {"command": command}})


class MergeGuardTest(unittest.TestCase):
    def test_denies_raw_merges(self):
        for command in ("gh pr merge 12 --merge", "cd w && gh pr merge 5",
                        "GH_TOKEN=x gh pr merge 5", "x=$(gh pr merge 3)",
                        "gh api -X PUT repos/o/r/pulls/7/merge"):
            with self.subTest(command=command):
                result = shell(command)
                self.assertEqual(result.returncode, 2)
                self.assertIn("merge-pr.sh", result.stderr)

    def test_denial_names_the_pr(self):
        self.assertIn("PR #12", shell("gh pr merge 12 --merge").stderr)
        self.assertIn("PR #7", shell("gh api -X PUT repos/o/r/pulls/7/merge").stderr)

    def test_covers_cursor_shell_tool(self):
        self.assertEqual(shell("gh pr merge 1", tool="Shell").returncode, 2)

    def test_allows_other_commands(self):
        for command in ("bash skills/release/merge-pr.sh o r 5 " + "a" * 40,
                        "grep 'gh pr merge' f", 'echo "use gh pr merge"',
                        "gh pr view 5", "gh api repos/o/r/pulls/7/reviews"):
            with self.subTest(command=command):
                self.assertEqual(shell(command).returncode, 0)

    def test_ignores_merge_text_in_multiline_arguments(self):
        body = "Side note: it blocks\ngh pr merge 5\nin a body."
        for command in (f"gh issue create --title t --body '{body}'",
                        f'gh issue create --title t --body "{body}"',
                        f"gh issue create --body-file - <<'EOF'\n{body}\nEOF\ngh pr view 5",
                        f"cat > f <<EOF\ndon't\n{body}\nEOF",
                        "cat <<'EOF'\n$(gh pr merge 5)\nEOF",
                        "gh pr view 5 # then gh pr merge 5"):
            with self.subTest(command=command):
                self.assertEqual(shell(command).returncode, 0)

    def test_denies_merge_after_multiline_argument(self):
        for command in ("gh issue comment 5 --body 'a\nb' && gh pr merge 5",
                        "cat <<EOF\nx\nEOF\ngh pr merge 5",
                        'echo "a\n$(gh pr merge 5)"',
                        "cat <<EOF\nx\n$(gh pr merge 5)\nEOF",
                        "cat <<EOF\n`gh pr merge 5`\nEOF",
                        "cat <<EOF\n$(printf ')' >/dev/null; gh pr merge 5)\nEOF",
                        "echo it\\'s done; gh pr merge 5",
                        "# don't wait\ngh pr merge 5"):
            with self.subTest(command=command):
                self.assertEqual(shell(command).returncode, 2)

    def test_ignores_patch_text(self):
        self.assertEqual(shell("+gh pr merge 5", tool="apply_patch").returncode, 0)

    def test_ignores_non_command_fields(self):
        result = run({"tool_name": "Edit",
                      "tool_input": {"file_path": "x.md", "new_string": "gh pr merge 5"}})
        self.assertEqual(result.returncode, 0)

    def test_unreadable_input_allows_with_diagnostic(self):
        result = run("not json")
        self.assertEqual(result.returncode, 0)
        self.assertIn("unreadable hook input", result.stderr)

    def test_manifests_register_the_hook(self):
        plugin = json.loads((ROOT / ".tessl-plugin/plugin.json").read_text())
        for agent in ("claude-code", "codex"):
            entry = plugin["nativeHooks"][agent]["PreToolUse"][0]
            self.assertEqual(entry["matcher"], "Bash")
            self.assertIn("skills/release/hooks/merge-guard.py", entry["hooks"][0]["command"])
        manifest = (ROOT / "agent-plugin.yaml").read_text()
        self.assertIn("event: pre-tool-use\n      tool: shell\n      path: skills/release/hooks/merge-guard.py", manifest)


if __name__ == "__main__":
    unittest.main()
