"""Tag ownership, clean source and a fresh default gate the ACR publisher."""

import fnmatch
import itertools
import json
import os
import re
import shutil
import subprocess
import tempfile
import textwrap
import unittest
from pathlib import Path


SOURCE = Path(__file__).resolve().parents[3] / "skills/release/publish-acr.sh"
ACTION = SOURCE.parents[2] / ".github/actions/publish-acr/action.yml"


class PublishAcrTest(unittest.TestCase):
    def setUp(self):
        holder = tempfile.TemporaryDirectory()
        self.addCleanup(holder.cleanup)
        self.root = Path(holder.name)
        self.remote = self.root / "origin.git"
        self.repo = self.root / "package with spaces"
        self.bin = self.root / "bin"
        self.bin.mkdir()
        self.env = {**os.environ, "PATH": str(self.bin) + os.pathsep + os.environ["PATH"],
                    "GIT_AUTHOR_NAME": "fixture", "GIT_AUTHOR_EMAIL": "fixture@example.invalid",
                    "GIT_COMMITTER_NAME": "fixture", "GIT_COMMITTER_EMAIL": "fixture@example.invalid"}
        self.git("init", "--bare", "-q", "--initial-branch=main", str(self.remote), cwd=self.root)
        self.git("clone", "-q", str(self.remote), str(self.repo), cwd=self.root)
        (self.repo / "agent-plugin.yaml").write_text("schemaVersion: 3\nname: o/r\nversion: 0.1.0\n")
        self.git("add", ".")
        self.git("commit", "-qm", "fixture")
        self.git("push", "-qu", "origin", "main")
        self.head = self.git("rev-parse", "HEAD").strip()
        fake = self.bin / "acr"
        fake.write_text("#!/usr/bin/env python3\nimport json,sys\nfrom pathlib import Path\n"
                        "if sys.argv[1] == 'validate':\n"
                        " print(json.dumps({'result':{'valid':True,'version':'0.4.0'}}))\n"
                        "else:\n Path(sys.argv[2]).parent.joinpath('published').touch()\n"
                        " print(json.dumps({'ok':True,'command':'publish'}))\n")
        fake.chmod(0o755)

    def git(self, *args, cwd=None):
        result = subprocess.run(["git", *args], cwd=cwd or self.repo, env=self.env,
                                capture_output=True, text=True, check=True)
        return result.stdout

    def publish(self, source=None):
        return subprocess.run(["bash", str(SOURCE), str(self.repo), *([source] if source else [])], cwd=self.root,
                              env=self.env, capture_output=True, text=True)

    def gate_fixture(self):
        self.env.update(GITHUB_REPOSITORY="o/r", GH_TOKEN="fixture-github",
                        GIT_CONFIG_GLOBAL=str(self.root / "gitconfig"))
        self.git("config", "--global", f"url.{self.remote}.insteadOf", "https://github.com/o/r.git")
        for name in ("alpha", "beta"):
            directory = self.repo / "skills" / name
            directory.mkdir(parents=True)
            (directory / "SKILL.md").write_text("fixture\n")
        self.commit_source()
        self.base = self.head
        self.git("tag", "v0.1.0")
        self.git("push", "-q", "origin", "v0.1.0")
        (self.bin / "base").write_text(self.base)
        (self.bin / "head").write_text(self.head)
        (self.bin / "pr-base").write_text(self.base)
        self.history = self.bin / "history"
        self.history.write_text("[]")
        (self.repo / "agent-plugin.yaml").write_text("schemaVersion: 3\nname: o/r\nversion: 0.4.0\n")
        self.commit_source()
        self.calls = self.bin / "calls"
        self.verdict = self.bin / "verdict"
        self.answer = {"ok": True, "result": {"model": "fixture-model", "rubric_version": "v4",
                       "dimensions": {key: {"score": 3} for key in
                                      ("description", "structure", "concision", "clarity")}}}
        for command, script in {
            "claude": """
                (here / "quality-call").touch()
                print(json.dumps(dict(is_error=False, subtype="success", modelUsage={"claude-sonnet-fixture": {}},
                                      structured_output=dict(summary="Clean.", findings=[]))))
            """,
            "acr": """
                op = sys.argv[1]
                if op == "validate":
                    manifest = (Path(sys.argv[2]) / "agent-plugin.yaml").read_text().splitlines()
                    version = next(line.split()[1] for line in manifest if line.startswith("version:"))
                    emit(dict(ok=True, result=dict(valid=True, name="o/r", version=version)))
                elif op == "lint":
                    assert sys.argv[2:] == ["--json"]
                    if (here / "lint-fail").exists():
                        code = (here / "lint-fail").read_text() or "skill_lint_failed"
                        print(json.dumps(dict(ok=False, command="lint", error=dict(code="skill_lint_failed"),
                                              result=dict(skills=[dict(error=dict(code=code))]))),
                              file=sys.stderr)
                        sys.exit(1)
                    emit(dict(ok=True, result=dict(skills=[dict(path=str(p)) for p in
                                                         Path(".").glob("skills/*/SKILL.md")])))
                elif op == "review":
                    assert sys.argv[3:] == ["--runner", "claude", "--json"]
                    assert os.getenv("CLAUDE_CODE_OAUTH_TOKEN") == "fixture-subscription"
                    assert "GH_TOKEN" not in os.environ
                    with (here / "calls").open("a") as log:
                        print(sys.argv[2], file=log)
                    print((here / "answer").read_text())
                    failure = here / "review-fail"
                    if failure.exists() and failure.read_text() in sys.argv[2]:
                        sys.exit(1)
                elif op == "publish":
                    (here / "published").touch()
                    emit(dict(ok=True))
                else:
                    sys.exit(2)
            """,
            "gh": """
                route = next(x for x in sys.argv if x.startswith("repos/"))
                if "/actions/workflows/" in route:
                    assert os.environ["GH_TOKEN"] in ("central-read", "central-dispatch")
                    history = json.loads((here / "history").read_text())
                    page = int(route.split("page=")[-1])
                    emit(dict(workflow_runs=history[(page-1)*100:page*100]))
                    sys.exit(0)
                base = (here / "base").read_text()
                head = (here / "head").read_text()
                pr = dict(number=7, state="open", created_at="2025-01-01T00:00:00Z",
                          base=dict(ref="main", sha=(here / "pr-base").read_text()),
                          head=dict(sha=head, repo=dict(full_name="o/r")))
                if route.endswith("/pulls/7"):
                    emit(pr)
                elif "/reviews" in route:
                    file = here / "verdict"
                    if "--method" in sys.argv:
                        data = json.load(sys.stdin)
                        data.update(id=1, submitted_at="2025-01-01T00:00:00Z",
                                    user=dict(login="jbaruch-claude-reviewer[bot]"),
                                    state={"APPROVE":"APPROVED","REQUEST_CHANGES":"CHANGES_REQUESTED"}[data["event"]])
                        file.write_text(json.dumps(data))
                        emit(data)
                    else:
                        assert "--paginate" in sys.argv
                        rows = [json.loads(file.read_text())] if file.exists() else []
                        emit([[], rows] if "--slurp" in sys.argv else rows)
                elif "/commits/" in route:
                    merge = here / "merge"
                    merged_sha = merge.read_text() if merge.exists() else head
                    pr.update(merged_at="2025-01-02T00:00:00Z", merge_commit_sha=merged_sha)
                    emit([[pr]] if route.split("/")[4] == merged_sha else [[]])
                elif "/releases?" in route:
                    assets = [dict(name=n, id=i, state="uploaded") for i, n in enumerate(
                              ["acr-package.json", "checksums.txt", "r-0.1.0.tar.gz"], 1)]
                    emit([[dict(draft=True, prerelease=False, tag_name="v0.2.0"),
                           dict(draft=False, prerelease=False, published_at="2024-02-01T00:00:00Z",
                                tag_name="tools", assets=[])],
                          [dict(draft=False, prerelease=False, published_at="2024-01-01T00:00:00Z",
                                tag_name="v0.1.0", assets=assets)]] if base else [[]])
                elif route.endswith("/assets/1"):
                    emit(dict(metadataVersion=1, name="o/r", tag="v0.1.0", version="0.1.0", commit=base,
                              archive=dict(name="r-0.1.0.tar.gz"),
                              files=[dict(path="skills/"+n+"/SKILL.md") for n in ["alpha", "beta"]]))
                elif route.endswith("/git/ref/tags/v0.1.0"):
                    emit(dict(object=dict(sha=base)))
                else:
                    sys.exit(1)
            """,
        }.items():
            stub = self.bin / command
            stub.write_text("#!/usr/bin/env python3\nimport json, os, sys\nfrom pathlib import Path\n"
                            "here = Path(__file__).parent\ndef emit(obj): print(json.dumps(obj))\n"
                            + textwrap.dedent(script))
            stub.chmod(0o755)

    def commit_source(self):
        self.git("add", "-A")
        self.git("commit", "-qm", "package", "--allow-empty")
        if not (self.bin / "pr-base").exists():
            self.git("push", "-q", "origin", "main")
        self.head = self.git("rev-parse", "HEAD").strip()

    def fleet(self, answer=None, unavailable=False, limit=2, manual=False, dispatch_head=None):
        (self.bin / "answer").write_text(json.dumps(self.answer) if answer is None else answer)
        (self.bin / "head").write_text(self.head)
        self.git("push", "-q", "origin", "HEAD:refs/pull/7/head")
        review = SOURCE.parents[2] / ".github/claude-review/review.py"
        dispatch_head = self.head if dispatch_head is None else dispatch_head
        event = self.bin / "event.json"
        event.write_text(json.dumps({"inputs": {"head": dispatch_head}}))
        title = f"Fleet quality r#7 at {dispatch_head}"
        history = json.loads(self.history.read_text())
        number = history[0]["run_number"] + 1 if history else 1
        if manual:
            number = next(r["run_number"] for r in reversed(history) if r["display_title"] == title)
        else:
            history.insert(0, dict(run_number=number, id=number, display_title=title, created_at="2025-01-02T00:00:00Z"))
            self.history.write_text(json.dumps(history))
        env = dict(self.env, GITHUB_REPOSITORY="o/central", ACTIONS_READ_TOKEN="central-read",
                   GITHUB_EVENT_PATH=str(event), GITHUB_RUN_NUMBER=str(number),
                   GITHUB_RUN_ATTEMPT="2" if manual else "1", REVIEWER_LOGIN="jbaruch-claude-reviewer[bot]",
                   ACR_SKILL_LIMIT=str(limit), CLAUDE_CODE_OAUTH_TOKEN="fixture-subscription")
        result = subprocess.run(["python3", "-B", str(review), "o", "r", "7", "main"], cwd=self.root,
                                env=env, capture_output=True, text=True)
        if unavailable:
            self.assertEqual(result.returncode, 1, result.stderr)
            self.assertIn("error:", result.stderr)
            self.assertFalse(self.verdict.exists())
        else:
            self.assertEqual(result.returncode, 0, result.stderr)
        return result

    def poll(self, items, number):
        poll = SOURCE.parents[2] / ".github/claude-review/acr_attempt.py"
        env = dict(self.env, GITHUB_RUN_NUMBER=str(number), DISPATCH_TOKEN="central-dispatch",
                   ACR_SKILL_GATE_REPOS='{"r":2}')
        result = subprocess.run(["python3", str(poll)], text=True, input=json.dumps(items),
                                env=env, capture_output=True, check=True)
        return json.loads(result.stdout)

    def gated_publish(self, blocked=False):
        self.git("push", "-q", "origin", "HEAD:main")
        tags_before = self.git("tag").splitlines()
        result = subprocess.run(["bash", str(SOURCE), str(self.repo), self.head, "true"], cwd=self.root,
                                env=self.env, capture_output=True, text=True)
        self.assertEqual(result.returncode, 2 if blocked else 0, result.stderr)
        for directory in (self.repo, self.remote):
            self.assertEqual(self.git("tag", cwd=directory).splitlines(), tags_before if blocked else sorted(tags_before + ["v0.4.0"]))
        self.assertEqual((self.bin / "published").exists(), not blocked)
        return result

    def test_review_script_change_across_failed_release_once_and_tag_equivalent_merge(self):
        self.gate_fixture()
        (self.repo / "skills/alpha/run.sh").write_text("changed\n")
        self.commit_source()
        self.git("tag", "v0.2.0")
        self.git("push", "-q", "origin", "v0.2.0")
        (self.repo / "CHANGELOG.md").write_text("0.4.0\n")
        self.commit_source()
        result = self.fleet()
        for field in ("fixture-model", "v4", "description", "structure", "concision", "clarity"):
            self.assertIn(field, result.stderr)
        self.assertEqual(json.loads(self.fleet().stdout)["state"], "already_reviewed")
        self.commit_source()  # Merge SHA differs from the reviewed head, tree is identical.
        (self.bin / "merge").write_text(self.head)
        self.gated_publish()
        self.assertEqual(self.calls.read_text().splitlines(), ["./skills/alpha/SKILL.md"])

    def test_first_publication_and_unreliable_baseline_review_every_skill(self):
        self.gate_fixture()
        for base in ("", "b" * 40):
            with self.subTest(base=base):
                (self.bin / "base").write_text(base)
                self.fleet()
                self.assertEqual(self.calls.read_text().splitlines(),
                                 ["./skills/alpha/SKILL.md", "./skills/beta/SKILL.md"])
                self.calls.unlink()
                self.verdict.unlink()
                self.commit_source()

    def test_failed_batch_is_reserved_across_polls_and_queued_dispatches(self):
        self.gate_fixture()
        (self.repo / "skills/alpha/ref.md").write_text("changed")
        self.commit_source()
        (self.bin / "base").write_text("")
        (self.bin / "review-fail").write_text("beta")
        self.fleet(unavailable=True)
        paid = self.calls.read_text().splitlines()
        self.assertEqual(paid, ["./skills/alpha/SKILL.md", "./skills/beta/SKILL.md"])
        (self.bin / "quality-call").unlink()
        # The previous attempt sits beyond the first API page among unrelated runs.
        first, = json.loads(self.history.read_text())
        other = f"Fleet quality other#7 at {self.head}"
        later = [dict(first, run_number=n, id=n, display_title=other) for n in range(101, 1, -1)]
        self.history.write_text(json.dumps(later + [first]))
        item = dict(repo="r", number=7, head_sha=self.head, created_at="2025-01-01T00:00:00Z")
        new = dict(item, head_sha="c" * 40)
        self.assertEqual(self.poll([item, new], 101), [new])
        duplicate = self.fleet(unavailable=True)
        self.assertEqual(self.calls.read_text().splitlines(), paid)
        self.assertFalse((self.bin / "quality-call").exists())
        self.assertIn("Manually rerun fleet run 1", duplicate.stderr)
        (self.bin / "review-fail").unlink()
        # A release lookup which failed at review time recovers before tagging.
        self.fleet(manual=True)
        (self.bin / "base").write_text(self.base)
        self.gated_publish()
        self.assertEqual(self.calls.read_text().splitlines(), paid * 2)

    def test_unproven_history_and_stale_dispatch_cannot_spend(self):
        self.gate_fixture()
        self.fleet(unavailable=True, dispatch_head=self.base)
        self.history.write_text(json.dumps([dict(run_number=4, id=4, display_title="unrelated",
                                                created_at="2025-01-02T00:00:00Z")]))
        gated = dict(repo="r", number=7, head_sha=self.head, created_at="2025-01-01T00:00:00Z")
        ungated = dict(gated, repo="ordinary")
        self.assertEqual(self.poll([gated, ungated], 4), [ungated])
        self.assertIn("Cannot verify fleet workflow history", self.fleet(unavailable=True).stderr)
        self.assertFalse((self.bin / "quality-call").exists())
        self.assertFalse(self.calls.exists())

    def test_post_merge_auto_bump_child_never_tags(self):
        self.gate_fixture()
        self.fleet()
        (self.bin / "merge").write_text(self.head)
        (self.repo / "agent-plugin.yaml").write_text("schemaVersion: 3\nname: o/r\nversion: 0.5.0\n")
        self.commit_source()
        self.assertIn("Post-merge auto-bump", self.gated_publish(blocked=True).stderr)

    def test_inherited_manifest_version_cannot_authorize_a_tag(self):
        self.gate_fixture()
        (self.bin / "pr-base").write_text(self.head)
        (self.repo / "skills/alpha/ref.md").write_text("changed")
        self.commit_source()
        self.assertIn("No version bump", self.fleet().stderr)
        self.assertFalse(self.calls.exists())
        self.assertIn("version bump", self.gated_publish(blocked=True).stderr)

    def test_reference_and_directory_rename_use_current_paths(self):
        self.gate_fixture()
        (self.repo / "skills/alpha/ref.md").write_text("changed")
        self.git("mv", "skills/beta", "skills/gamma")
        self.commit_source()
        self.fleet()
        self.assertEqual(self.calls.read_text().splitlines(), ["./skills/alpha/SKILL.md", "./skills/gamma/SKILL.md"])

    def test_lint_failure_prevents_review_and_tag_even_with_prior_approval(self):
        self.gate_fixture()
        (self.bin / "base").write_text("")
        (self.bin / "lint-fail").write_text("skill_operation_cancelled")
        self.fleet(unavailable=True)
        (self.bin / "lint-fail").write_text("")
        self.fleet(manual=True)
        self.assertFalse(self.calls.exists())
        self.assertEqual(json.loads(self.verdict.read_text())["state"], "CHANGES_REQUESTED")
        (self.bin / "lint-fail").unlink()
        self.verdict.unlink()
        self.fleet(manual=True)
        (self.bin / "lint-fail").touch()
        self.gated_publish(blocked=True)

    def test_unscored_low_malformed_and_unsuccessful_reviews_never_tag(self):
        self.gate_fixture()
        (self.bin / "base").write_text("")
        for key, value in (("description", 2), ("structure", None), ("concision", "3"), ("clarity", 5),
                           ("clarity", 3.0), ("missing", None), ("ok", False), ("json", None),
                           ("duplicate", None), ("exit", 1)):
            with self.subTest(key=key, value=value):
                data = json.loads(json.dumps(self.answer))
                if key == "missing":
                    del data["result"]["dimensions"]["clarity"]
                elif key == "ok":
                    data["ok"] = value
                elif key == "exit":
                    (self.bin / "review-fail").touch()
                elif key not in ("json", "duplicate"):
                    data["result"]["dimensions"][key]["score"] = value
                output = json.dumps(data)
                if key == "duplicate":
                    output = '{"ok":false,' + output[1:]
                self.fleet("{" if key == "json" else output, unavailable=key != "description")
                if key == "description":
                    self.assertEqual(json.loads(self.verdict.read_text())["state"], "CHANGES_REQUESTED")
                self.assertEqual(self.calls.read_text().splitlines(), ["./skills/alpha/SKILL.md"])
                self.gated_publish(blocked=True)
                self.verdict.unlink(missing_ok=True)
                self.calls.unlink()
                if key != "exit":
                    self.commit_source()
        (self.bin / "review-fail").unlink()
        self.fleet(manual=True)
        self.gated_publish()

    def test_version_only_release_requires_verdict_without_paid_scoring(self):
        self.gate_fixture()
        self.gated_publish(blocked=True)
        self.fleet()
        self.gated_publish()
        self.assertFalse(self.calls.exists())

    def test_oversized_batch_stops_before_first_skill_call(self):
        self.gate_fixture()
        (self.bin / "base").write_text("")
        result = self.fleet(unavailable=True, limit=1)
        self.assertFalse((self.bin / "quality-call").exists())
        self.assertIn("2 skills exceed the configured limit of 1", result.stderr)
        self.assertFalse(self.calls.exists())
        self.gated_publish(blocked=True)

    def test_require_trusted_live_bound_review_for_changed_skills(self):
        self.gate_fixture()
        (self.repo / "skills/alpha/ref.md").write_text("changed")
        self.commit_source()
        self.gated_publish(blocked=True)
        self.fleet()
        approved = json.loads(self.verdict.read_text())
        for patch in ({"user": {"login": "someone"}}, {"commit_id": "a" * 40}, {"state": "DISMISSED"},
                      {"body": approved["body"].replace("<!-- acr-", "> <!-- acr-")}):
            with self.subTest(patch=patch):
                self.verdict.write_text(json.dumps({**approved, **patch}))
                self.gated_publish(blocked=True)
        self.verdict.write_text(json.dumps(approved))
        (self.repo / "CHANGELOG.md").write_text("merge changed content\n")
        self.commit_source()
        (self.bin / "merge").write_text(self.head)
        self.assertIn("exact tree", self.gated_publish(blocked=True).stderr)

    def test_new_tag_publishes_and_same_commit_retry_preserves_it(self):
        first = self.publish()
        self.assertEqual(first.returncode, 0, first.stderr)
        self.assertTrue(json.loads(first.stdout)["ok"])
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), self.head)
        second = self.publish()
        self.assertEqual(second.returncode, 0, second.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), self.head)

    def test_bookkeeping_push_filters_only_publish_and_dispatch_remains_available(self):
        root = SOURCE.parents[2]
        workflow = (root / ".github/workflows/publish.yml").read_text()
        trigger = workflow.split("on:\n", 1)[1].split("\npermissions:", 1)[0]
        self.assertIn("  workflow_dispatch:\n", trigger)
        push = trigger.split("  push:\n", 1)[1].split("  workflow_dispatch:", 1)[0]
        self.assertIn("    branches: [main]\n", push)
        ignored = re.findall(r"^      - '([^']+)'$", push, re.MULTILINE)
        bookkeeping = (".tessl-plugin/plugin.json", "agent-plugin.yaml", "CHANGELOG.md")
        self.assertEqual(set(ignored), set(bookkeeping))
        self.assertNotIn("    paths:", push)
        # GitHub skips only when every changed path matches paths-ignore.
        for size in range(1, 4):
            for changed in itertools.combinations(bookkeeping, size):
                with self.subTest(changed=changed):
                    self.assertTrue(all(any(fnmatch.fnmatchcase(path, pattern) for pattern in ignored)
                                        for path in changed))
                    for source in ("skills/release/smart-publish.sh", "rules/ci-safety.md",
                                   "tests/release/tests/test_publish_acr.py", ".github/workflows/publish.yml",
                                   "nested/CHANGELOG.md", ".tessl-plugin/other.json"):
                        self.assertFalse(all(any(fnmatch.fnmatchcase(path, pattern) for pattern in ignored)
                                             for path in (*changed, source)))
        tests = (root / ".github/workflows/tests.yml").read_text()
        tests_trigger = tests.split("on:\n", 1)[1].split("\npermissions:", 1)[0]
        self.assertIn("  push:\n    branches: [main]\n", tests_trigger)
        self.assertNotIn("paths", tests_trigger)

    def test_publish_workflow_rejects_non_exact_main_before_credentialed_checkout(self):
        workflow = (SOURCE.parents[2] / ".github/workflows/publish.yml").read_text()
        tessl_job = workflow.split("  publish:\n", 1)[1].split("  acr:\n", 1)[0]
        guard, following = tessl_job.split("    steps:\n", 1)[1].split("\n      - ", 1)
        header, run = guard.split("        run: |\n", 1)
        self.assertEqual(header, "      - name: Require exact main ref\n        shell: bash\n")
        self.assertTrue(following.startswith("uses: actions/checkout@"))
        self.assertIn("ssh-key: ${{ secrets.STAMP_DEPLOY_KEY }}", following)
        self.assertIn("uses: ./.github/actions/smart-publish", following)
        for ref in ("refs/heads/main", "refs/heads/Main", "refs/heads/MAIN", "refs/heads/mAiN",
                    "refs/heads/feature", "refs/tags/main", "refs/heads/main-other", ""):
            with self.subTest(ref=ref):
                result = subprocess.run(["bash", "-c", textwrap.dedent(run)], cwd=self.root,
                                        env=dict(self.env, GITHUB_REF=ref), capture_output=True, text=True)
                if ref == "refs/heads/main":
                    self.assertEqual((result.returncode, result.stdout, result.stderr), (0, "", ""))
                else:
                    self.assertEqual((result.returncode, result.stdout), (1, ""))
                    self.assertIn("::error::Publication requires exact ref refs/heads/main", result.stderr)
                    self.assertIn("select main and dispatch again", result.stderr)

    def test_publish_workflow_tags_the_commit_back_version_even_after_main_advances(self):
        root = SOURCE.parents[2]
        workflow = (root / ".github/workflows/publish.yml").read_text()
        tessl_job, acr_job = workflow.split("  acr:\n", 1)
        self.assertIn("source-commit: ${{ steps.publish_autobump.outputs.source-commit }}", tessl_job)
        self.assertIn("ssh-key: ${{ secrets.STAMP_DEPLOY_KEY }}", tessl_job)
        self.assertIn("mode: auto-bump\n          stamp-changelog: 'true'", tessl_job)
        self.assertIn("uses: ./.github/actions/publish-landed-gate", tessl_job)
        self.assertIn("publish-outcome: ${{ steps.publish_autobump.outputs.source-commit != '' && steps.publish_autobump.outcome || 'failure' }}", tessl_job)
        self.assertIn("credit-signature: ${{ steps.publish_autobump.outputs.source-commit != '' && steps.publish_autobump.outputs.credit-signature || 'false' }}", tessl_job)
        self.assertIn("    needs: publish\n", acr_job)
        self.assertIn("ref: ${{ needs.publish.outputs.source-commit }}", acr_job)
        self.assertIn("source-commit: ${{ needs.publish.outputs.source-commit }}", acr_job)
        self.assertNotIn("${{ github.sha }}", acr_job)

        (self.repo / "agent-plugin.yaml").write_text("name: fixture/package\nversion: 0.4.0\n")
        (self.repo / ".tessl-plugin").mkdir()
        (self.repo / ".tessl-plugin/plugin.json").write_text(json.dumps({"name": "fixture/package", "version": "0.4.0"}))
        (self.repo / "CHANGELOG.md").write_text("# Changelog\n\n### A merged change\n")
        self.git("add", ".")
        self.git("commit", "-qm", "merged source")
        self.git("push", "-q", "origin", "main")
        merged = self.git("rev-parse", "HEAD").strip()
        tessl = self.bin / "tessl"
        tessl.write_text(textwrap.dedent('''\
            #!/usr/bin/env python3
            import json, sys
            if sys.argv[1] == 'api':
                if '/versions/' in sys.argv[2]:
                    print(json.dumps({'error': {'status': 404, 'title': 'Not Found', 'message': 'Not Found'}}))
                    sys.exit(1)
                print(json.dumps({'data': [{'attributes': {'version': '0.4.0'}}]}))
            else:
                print('Published')
            '''))
        tessl.chmod(0o755)
        action = root / ".github/actions/smart-publish/action.yml"
        action_text = action.read_text()
        self.assertIn("value: ${{ steps.publish.outputs.source-commit }}", action_text)
        run = textwrap.dedent(action_text.split("      run: |\n", 1)[1])
        run = run.replace("${{ inputs.skip-evals }}", "false")
        output = self.root / "outputs"
        environment = dict(self.env, MODE="auto-bump", PLUGIN_PATH=".", STAMP_CHANGELOG="true",
                           SYNC_ACR_MANIFEST="true",
                           GITHUB_ACTION_PATH=str(action.parent), GITHUB_REF_NAME="main",
                           GITHUB_REF_TYPE="branch", GITHUB_OUTPUT=str(output))
        result = subprocess.run(["bash", "-c", run], cwd=self.repo, env=environment, capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        outputs = dict(line.split("=", 1) for line in output.read_text().splitlines())
        source = outputs["source-commit"]
        self.assertNotEqual(source, merged)
        self.assertEqual(outputs["version"], "0.4.1")
        self.assertEqual(self.git("rev-parse", "origin/main").strip(), source)
        self.assertEqual(json.loads(self.git("show", source + ":.tessl-plugin/plugin.json"))["version"], "0.4.1")
        self.assertIn("version: 0.4.1\n", self.git("show", source + ":agent-plugin.yaml"))

        # A later merge must not change this run's ACR version or tag source.
        (self.repo / "agent-plugin.yaml").write_text("name: fixture/package\nversion: 9.9.9\n")
        self.git("add", ".")
        self.git("commit", "-qm", "later merge")
        self.git("push", "-q", "origin", "main")
        self.git("checkout", "-q", source)
        (self.bin / "acr").write_text(textwrap.dedent('''\
            #!/usr/bin/env python3
            import json, sys
            from pathlib import Path
            if sys.argv[1] == 'validate':
                lines = (Path(sys.argv[2]) / 'agent-plugin.yaml').read_text().splitlines()
                version = next(line.split(': ', 1)[1] for line in lines if line.startswith('version: '))
                print(json.dumps({'result': {'valid': True, 'version': version}}))
            else:
                print(json.dumps({'ok': True}))
            '''))
        result = self.publish(source)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.1").strip(), source)
        self.assertEqual(self.git("tag").strip(), "v0.4.1")
        retry = self.publish(source)
        self.assertEqual(retry.returncode, 0, retry.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.1").strip(), source)

    def test_invalid_validation_result_has_an_actionable_diagnostic_and_no_tag(self):
        for result in ({"valid": False}, {"valid": True}, {"valid": True, "version": ""}):
            with self.subTest(result=result):
                (self.bin / "acr").write_text("#!/usr/bin/env python3\nprint(" + repr(json.dumps({"result": result})) + ")\n")
                failure = self.publish()
                self.assertEqual((failure.returncode, failure.stdout), (2, ""))
                self.assertIn("repair the manifest", failure.stderr)
                self.assertEqual(self.git("tag"), "")

    def test_an_existing_version_at_another_commit_is_never_moved(self):
        self.git("tag", "v0.4.0")
        (self.repo / "change").write_text("new version needs another tag\n")
        self.git("add", ".")
        self.git("commit", "-qm", "advance")
        self.git("push", "-q", "origin", "main", "v0.4.0")
        result = self.publish()
        self.assertEqual((result.returncode, result.stdout), (2, ""))
        self.assertIn("immutable", result.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), self.head)
        self.assertFalse((self.root / "published").exists())

    def test_non_commit_tag_is_preserved_and_refused_with_recovery(self):
        blob = self.git("hash-object", "agent-plugin.yaml").strip()
        self.git("tag", "v0.4.0", blob)
        self.git("push", "-q", "origin", "v0.4.0")
        result = self.publish()
        self.assertEqual((result.returncode, result.stdout), (2, ""))
        self.assertIn("non-commit object", result.stderr)
        self.assertIn("reconcile the existing publication", result.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), blob)
        self.assertFalse((self.root / "published").exists())

    def test_tag_creation_and_push_failures_are_actionable_and_do_not_publish(self):
        real_git = shutil.which("git")
        self.assertIsNotNone(real_git)
        fake = self.bin / "git"
        fake.write_text("#!/usr/bin/env python3\nimport os,sys\n"
                        "args=sys.argv[1:]\n"
                        "operation=args[2] if len(args)>2 and args[0]=='-C' else args[0]\n"
                        "if operation==os.environ['PUBLISH_FAIL_OPERATION']:\n"
                        " sys.stderr.write('private transport fixture')\n"
                        " sys.exit(1)\n"
                        "os.execv(" + repr(real_git) + ", ['git',*args])\n")
        fake.chmod(0o755)
        for operation, recovery in (("fetch", "restore origin access"), ("remote", "restore origin access"),
                                    ("tag", "repair local Git write access"), ("push", "restore origin write access")):
            with self.subTest(operation=operation):
                self.env["PUBLISH_FAIL_OPERATION"] = operation
                result = self.publish()
                self.assertEqual((result.returncode, result.stdout), (2, ""))
                self.assertIn(recovery, result.stderr)
                self.assertNotIn("private transport fixture", result.stdout + result.stderr)
                self.assertFalse((self.root / "published").exists())

    def test_composite_action_forwards_package_binary_and_source_from_foreign_cwd(self):
        # Execute this action's checked-in single Bash step. This fixture reads
        # only its fixed env-expression/one-line-run layout, not arbitrary YAML.
        text = ACTION.read_text()
        self.assertIn("      shell: bash\n", text)
        bindings, run = text.split("      env:\n", 1)[1].split("      run: ", 1)
        inputs = {"path": str(self.repo), "bin-directory": str(self.bin), "source-commit": self.head, "skill-gate": "false"}
        environment = dict(self.env, GITHUB_ACTION_PATH=str(ACTION.parent))
        for line in bindings.splitlines():
            match = re.fullmatch(r"        ([A-Z_]+): \$\{\{ inputs\.([a-z-]+) \}\}", line)
            self.assertIsNotNone(match, "update the strict fixture for the action's declared layout")
            assert match is not None
            environment[match[1]] = inputs[match[2]]
        self.assertEqual(len(run.splitlines()), 1)
        # A stale HEAD requires the explicit source argument to be forwarded.
        (self.repo / "advance").write_text("new default\n")
        self.git("add", ".")
        self.git("commit", "-qm", "advance")
        self.git("push", "-q", "origin", "main")
        self.git("checkout", "-q", self.head)
        # The supplied bin directory must win over the caller's PATH.
        poison = self.root / "wrong acr"
        poison.mkdir()
        (poison / "acr").write_text("#!/bin/sh\nexit 91\n")
        (poison / "acr").chmod(0o755)
        environment["PATH"] = str(poison) + os.pathsep + os.environ["PATH"]
        result = subprocess.run(["bash", "-euo", "pipefail", "-c", run], cwd=self.root, env=environment,
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue(json.loads(result.stdout)["ok"])
        self.assertTrue((self.root / "published").exists())
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), self.head)
        environment["SKILL_GATE"] = "true"
        result = subprocess.run(["bash", "-c", run], cwd=self.root, env=environment, capture_output=True, text=True)
        self.assertEqual(result.returncode, 2)
        self.assertIn("validated package repository", result.stderr)

    def test_dirty_or_stale_default_never_creates_a_release_tag(self):
        (self.repo / "untracked").write_text("keep\n")
        self.assertEqual(self.publish().returncode, 2)
        self.assertEqual(self.git("tag"), "")
        (self.repo / "untracked").unlink()
        (self.repo / "advance").write_text("new default\n")
        self.git("add", ".")
        self.git("commit", "-qm", "advance")
        self.git("push", "-q", "origin", "main")
        self.git("checkout", "-q", self.head)
        result = self.publish()
        self.assertEqual((result.returncode, result.stdout), (2, ""))
        self.assertIn("fetched remote default", result.stderr)
        self.assertEqual(self.git("tag"), "")
        pinned = self.publish(self.head)
        self.assertEqual(pinned.returncode, 0, pinned.stderr)
        self.assertEqual(self.git("rev-parse", "v0.4.0").strip(), self.head)


if __name__ == "__main__":
    unittest.main()
