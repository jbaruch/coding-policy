## Step 4 — Automatic Reviews

Opening, reopening or pushing to a same-repository PR starts both reviewers
automatically. Codex reviews policy and Claude reviews code quality. Do not
request a second review or wait for a separate trigger confirmation. Use the
Step 5 watcher to see whether both reviewers reported.

For a fork head, use `Skill(skill: "adopt-fork-pr")`. If a review is missing,
inspect that lane's workflow and rerun the failed job after fixing its cause.
See [reviewer mechanics](REVIEW_DETAILS.md) for workflow and bot identities.
