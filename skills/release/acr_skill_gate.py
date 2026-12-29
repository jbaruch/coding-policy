#!/usr/bin/env python3
"""Bind the fleet App's ACR verdict to the Git tree.

Fleet plans and reviews changed skills on the detached PR head. Only its acr review subprocess
gets the isolated Claude environment. The publisher runs this file with ROOT
and SHA, without Claude. Exit 0 authorizes tagging, 2 refuses. No stdout.
The receipt line belongs immediately after the quality marker, before model text.
"""

import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import sys

class GateError(Exception):
    """Safe, actionable diagnostic for the job log and PR."""


class SkillFailure(GateError):
    """ACR confirmed a package failure that requires a source change."""


def run(root, *args, env=None, data=None):
    # Never forward raw command output or the review job's credential set.
    if env is None:
        env = {k: os.environ[k] for k in ("PATH", "HOME", "TMPDIR") if k in os.environ}
        if args[0] == "gh" and "GH_TOKEN" in os.environ:
            env["GH_TOKEN"] = os.environ["GH_TOKEN"]
    result = subprocess.run(args, cwd=root, env=env, input=data, capture_output=True)
    if result.returncode:
        if args[:2] == ("acr", "lint"):
            report = json.loads(result.stderr, object_pairs_hook=unique_fields)
            if report["ok"] is False and report["command"] == "lint" and report["error"]["code"] == "skill_lint_failed":
                # Project lint also wraps interruptions in skill_lint_failed.
                for row in report["result"]["skills"]:
                    if "error" in row and row["error"]["code"] == "skill_lint_failed":
                        raise SkillFailure("Fix the reported skill errors with acr lint.")
        raise GateError(f"{args[0]} {args[1]} failed ({result.returncode}). Check the CLI, access and package.")
    return result.stdout


def github(root, repo, endpoint, *options):
    return json.loads(run(root, "gh", "api", *options, f"repos/{repo}/{endpoint}"))


def published(root, repo):
    """Only a finalized ACR release with a matching receipt and tag is a base."""
    pages = github(root, repo, "releases?per_page=100", "--paginate", "--slurp")
    releases = [r for page in pages for r in page
                if r["draft"] is False and r["prerelease"] is False and r["published_at"]
                and any(a["name"] == "acr-package.json" for a in r["assets"])]
    if not releases:
        return None
    release = max(releases, key=lambda r: r["published_at"])
    tag = release["tag_name"]
    assets = {a["name"]: a["id"] for a in release["assets"] if a["state"] == "uploaded"}
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag) or "acr-package.json" not in assets:
        return None
    receipt = github(root, repo, f"releases/assets/{assets['acr-package.json']}",
                     "-H", "Accept: application/octet-stream")
    commit = receipt["commit"]
    if (receipt["metadataVersion"] != 1 or receipt["name"] != repo or receipt["tag"] != tag
            or receipt["version"] != tag[1:] or receipt["archive"]["name"] not in assets
            or "checksums.txt" not in assets or not re.fullmatch("[0-9a-f]{40}", commit)
            or github(root, repo, f"git/ref/tags/{tag}")["object"]["sha"] != commit):
        return None
    return commit, {f["path"] for f in receipt["files"]}


def lint_skills(root):
    lint = json.loads(run(root, "acr", "lint", "--json"))
    if lint["ok"] is not True or not isinstance(lint["result"]["skills"], list):
        raise GateError("Repair the package and run acr lint before publishing.")
    skills = set()
    for row in lint["result"]["skills"]:
        path = PurePosixPath(row["path"])
        if (path.is_absolute() or ".." in path.parts or len(path.parts) < 2
                or path.name != "SKILL.md" or "error" in row):
            raise GateError("Check the skill paths and errors in acr lint --json.")
        skills.add(str(path))
    return sorted(skills)


def release_version_changed(root, base, head):
    fork = run(root, "git", "merge-base", base, head).decode().strip()
    if not run(root, "git", "ls-tree", fork, "--", "agent-plugin.yaml"):
        return True  # The PR introduces the package.
    decoder = os.environ["ACR_METADATA_DECODER"]

    def version(commit):
        manifest = run(root, "git", "show", f"{commit}:agent-plugin.yaml")
        return json.loads(run(root, decoder, "central-stamp", data=manifest))["version"]

    return version(fork) != version(head)


def changed_skills(root, repo, head, skills):
    try:
        baseline = published(root, repo) if skills else None
        if baseline:
            commit, files = baseline
            paths = run(root, "git", "diff", "--no-renames", "--name-only", "-z", commit, head).split(b"\0")
            return [s for s in skills if s not in files or
                    any(p.startswith(os.fsencode(s.removesuffix("SKILL.md"))) for p in paths)]
        elif skills:
            print("No verified ACR publication. Checking every skill.", file=sys.stderr)
    except (GateError, ValueError, KeyError, TypeError, OSError):
        print("Cannot verify the published ACR baseline. Checking every skill.", file=sys.stderr)
    return skills


def receipt(root, head):
    tree = run(root, "git", "rev-parse", head + "^{tree}").decode().strip()
    return f"<!-- acr-skill-gate:v2 tree={tree} -->"


def unique_fields(pairs):
    fields = dict(pairs)
    if len(fields) != len(pairs):
        raise GateError("Duplicate JSON field. Check the ACR review output.")
    return fields


def review(root, changed, claude_env):
    for skill in changed:
        output = run(root, "acr", "review", "./" + skill, "--runner", "claude", "--json", env=claude_env)
        if any(value and value.encode() in output for value in
               (claude_env["CLAUDE_CODE_OAUTH_TOKEN"], os.environ["GH_TOKEN"])):
            raise GateError("Credential material in ACR output. Inspect runner isolation.")
        data = json.loads(output, object_pairs_hook=unique_fields)
        result = data["result"]
        meta = {key: result[key] for key in ("rubric_version", "model")}
        if data["ok"] is not True or not all(re.fullmatch(r"[A-Za-z0-9._-]+", v) for v in meta.values()):
            raise GateError("Check ACR review success, rubric and model identity.")
        scores = {key: result["dimensions"][key]["score"]
                  for key in ("description", "structure", "concision", "clarity")}
        logged = {k: v if type(v) is int or v is None else "invalid" for k, v in scores.items()}
        print(json.dumps({"skill": skill, **meta, **logged}), file=sys.stderr)
        if not all(type(v) is int and 0 <= v <= 4 for v in scores.values()):
            raise GateError("ACR returned incomplete or invalid scores. Check the runner and rubric.")
        if min(scores.values()) < 3:
            raise SkillFailure(f"Fix {skill} and review the four ACR scores in the fleet log. Each must be 3 or 4.")


def verify(root, repo, head):
    lint_skills(root)
    pages = github(root, repo, f"commits/{head}/pulls?per_page=100", "--paginate", "--slurp")
    merged = [pr for page in pages for pr in page if pr["merged_at"] and pr["merge_commit_sha"] == head
              and pr["head"]["repo"]["full_name"] == repo]
    if len(merged) != 1:
        raise GateError("Put the version bump in the reviewed PR and publish its exact merge. "
                        "Post-merge auto-bump commits cannot use the ACR skill gate.")
    pr = merged[0]
    selector = str(Path(__file__).with_name("review-lanes.sh"))
    raw = run(root, "gh", "api", "--paginate", f"repos/{repo}/pulls/{pr['number']}/reviews?per_page=100")
    reviewed = pr["head"]["sha"]
    latest = json.loads(run(root, "bash", selector, "review", reviewed, data=raw)) or {}
    lines = (latest.get("body") or "").splitlines()
    if latest.get("state") not in ("APPROVED", "COMMENTED") or lines[1:2] != [receipt(root, head)]:
        raise GateError("Require a passing fleet ACR review for this exact tree. Include the version bump "
                        "in a follow-up release PR and keep its tree current through merge.")


if __name__ == "__main__":
    try:
        verify(Path(sys.argv[1]), os.environ["GITHUB_REPOSITORY"], sys.argv[2])
    except GateError as exc:
        print(f"publish-acr: {exc}", file=sys.stderr)
        sys.exit(2)
    except (OSError, ValueError, KeyError, TypeError, IndexError, AttributeError):
        print("publish-acr: check ACR lint output, GitHub release and PR review access.", file=sys.stderr)
        sys.exit(2)
