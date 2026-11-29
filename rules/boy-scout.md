---
alwaysApply: true
---

# Boy Scout Rule

## Scope

- Improve the authorized task surface. Observation grants no authority.

## How to Apply

- **In-scope defect** — fix and test against the task’s accepted behavior.
- **Out-of-scope finding** — file one issue per defect or binding mismatch in an operator-owned repo if no open issue covers its root cause. Apply `rules/review-severity.md`.
- Record hardening, presentation, unproven harm or tracked causes once in the task record or PR. Do not file issues for them.
- **Unrelated blocking risk** — record evidence, consequence, owner if known and next decision once in the issue if filed, else the authorized task record or current conversation.
- **Advisory** — follow `rules/review-severity.md` Split Reading From Acting.

## Limits

- Do not gate delivery on other-repo maintenance or unrelated checkout hygiene.
- Follow `rules/external-repo-contributions.md` for repos the operator does not own.
- Keep commits focused under `rules/commit-conventions.md`.
