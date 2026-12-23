import json
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import reviewer_failure as failure


class ReviewerFailureTest(unittest.TestCase):
    def test_both_providers_distinguish_limit_auth_and_other_failures(self):
        for source, category in [
            ("You've hit your usage limit private-source secret-token", "subscription usage limit"),
            ('{"error":{"code":"usage_limit_reached"}}', "subscription usage limit"),
            ("rate_limit_exceeded private-source", "provider rate or usage limit"),
            ("authentication_error secret-token", "authentication rejected"),
            ("401 unauthorized secret-token", "authentication rejected"),
            ("refresh_token_reused secret-token", "authentication rejected"),
            ("ECONNRESET secret-token", "network or TLS"),
            ("private-source secret-token", "unclassified CLI failure"),
        ]:
            for stdout, stderr in [(source, ""), ("", source)]:
                with self.subTest(source=source, stdout=bool(stdout)):
                    hint = failure.reviewer_failure_hint(stdout, stderr)
                    self.assertIn(category, hint)
                    self.assertNotIn("secret-token", hint)
                    self.assertNotIn("private-source", hint)

    def test_codex_failure_keeps_status_and_never_echoes_child_output(self):
        from io import StringIO
        for rc in [1, 17]:
            result = subprocess.CompletedProcess(["codex"], rc, '{"type":"error","message":"You\'ve hit your usage limit secret-token"}\n', "private-source")
            with patch.object(failure.subprocess, "run", return_value=result), patch("sys.stderr", new_callable=StringIO) as stderr, patch("sys.stdout", new_callable=StringIO) as stdout:
                self.assertEqual(failure.main(["run", "codex", "--", "codex", "exec"]), rc)
                self.assertEqual(stdout.getvalue(), "")
                self.assertIn("subscription usage limit", stderr.getvalue())
                self.assertNotIn("secret-token", stderr.getvalue())
                self.assertNotIn("private-source", stderr.getvalue())

    def test_codex_classifies_its_final_error_not_the_transcript(self):
        from io import StringIO
        transcript = json.dumps({"type": "item.completed", "item": {"type": "command_execution",
                                 "aggregated_output": "401 Unauthorized invalid_grant not logged in"}})
        for final, category in [
            ('{"type":"turn.failed","error":{"message":"You\'ve hit your usage limit secret-token"}}', "subscription usage limit"),
            ('{"type":"error","message":"unexpected status 401 Unauthorized secret-token"}', "authentication rejected"),
            ("", "unclassified CLI failure"),
        ]:
            result = subprocess.CompletedProcess(["codex"], 1, "".join(line + "\n" for line in (transcript, final) if line), "")
            with self.subTest(final=final), patch.object(failure.subprocess, "run", return_value=result), \
                    patch("sys.stderr", new_callable=StringIO) as stderr:
                failure.main(["run", "codex", "--", "codex", "exec", "--json"])
                self.assertIn(category, stderr.getvalue())
                self.assertNotIn("secret-token", stderr.getvalue())

    def test_codex_falls_back_to_stderr_without_an_error_event(self):
        stdout = '{"type":"item.completed","item":{"type":"agent_message","text":"You\'ve hit your usage limit"}}\n'
        stderr = "Error: Not logged in. Run `codex login` or set CODEX_API_KEY."
        self.assertEqual(failure.codex_final_error(stdout, stderr), stderr)
        self.assertIn("authentication rejected", failure.reviewer_failure_hint(failure.codex_final_error(stdout, stderr), ""))

    def test_codex_rejects_a_malformed_event_stream(self):
        from io import StringIO
        usage = '{"type":"error","message":"You\'ve hit your usage limit"}'
        for stdout in [usage + "\nprivate-source secret-token\n", usage + "\n[1]\n", usage + "\n{}\n",
                       usage + '\n{"type":null}\n',
                       usage + '\n{"type":"unknown.event"}\n', usage + '\n{"type":[]}\n',
                       usage + '\n{"type":"turn.failed","error":"secret-token"}\n']:
            result = subprocess.CompletedProcess(["codex"], 1, stdout, "")
            with self.subTest(stdout=stdout), patch.object(failure.subprocess, "run", return_value=result), \
                    patch("sys.stderr", new_callable=StringIO) as stderr:
                self.assertEqual(failure.main(["run", "codex", "--", "codex", "exec", "--json"]), 1)
                self.assertIn("not its documented event stream", stderr.getvalue())
                self.assertNotIn("usage limit", stderr.getvalue())
                self.assertNotIn("secret-token", stderr.getvalue())

    def test_success_passes_arguments_and_prompt_stream_without_replaying_output(self):
        from io import StringIO
        result = subprocess.CompletedProcess(["codex"], 0, "private-source", "secret-token")
        args = ["codex", "exec", "--output-last-message", "/tmp/result.json", "-"]
        with patch.object(failure.subprocess, "run", return_value=result) as run, patch("sys.stdout", new_callable=StringIO) as output:
            self.assertEqual(failure.main(["run", "codex", "--", *args]), 0)
            self.assertEqual(run.call_args.args[0], args)
            self.assertNotIn("input", run.call_args.kwargs)
            self.assertEqual(json.loads(output.getvalue()), {"reviewer":"codex", "cli_completed":True})

    def test_launch_failure_is_actionable_and_invalid_invocations_do_not_run(self):
        from io import StringIO
        with patch.object(failure.subprocess, "run", side_effect=FileNotFoundError("private-source")), patch("sys.stderr", new_callable=StringIO) as output:
            self.assertEqual(failure.main(["run", "codex", "--", "codex"]), 127)
            self.assertNotIn("private-source", output.getvalue())
        with patch.object(failure.subprocess, "run") as run, patch("sys.stderr", new_callable=StringIO):
            self.assertEqual(failure.main(["run", "codex", "--", "other"]), 2)
            run.assert_not_called()


if __name__ == "__main__":
    unittest.main()
