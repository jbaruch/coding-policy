#!/usr/bin/env python3
"""Decide whether a commit's work has landed on origin's default branch.

One proof for every caller that retires work once it landed: the worktree and
branch passes of `lib/prune-worktrees.sh`, and an orchestrator deciding that a
task is done. Which commit landed is one answer per input, so it lives here
(`rules/script-delegation.md`).

Steps, in order; the first that proves it decides:
  ancestor      <head> is an ancestor of origin's default tip.
  tree-equal    <head> changes something relative to its fork point, and
                `git merge-tree --write-tree <default-tip> <head>` merges
                cleanly to the default tip's own tree: merging <head> would
                change nothing (a squash or rebase merge). A head with its fork
                point's tree, such as only empty commits, fails this step.
  cherry        every non-empty commit <head> has beyond the default tip has a
                commit on the default branch since their fork point with the
                same exact patch: `git patch-id --verbatim` over full-index
                binary diffs, so whitespace, indentation and binary content
                all count (`git cherry` ignores whitespace, so it is not used).
                A merge commit among them fails this step: its resolution has
                no patch to compare.
  merged-pr     a pull request merged into the default branch, found by
                <branch> (`gh pr list --head`) or by <head>
                (`commits/<head>/pulls`), whose head commit is <head> or holds
                it, so no local commit was made after it. The PR's head must be
                present locally to compare; the detail names the fetch when it
                is not.

`merge-tree --write-tree` adds tree objects to the object database; no ref,
index, worktree or config changes. Nothing here fetches, pushes or deletes.

Contract:
  argv  : <repo> [--head <commit>] [--branch <name>]
          [--default-branch <name> --default-tip <commit>]
          [--steps <comma-separated step names>]
          <repo> is any checkout or worktree of the repository. At least one
          of --head and --branch is required; without --head the commit is
          refs/heads/<branch>. Without --default-branch/--default-tip (given
          together), origin's default branch and tip are read with
          `git ls-remote --symref origin HEAD`. --steps limits the steps tried
          (order is always the order above); the default is all four.
  stdout: one JSON object —
          {"landed": bool, "step": "<step>"|null, "detail": "<text>",
           "head": "<sha>", "branch": "<name>"|null,
           "default_branch": "<name>", "default_tip": "<sha>",
           "complete": bool,
           "checks": [{"step", "result": "proved"|"no"|"skipped"|"error",
                       "detail"}]}
          landed is true only when a step proved it; step and detail name that
          step and its evidence. When nothing proved it, step is null and
          detail summarizes why. complete is false when a step that could have
          proved it errored (for example `gh` failed), so `landed: false` is
          then not a final answer. checks lists every step tried, in order,
          up to the one that proved it.
  stderr: diagnostics only, never a remote URL: it can carry credentials.
  exit  : 0 judged (landed or not),
          1 precondition unmet (git failed, origin unreadable, head or branch
            not found, origin's default tip absent locally: fetch origin),
          2 usage.
"""

import argparse
import json
import os
import subprocess
import sys

STEPS = ("ancestor", "tree-equal", "cherry", "merged-pr")

#: The most merged pull requests read for one branch name.
PR_LIMIT = 30

HERE = os.path.dirname(os.path.abspath(__file__))


class Precondition(Exception):
    """A failure that leaves nothing to judge (exit 1)."""


class StepError(Exception):
    """A step that could not run; the judgment is then incomplete."""


def git(repo, *args, check=True):
    run = subprocess.run(
        ["git", "-c", "core.hooksPath=/dev/null", "--no-optional-locks", "-C", repo, *args],
        capture_output=True,
    )
    out = run.stdout.decode("utf-8", "surrogateescape")
    if check and run.returncode != 0:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise StepError(f"git {args[0]} failed (exit {run.returncode}): {err[-1] if err else ''}")
    return run.returncode, out


def commit_of(repo, rev):
    rc, out = git(repo, "rev-parse", "--verify", "--quiet", "--end-of-options", f"{rev}^{{commit}}", check=False)
    return out.strip() if rc == 0 and out.strip() else None


def ancestor(repo, commit, of):
    rc, _ = git(repo, "merge-base", "--is-ancestor", commit, of, check=False)
    if rc not in (0, 1):
        raise StepError(f"git merge-base --is-ancestor failed (exit {rc})")
    return rc == 0


def origin_default(repo):
    rc, out = git(repo, "ls-remote", "--symref", "origin", "HEAD", check=False)
    if rc != 0:
        raise Precondition(f"`git -C {repo} ls-remote --symref origin HEAD` failed (exit {rc}); rerun it to see why")
    name = tip = None
    for line in out.splitlines():
        if line.startswith("ref: refs/heads/") and line.endswith("\tHEAD"):
            name = line[len("ref: refs/heads/"):-len("\tHEAD")]
        elif line.endswith("\tHEAD"):
            tip = line.split("\t", 1)[0]
    if not name or not tip:
        raise Precondition("origin reports no default branch")
    return name, tip


def step_ancestor(ctx):
    if ancestor(ctx["repo"], ctx["head"], ctx["tip"]):
        return True, f"{ctx['head']} is an ancestor of origin/{ctx['default']} ({ctx['tip']})"
    return False, f"not an ancestor of origin/{ctx['default']}"


def changes_nothing(ctx):
    """True when <head> has the tree of its fork point: there is no work to land."""
    rc, base = git(ctx["repo"], "merge-base", ctx["tip"], ctx["head"], check=False)
    if rc == 1:
        return False
    if rc != 0:
        raise StepError(f"git merge-base failed (exit {rc})")
    _, trees = git(ctx["repo"], "rev-parse", f"{base.strip()}^{{tree}}", f"{ctx['head']}^{{tree}}")
    first, second = trees.split()
    return first == second


def step_tree_equal(ctx):
    if changes_nothing(ctx):
        return False, "it changes nothing relative to its fork point, so no work of its own landed"
    rc, out = git(ctx["repo"], "merge-tree", "--write-tree", "--no-messages", ctx["tip"], ctx["head"], check=False)
    if rc == 1:
        return False, "merging it into the default branch conflicts"
    if rc != 0:
        raise StepError(f"git merge-tree failed (exit {rc})")
    merged = out.splitlines()[0].strip() if out else ""
    _, default_tree = git(ctx["repo"], "rev-parse", f"{ctx['tip']}^{{tree}}")
    if merged and merged == default_tree.strip():
        return True, f"merging it into origin/{ctx['default']} changes nothing (tree {merged})"
    return False, "merging it into the default branch would change its tree"


def patch_ids(repo, include, exclude):
    """Map each exact patch id to its commit, for non-merge commits in include ^exclude."""
    log = subprocess.run(
        ["git", "-c", "core.hooksPath=/dev/null", "--no-optional-locks", "-C", repo, "log", "-p", "--no-merges",
         "--binary", "--full-index", "--no-renames", "--no-color", "--no-ext-diff", "--no-textconv",
         "--format=commit %H", include, f"^{exclude}"],
        capture_output=True,
    )
    if log.returncode != 0:
        raise StepError(f"git log -p failed (exit {log.returncode})")
    ids = subprocess.run(["git", "-C", repo, "patch-id", "--verbatim"], input=log.stdout, capture_output=True)
    if ids.returncode != 0:
        raise StepError(f"git patch-id --verbatim failed (exit {ids.returncode})")
    pairs = [line.split() for line in ids.stdout.decode("ascii", "replace").splitlines() if line.strip()]
    return {pid: sha for pid, sha in pairs}


def step_cherry(ctx):
    repo, tip, head = ctx["repo"], ctx["tip"], ctx["head"]
    _, merges = git(repo, "rev-list", "--merges", head, f"^{tip}")
    if merges.strip():
        return False, "it holds merge commits, whose resolutions have no patch to compare"
    ours = patch_ids(repo, head, tip)
    if not ours:
        return False, "no commit with changes outside the default branch"
    theirs = patch_ids(repo, tip, head)
    missing = [sha for pid, sha in ours.items() if pid not in theirs]
    if not missing:
        return True, f"all {len(ours)} commit(s) have exact patch-equivalents on origin/{ctx['default']}"
    return False, f"{len(missing)} of {len(ours)} commit(s) have no exact patch-equivalent on the default branch"


def gh_json(*args):
    try:
        run = subprocess.run(["gh", *args], capture_output=True)
    except OSError as exc:
        raise StepError(f"gh could not run: {exc}") from exc
    if run.returncode != 0:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise StepError(f"gh {args[0]} failed (exit {run.returncode}): {err[-1] if err else ''}")
    try:
        return json.loads(run.stdout.decode("utf-8") or "null")
    except ValueError as exc:
        raise StepError(f"gh {args[0]} returned malformed JSON") from exc


def origin_slug(repo):
    run = subprocess.run([sys.executable, os.path.join(HERE, "origin-repo.py"), repo], capture_output=True)
    if run.returncode != 0:
        err = run.stderr.decode("utf-8", "replace").strip().splitlines()
        raise StepError(f"cannot name origin's GitHub repository: {err[-1] if err else 'origin-repo.py failed'}")
    return json.loads(run.stdout.decode("utf-8"))["repo"]


def merged_prs(ctx):
    slug = origin_slug(ctx["repo"])
    found = {}
    if ctx["branch"]:
        rows = gh_json("pr", "list", "--repo", slug, "--state", "merged", "--head", ctx["branch"],
                       "--limit", str(PR_LIMIT), "--json", "number,headRefOid,baseRefName")
        for row in rows or []:
            found[row["number"]] = (row["headRefOid"], row["baseRefName"])
    rows = gh_json("api", f"repos/{slug}/commits/{ctx['head']}/pulls")
    for row in rows or []:
        if row.get("merged_at"):
            found[row["number"]] = (row["head"]["sha"], row["base"]["ref"])
    return found


def step_merged_pr(ctx):
    try:
        prs = merged_prs(ctx)
    except (KeyError, TypeError) as exc:
        raise StepError(f"unexpected pull-request data: {exc}") from exc
    notes = []
    for number in sorted(prs):
        pr_head, base = prs[number]
        if base != ctx["default"]:
            notes.append(f"PR #{number} merged into {base}, not {ctx['default']}")
            continue
        if pr_head == ctx["head"]:
            return True, f"PR #{number} merged into {ctx['default']} with head {pr_head}"
        if not commit_of(ctx["repo"], pr_head):
            notes.append(f"PR #{number} head {pr_head} is not present locally; run `git fetch origin pull/{number}/head`")
            continue
        if ancestor(ctx["repo"], ctx["head"], pr_head):
            return True, f"PR #{number} merged into {ctx['default']}; its head {pr_head} holds {ctx['head']}"
        _, count = git(ctx["repo"], "rev-list", "--count", f"{pr_head}..{ctx['head']}")
        notes.append(f"{count.strip()} local commit(s) after PR #{number} head {pr_head}")
    if not prs:
        return False, "no merged pull request has this branch or commit"
    return False, "; ".join(notes)


RUNNERS = {
    "ancestor": step_ancestor,
    "tree-equal": step_tree_equal,
    "cherry": step_cherry,
    "merged-pr": step_merged_pr,
}


def judge(repo, head=None, branch=None, default=None, tip=None, steps=STEPS):
    """Return the result object; raise Precondition when nothing can be judged."""
    rc, _ = git(repo, "rev-parse", "--git-dir", check=False)
    if rc != 0:
        raise Precondition(f"{repo} is not a git checkout")
    if head:
        resolved = commit_of(repo, head)
        if not resolved:
            raise Precondition(f"commit {head} is not present in {repo}")
    else:
        resolved = commit_of(repo, f"refs/heads/{branch}")
        if not resolved:
            raise Precondition(f"branch {branch} is not present in {repo}")
    if default is None:
        default, tip = origin_default(repo)
    tip_commit = commit_of(repo, tip)
    if not tip_commit:
        raise Precondition(f"origin/{default} points at {tip}, which {repo} does not hold; fetch origin and rerun")
    ctx = {"repo": repo, "head": resolved, "branch": branch, "default": default, "tip": tip_commit}
    result = {"landed": False, "step": None, "detail": "", "head": resolved, "branch": branch,
              "default_branch": default, "default_tip": tip_commit, "complete": True, "checks": []}
    for name in STEPS:
        if name not in steps:
            continue
        try:
            proved, detail = RUNNERS[name](ctx)
        except StepError as exc:
            result["checks"].append({"step": name, "result": "error", "detail": str(exc)})
            result["complete"] = False
            continue
        outcome = "skipped" if proved is None else ("proved" if proved else "no")
        result["checks"].append({"step": name, "result": outcome, "detail": detail})
        if proved:
            result.update(landed=True, step=name, detail=detail)
            return result
    errored = [c["step"] for c in result["checks"] if c["result"] == "error"]
    result["detail"] = "no step proved it landed" + (f"; could not check: {', '.join(errored)}" if errored else "")
    return result


def parse(argv):
    parser = argparse.ArgumentParser(prog="landed-proof.py", description="Decide whether work landed on origin's default branch.")
    parser.add_argument("repo")
    parser.add_argument("--head")
    parser.add_argument("--branch")
    parser.add_argument("--default-branch")
    parser.add_argument("--default-tip")
    parser.add_argument("--steps", default=",".join(STEPS))
    args = parser.parse_args(argv)
    if not args.head and not args.branch:
        parser.error("give --head, --branch or both")
    if bool(args.default_branch) != bool(args.default_tip):
        parser.error("--default-branch and --default-tip go together")
    steps = tuple(s for s in args.steps.split(",") if s)
    unknown = [s for s in steps if s not in STEPS]
    if unknown or not steps:
        parser.error(f"--steps takes a comma-separated subset of: {', '.join(STEPS)}")
    args.steps = steps
    return args


def main(argv):
    args = parse(argv)
    try:
        result = judge(args.repo, args.head, args.branch, args.default_branch, args.default_tip, args.steps)
    except (Precondition, StepError) as exc:
        print(f"landed-proof: {exc}", file=sys.stderr)
        return 1
    json.dump(result, sys.stdout)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
