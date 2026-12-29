"""Read fleet-review.yml run titles before dispatching or starting paid work.

The poll pipes its worklist through this file. The quality job checks the same
history inside the per-PR concurrency group. A run title reserves its consumer
PR head even when the job failed or was cancelled before posting a verdict.
"""

import json
import os
import subprocess
import sys


def title(repo, pr, head):
    return f"Fleet quality {repo}#{pr} at {head}"


def earlier_runs(since, token):
    """Walk contiguous workflow run numbers back through the PR's lifetime."""
    number = int(os.environ["GITHUB_RUN_NUMBER"])
    route = f"repos/{os.environ['GITHUB_REPOSITORY']}/actions/workflows/fleet-review.yml/runs"
    page = 1
    while number:
        response = subprocess.run(
            ["gh", "api", f"{route}?per_page=100&page={page}"], capture_output=True,
            env={**os.environ, "GH_TOKEN": token}, check=True,
        )
        runs = json.loads(response.stdout)["workflow_runs"]
        for run in runs:
            if run["run_number"] > number:
                continue  # Newer dispatch, or a row repeated at a moving page boundary.
            if run["run_number"] != number:
                raise ValueError("gap in fleet history")
            if run["created_at"] < since:
                return
            yield run
            number -= 1
        if number and len(runs) < 100:
            raise ValueError("incomplete fleet history")
        page += 1


def prior_attempt(repo, pr, head, since):
    name = title(repo, pr, head)
    runs = earlier_runs(since, os.environ["ACTIONS_READ_TOKEN"])
    current = next(runs, None)
    if not current or current["display_title"] != name:
        raise ValueError("current run is missing or belongs to another head")
    first = None
    for run in runs:
        if run["display_title"] == name:
            first = run["id"]
    return first


def pending(items, limits):
    wanted = {title(i["repo"], i["number"], i["head_sha"]): i for i in items if i["repo"] in limits}
    held = set()
    if wanted:
        since = min(i["created_at"] for i in wanted.values())
        oldest = None
        try:
            for run in earlier_runs(since, os.environ["DISPATCH_TOKEN"]):
                oldest = run["created_at"]
                name = run["display_title"]
                if name in wanted:
                    held.add(name)
                    if len(held) == len(wanted):
                        break
        except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError):
            held.update(name for name, item in wanted.items() if oldest is None or item["created_at"] <= oldest)
            print("Fleet history is incomplete. Held PRs need a manual rerun of their head-specific quality job.",
                  file=sys.stderr)
    return [i for i in items if title(i["repo"], i["number"], i["head_sha"]) not in held]


if __name__ == "__main__":
    try:
        print(json.dumps(pending(json.load(sys.stdin), json.loads(os.environ["ACR_SKILL_GATE_REPOS"]))))
    except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError):
        sys.exit("Cannot read fleet dispatch history. Inspect Actions read access and rerun the quality poll.")
