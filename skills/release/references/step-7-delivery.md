## Step 7 — Merge + Cleanup

Merge only when:
- Step 5 returned `.watch.result` as `ready`; use that step's script-contract reference for its meaning. Under the Owner Override below, `changes_requested` with every carve-out precondition met counts instead, AND
- Every `review_bodies[].body` in the returned snapshot has been read in full, from every author, page and review state, and any blocking finding has been addressed per Step 6, where an Owner Override addresses the findings it names, AND
- Every `inline_comment_bodies[].body` in Step 5's snapshot has been read in full and any blocking finding has been addressed per Step 6. Ordinary advisory acknowledgments and thread resolution are outside the merge predicate.

A `COMMENTED` review never gates the merge on its state alone — but its body must be read before merge, zero inline comments included. Every inline comment must also be read. Advisory findings (either reviewer's `## Advisory findings` section) do not block the merge or require thread closure. Only a blocking finding gates.

Once these conditions hold, merge under `rules/ship-on-green.md`. Do not ask for confirmation of work authorized to ship.

**Merge only through `merge-pr.sh`.** A pre-tool-use hook denies a raw `gh pr merge` or `gh api .../pulls/N/merge`. Save the Step 5 watch's stdout to a file and read its feedback from there, then pass that file:

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/merge-pr.sh" <owner> <repo> <pr-number> <step-5-snapshot-file> [--delete-branch] [--owner-override]
```

The script re-runs the issue-declaration check and the Step 5 watch. It refuses when the fresh snapshot's head, review bodies or inline comments differ from the file's, then merges with `--match-head-commit` on the file's head. It prints one JSON object: `{"merged": true, ...}`, or `{"merged": false, "gate", "result"}` with exit 1 when a gate refuses, naming the gate (`closing_issues`, `reviews`, `override`, `head` or `feedback`). A refusal returns you to the release step the gate names. Exit 2 is a usage, setup or tool failure; fix the reported cause and re-run. See the script header for its contract.

**Owner Override.** When Step 5 returned `changes_requested` and the owner decided to merge over the policy review's finding, read `skills/release/references/ci-safety-carve-outs.md` Owner Override Carve-Out first. Post its record comment on the PR, ending with `<!-- owner-override <head-sha> -->` for the snapshot's head, then add `--owner-override` to the merge command. The script refuses with gate `override` unless only the policy review blocks, CI passes, the quality review approves or comments, and the record is on that head. Name the override in the delivery summary.

**Settle legacy review gates when present.** Ordinary policy App approvals supersede that App's earlier requests natively. Run the compatibility helper only for a legacy gate:

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/dismiss-stale-reviews.sh" <owner> <repo> <pr-number>
```

For identity migration, first read both review bodies and verify the current-head policy App approval; the legacy request can still hold Step 5. Run the helper, then return to Step 5 and require `ready` before merging. After an external caller's same-bot all-clear, run it before the final Step 5 check as well. It emits a JSON summary of what it dismissed and what it left active, exits non-zero on API failure, and is idempotent on re-run. Which reviews it dismisses and which it leaves is the script's decision contract — see `skills/release/dismiss-stale-reviews.sh` header, not restated here (`rules/script-as-black-box.md`).

**Name this repo's publication channels before merging.** The confirmation a release owes is keyed on the publication, never on the package — a package that publishes through more than one channel owes the duty once per publication, each confirmed against the channel that carried it. The release contract's Publication Confirmation section, in the reference block below, is a required read before this step's gates. Read the repo's publish workflow and its manifest, and name every channel it publishes on. How each channel is recognized, the command for every gate below, each helper's exit-code contract, and a walkthrough of the Tessl-only, tag/asset-only and mixed cases:

```text
skills/release/references/PUBLICATION.md
skills/release/references/release-contract.md
```

**Tessl publication:** before merging, run `registry-baseline.sh` and record the version it prints as `<pre>`. A publication on another channel skips this gate.

Pick the right cleanup path based on where you ran the skill from.

**(A) From the base checkout (no additional worktree):**

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
# Merge
bash "$KS/merge-pr.sh" <owner> <repo> <N> <step-5-snapshot-file> --delete-branch

# Update local
git checkout main && git pull --ff-only

# Clean up local branch
git branch -d <branch>

# Prune stale remote refs
git remote prune origin
```

**(B) From an additional worktree** (per `rules/agent-worktree-isolation.md`):

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
# Merge (running from inside the worktree is fine)
bash "$KS/merge-pr.sh" <owner> <repo> <N> <step-5-snapshot-file>

# Return to the base checkout, fast-forward main
cd <path-to-base-checkout>
git checkout main && git pull --ff-only
```

Check the worktree for a lock before teardown, from the base checkout:

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
python3 "$KS/worktree-lock.py" <path-to-worktree>
```

It prints one JSON object `{"path", "locked", "reason", "holder"}`: `locked` is `true` for a locked worktree, and `reason` is its lock reason or `null` when the lock supplies none. `holder` is not read here. It exits 1 with a stderr diagnostic on usage error, git failure or a path no listed worktree resolves to; fix the cause and re-run it before teardown. How it matches the worktree and reads its lock is the script's contract — see `skills/release/worktree-lock.py` docstring.

For an unlocked worktree:

```bash
# Tear down the worktree — directory + `.git/worktrees/` metadata
git worktree remove <path-to-worktree>

# Now safe: branch is no longer checked out anywhere and is fully merged
git branch -d <branch>

# Prune stale remote refs
git remote prune origin
```

Order in (B) is mandatory: `git branch -d` refuses to delete a branch that is checked out in any worktree, so the `git worktree remove` step must come before `git branch -d`. Reversing the order produces a "checked out at `<path>`" error and leaves a stranded branch.

A locked worktree belongs to its lock holder. For a locked worktree:

- Skip `git worktree remove` and `git branch -d` for it
- Never force the removal with `-f` and never run `git worktree unlock`
- Run `git remote prune origin`
- Report the worktree path, its branch and the lock reason as left to its lock holder, with `no reason supplied` for a `null` reason
- The merge counts as delivered

After merge, verify the merge landed on main and complete the issue checks:

- Confirm every closing issue closed:

  ```bash
  KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
  python3 "$KS/check-closing-issues.py" <owner> <repo> <pr-number> --merged
  ```

- Exit 1 (`still_open`) names each closing issue still open at the script's poll budget
- Every issue comment below is an action on that issue's repository, governed by `rules/external-repo-contributions.md`:
  - In a repository the operator owns, close each still-open issue with a comment naming the PR
  - Read each partial issue's repository and number from `partial_references`
  - In a repository the operator owns, comment on each partial issue with what shipped and what remains
  - Anywhere else, report the still-open or partly resolved issue to the operator instead of commenting

Complete every selected channel's post-merge sequence in the publication
reference named above. It owns publisher resolution, terminal watching,
confirmation commands and failure recovery. Preserve each recorded baseline
and its corresponding source-bound run id through those steps. A package on
both channels owes both sequences.

Report the merged PR URL, published version and each channel's actual
confirmation. Wrappers retain the scripting requirements:

```text
skills/release/references/SCRIPTING.md
```

Finish here only after every selected channel is confirmed.
