#!/usr/bin/env python3
"""Post a subscription-backed, context-isolated Claude code review on one PR.

Usage: review.py OWNER REPO PR BASE
Requires GH_TOKEN and CLAUDE_CODE_OAUTH_TOKEN at runtime. The model receives
only its subscription token, a replacement system prompt and a throwaway source
checkout. No policy installation, GitHub token, settings, history or execution
tools enter its session. Findings are blocking or advisory; the verdict is bound
to the exact analyzed commit. A failed/invalid/stale review fails visibly without posting.
When this App's latest submitted verdict is live and bound to the analyzed
head, nothing is posted (issue #841). A dismissed review does not count.
"""

import base64
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import acr_attempt

sys.path.insert(0, str(HERE.parent))
from reviewer_failure import reviewer_failure_hint

sys.path.insert(0, str(HERE.parents[1] / "skills/release"))
import acr_skill_gate

# Compatibility for existing diagnostic callers; both providers share the owner.
claude_failure_hint = reviewer_failure_hint
# The CLI's alias for the newest Sonnet (dependency-management.md Reviewer Model
# Carve-Out). The posted review names the version that ran.
MODEL = "sonnet"


class ReviewError(Exception):
    """An actionable failure safe to print without credentials or model output."""




def run(args: list[str], *, cwd: Path | None = None,
        env: dict[str, str] | None = None, data: str | None = None) -> str:
    result = subprocess.run(args, cwd=cwd, env=env, input=data, text=True,
                            capture_output=True, check=False)
    if result.returncode:
        # Child output can contain credentials or prompt-injected source text.
        if args[0] == "claude":
            raise ReviewError(f"claude failed (exit {result.returncode}); "
                              + claude_failure_hint(result.stdout, result.stderr))
        raise ReviewError(f"{args[0]} failed (exit {result.returncode}); "
                          "check CI authentication, permissions and CLI availability")
    return result.stdout


def api(endpoint: str, payload: dict | None = None) -> dict:
    args = ["gh", "api", endpoint]
    if payload is not None:
        args += ["--method", "POST", "--input", "-"]
    value = json.loads(run(args, data=json.dumps(payload) if payload else None))
    if not isinstance(value, dict):
        raise ReviewError("GitHub API returned a non-object response; retry the review")
    return value


def validate_review(value: object) -> dict:
    if not isinstance(value, dict) or set(value) != {"summary", "findings"}:
        raise ReviewError("Claude returned an invalid review object; retry the review")
    if not isinstance(value["summary"], str) or not value["summary"].strip():
        raise ReviewError("Claude returned an empty summary; retry the review")
    if not isinstance(value["findings"], list):
        raise ReviewError("Claude returned invalid findings; retry the review")
    for finding in value["findings"]:
        if not isinstance(finding, dict) or set(finding) != {"path", "line", "severity", "message"}:
            raise ReviewError("Claude returned a malformed finding; retry the review")
        path, line = finding["path"], finding["line"]
        if (not isinstance(path, str) or not path or "\\" in path
                or PurePosixPath(path).is_absolute() or ".." in PurePosixPath(path).parts
                or type(line) is not int or line < 1
                or finding["severity"] not in ("blocking", "advisory")
                or not isinstance(finding["message"], str) or not finding["message"].strip()):
            raise ReviewError("Claude returned an invalid finding location or text; retry the review")
    return value


def quote_markdown(text: str, indent: str = "") -> str:
    lines = text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    return "\n".join(f"{indent}> {line}" if line else f"{indent}>" for line in lines)


def claude_environment(config: Path) -> dict[str, str]:
    # Allowlist instead of removing a growing list of provider/CI credentials.
    allowed = ("PATH", "HOME", "TMPDIR", "LANG", "LC_ALL", "SSL_CERT_FILE", "SSL_CERT_DIR")
    env = {key: os.environ[key] for key in allowed if key in os.environ}
    env.update(CLAUDE_CONFIG_DIR=str(config),
               CLAUDE_CODE_OAUTH_TOKEN=os.environ["CLAUDE_CODE_OAUTH_TOKEN"],
               CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC="1")
    return env


def claude_command() -> list[str]:
    """One command owner, exercised by the real-CLI isolation probe too."""
    return [
        "claude", "--print", "--safe-mode", "--restricted", "--setting-sources", "",
        "--strict-mcp-config", "--mcp-config", '{"mcpServers":{}}',
        "--disable-slash-commands", "--no-session-persistence",
        "--permission-mode", "dontAsk", "--tools", "Read,Glob,Grep",
        "--system-prompt", (HERE / "system-prompt.md").read_text(),
        "--model", MODEL, "--effort", "high", "--output-format", "json",
        "--json-schema", (HERE / "schema.json").read_text(),
    ]


def already_reviewed(owner, repo, pr, endpoint, lane_command, lane, head):
    pages = json.loads(run(["gh", "api", "--paginate", "--slurp", endpoint + "/reviews?per_page=100"]))
    if (not isinstance(pages, list) or not all(isinstance(page, list) for page in pages)
            or not all(isinstance(item, dict) for page in pages for item in page)):
        raise ReviewError("GitHub returned an unreadable review list; nothing was posted; retry the review")
    reviews = [item for page in pages for item in page]
    verdict = subprocess.run([*lane_command, "state", head], input=json.dumps(reviews),
                             text=True, capture_output=True, check=False)
    if verdict.returncode == 2:
        raise ReviewError("Quality review selector unavailable; restore the matching review helper and ensure Python 3 and jq are on PATH")
    if verdict.returncode != 0:
        raise ReviewError(f"Quality review ordering unresolved for {owner}/{repo}#{pr}; inspect native IDs, "
                          f"actor logins and submission times with 'gh api --paginate {endpoint}/reviews' and retry")
    try:
        state = json.loads(verdict.stdout)
    except json.JSONDecodeError as error:
        raise ReviewError("Expected a JSON quality state from review-lanes.sh; restore the matching helper and retry") from error
    if not isinstance(state, str) or state not in ("none", "APPROVED", "COMMENTED", "CHANGES_REQUESTED"):
        raise ReviewError("Expected a JSON quality state from review-lanes.sh; restore the matching helper and retry")
    if state != "none":
        print(f"{lane['quality_login']} already reviewed {owner}/{repo}#{pr} at {head}; "
              "the latest verdict is bound to this head, so nothing was posted", file=sys.stderr)
        return {"state": "already_reviewed", "reviewer": "claude", "head_sha": head}
    return None


def review_pr(owner: str, repo: str, pr: str, base: str) -> dict:
    lane_command = ["bash", str(HERE.parents[1] / "skills/release/review-lanes.sh")]
    lane = json.loads(run(lane_command))
    if os.environ.get("REVIEWER_LOGIN") != lane["quality_login"]:
        raise ReviewError("Claude requires its dedicated reviewer App identity; correct CLAUDE_REVIEW_APP_ID and CLAUDE_REVIEW_APP_PRIVATE_KEY")
    endpoint = f"repos/{owner}/{repo}/pulls/{pr}"
    current = api(endpoint)
    if current["state"] != "open" or current["head"]["repo"]["full_name"] != f"{owner}/{repo}":
        raise ReviewError("review requires an open same-repository PR; adopt fork PRs first")
    if current["base"]["ref"] != base:
        raise ReviewError("PR base changed; dispatch again with its current base")
    head = current["head"]["sha"]
    if not re.fullmatch(r"[0-9a-f]{40}", head):
        raise ReviewError("GitHub returned an invalid PR head SHA")

    limit = os.environ.get("ACR_SKILL_LIMIT")
    if limit:
        prior = already_reviewed(owner, repo, pr, endpoint, lane_command, lane, head)
        if prior:
            return prior
        dispatched = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())["inputs"].get("head")
        if not dispatched:
            print("Headless dispatch. The fleet poll will dispatch ACR scoring for the current head.", file=sys.stderr)
            return {"state": "deferred", "head_sha": head}
        if dispatched != head:
            raise ReviewError("Dispatch the current PR head for ACR scoring. The fleet poll supplies it automatically.")
        try:
            previous = acr_attempt.prior_attempt(repo, pr, head, current["created_at"])
        except (ValueError, KeyError, TypeError, OSError, subprocess.CalledProcessError) as exc:
            if int(os.environ["GITHUB_RUN_ATTEMPT"]) == 1:
                raise ReviewError("Cannot verify fleet workflow history. Inspect Actions access and manually rerun this job.") from exc
            print("Continuing with incomplete fleet history on an explicit rerun.", file=sys.stderr)
        else:
            if previous:
                raise ReviewError(f"ACR scoring was already dispatched for this head. "
                                  f"Manually rerun fleet run {previous} to recover.")
    receipt = ""
    release_candidate = False
    changed = []
    skill_failure = None
    with tempfile.TemporaryDirectory(prefix="claude-quality-") as temp:
        root = Path(temp)
        source, config = root / "source", root / "config"
        config.mkdir(mode=0o700)
        # Transient git configuration: never persist credentials in the clone.
        git_env = os.environ.copy()
        header = base64.b64encode(f"x-access-token:{os.environ['GH_TOKEN']}".encode()).decode()
        git_env.update(GIT_CONFIG_COUNT="1", GIT_CONFIG_KEY_0="http.https://github.com/.extraheader",
                       GIT_CONFIG_VALUE_0=f"Authorization: Basic {header}")
        run(["git", "clone", "--quiet", "--no-checkout", "--no-tags",
             f"https://github.com/{owner}/{repo}.git", str(source)], env=git_env)
        run(["git", "fetch", "--quiet", "origin", f"refs/pull/{pr}/head"], cwd=source, env=git_env)
        fetched = run(["git", "rev-parse", "FETCH_HEAD"], cwd=source).strip()
        if fetched != head:
            raise ReviewError("PR head changed during fetch; retry against the new head")
        run(["git", "checkout", "--quiet", "--detach", head], cwd=source)
        if limit:
            try:
                skills = acr_skill_gate.lint_skills(source)
                release_candidate = acr_skill_gate.release_version_changed(source, current["base"]["sha"], head)
                if release_candidate:
                    changed = acr_skill_gate.changed_skills(source, f"{owner}/{repo}", head, skills)
                else:
                    print("No version bump in this PR. A gated tag requires a reviewed bump.", file=sys.stderr)
            except acr_skill_gate.SkillFailure as exc:
                skill_failure = str(exc)
            if len(changed) > int(limit):
                raise acr_skill_gate.GateError(f"{len(changed)} skills exceed the configured limit of {limit}. "
                                               "Check the publication baseline and allocated review budget.")
        diff = run(["git", "diff", "--no-ext-diff", "--no-textconv", "--no-color",
                    f"origin/{base}...{head}"], cwd=source)
        prompt = f"Review {owner}/{repo} PR #{pr}, exact head {head}, base {base}.\nDiff:\n{diff}"
        result = run(claude_command(), cwd=source, env=claude_environment(config), data=prompt)
        for secret in (os.environ["CLAUDE_CODE_OAUTH_TOKEN"], os.environ["GH_TOKEN"], header):
            if secret in result:
                raise ReviewError("Claude output contained credential material; refusing to post")
        envelope = json.loads(result)
        if (not isinstance(envelope, dict) or envelope.get("is_error") is not False
                or envelope.get("subtype") != "success"):
            raise ReviewError("Claude did not complete a successful review; retry after checking subscription access")
        review = validate_review(envelope.get("structured_output"))
        usage = envelope.get("modelUsage")
        if not isinstance(usage, dict) or not any(MODEL in name for name in usage):
            raise ReviewError(f"Claude did not report a {MODEL} model for this review; check the pinned CLI's modelUsage output and retry")

        if release_candidate and not any(f["severity"] == "blocking" for f in review["findings"]):
            try:
                acr_skill_gate.review(source, changed, claude_environment(config))
            except acr_skill_gate.SkillFailure as exc:
                skill_failure = str(exc)
            else:
                receipt = acr_skill_gate.receipt(source, head) + "\n"
        if skill_failure:
            review["findings"].append({"severity": "blocking", "path": "agent-plugin.yaml",
                                       "line": 1, "message": f"ACR skill gate failed. {skill_failure}"})

    latest = api(endpoint)
    if latest["state"] != "open" or latest["head"]["sha"] != head or latest["base"]["ref"] != base:
        raise ReviewError("PR changed during review; refusing to post a stale verdict; retry")
    marker = lane["quality_marker"]
    body = f"{marker}\n{receipt}## Claude code review\n\nReviewed commit: {head}. Code quality and bugs only.\n"
    body += f"\n{quote_markdown(review['summary'])}\n\nReviewer model: {', '.join(sorted(usage))}\n"
    blocking = [finding for finding in review["findings"] if finding["severity"] == "blocking"]
    advisory = [finding for finding in review["findings"] if finding["severity"] == "advisory"]
    for severity, findings in (("Blocking", blocking), ("Advisory", advisory)):
        if findings:
            body += f"\n## {severity} findings\n"
            for finding in findings:
                path = finding["path"].replace("\r\n", "\n").replace("\r", "\n").replace("\n", r"\n")
                ticks = "`" * (1 + max((len(run) for run in re.findall(r"`+", path)), default=0))
                body += f"\n- {ticks} {path}:{finding['line']} {ticks}\n\n{quote_markdown(finding['message'], '  ')}\n"
    prior = already_reviewed(owner, repo, pr, endpoint, lane_command, lane, head)
    if prior:
        return prior
    # An App's COMMENT does not supersede its earlier REQUEST_CHANGES. Approve
    # every nonblocking result, with advisory notes in the body. The dedicated
    # App is distinct from PR authors and the policy reviewer.
    event = "REQUEST_CHANGES" if blocking else "APPROVE"
    posted = api(endpoint + "/reviews", {"commit_id": head, "event": event, "body": body})
    states = {"CHANGES_REQUESTED"} if blocking else {"APPROVED"}
    if posted.get("state") not in states or posted.get("commit_id") != head or posted.get("user", {}).get("login") != lane["quality_login"]:
        raise ReviewError("GitHub did not confirm the posted review at the analyzed head; inspect PR reviews")
    return {"state": "posted", "reviewer": "claude", "head_sha": head,
            "findings": len(review["findings"]), "blocking": len(blocking),
            "advisory": len(advisory), "url": posted.get("html_url")}


def main() -> int:
    if len(sys.argv) != 5 or not all(re.fullmatch(r"[A-Za-z0-9._-]+", s) for s in sys.argv[1:3]) or not sys.argv[3].isdigit():
        print("usage: review.py OWNER REPO PR BASE", file=sys.stderr)
        return 2
    if not os.environ.get("GH_TOKEN") or not os.environ.get("CLAUDE_CODE_OAUTH_TOKEN") or not os.environ.get("REVIEWER_LOGIN"):
        print("error: set GH_TOKEN, REVIEWER_LOGIN from the Claude App token step and the subscription CLAUDE_CODE_OAUTH_TOKEN secret (claude setup-token)", file=sys.stderr)
        return 2
    try:
        print(json.dumps(review_pr(*sys.argv[1:])))
    except acr_skill_gate.GateError as exc:
        print(f"error: ACR skill evidence unavailable. {exc} After repair, manually rerun this fleet job.", file=sys.stderr)
        return 1
    except (ReviewError, OSError, ValueError, KeyError, TypeError) as exc:
        # Parsing errors never echo the raw response or credentials.
        message = str(exc) if isinstance(exc, ReviewError) else type(exc).__name__ + ": review failed; check CLI/API response format and runner setup"
        print("error: " + message, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
