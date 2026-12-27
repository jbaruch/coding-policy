## Step 6 — Address Feedback

- Follow `rules/reviewer-feedback-reading.md` using Step 5's `review_bodies[].body` and `inline_comment_bodies[].body` fields. The bot-specific `reviews` fields route verdicts only.
- Follow `rules/review-severity.md` for evidence, classification and disposition. Use the disputed policy blocker flow below when it applies.
- Fix CI failures.
- Reply to blocking feedback with the fix commit or evidence for declining it. Advisory replies are optional and outside merge prerequisites.
- **Disputed policy blocker.** Link the review in a PR conversation comment and explain the disagreement with concrete evidence.
  - If there is no source correction to push, start from the current PR head on its source branch with a clean index. Create one intentional empty commit, for example `git commit --allow-empty -m "chore(review): Trigger fresh policy and quality reviews"`, and push it normally to that branch.
  - If the fresh policy review still blocks on the finding, keep the merge blocked and resolve the finding under `rules/review-severity.md` before another review round, unless the owner overrides it below.

- **Legacy identity gate after App approval:** follow Step 7's migration cleanup, then return to Step 5. A legacy change request alone does not require another fix push after the current policy App approves.

- Push corrections normally to the same PR source branch. After each push, return immediately to Step 5. The [existing `synchronize` routes](REVIEW_DETAILS.md#policy-reviewer--two-deployments) run both reviewers on the new commit.
- **Owner override:** when only the policy review blocks and the owner decides to merge over its findings under `skills/release/references/ci-safety-carve-outs.md` Owner Override Carve-Out, read every review body and inline comment, then proceed to Step 7 Owner Override without a push. After any push, return to Step 5; the decision still covers its named finding, but any other blocker on the new head needs fixing or a new decision.
- When the watcher reports `ready` and blocking feedback is addressed, proceed to Step 7.
