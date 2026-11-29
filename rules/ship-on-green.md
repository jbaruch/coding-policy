---
alwaysApply: true
---

# Ship on Green

## Merge on Green

- Merge when required checks pass and no exit below applies.
- Do not ask, suggest or wait for human confirmation.
- Apply to every merge, including outside `skills/release`.

## Verify High-Impact Changes

- Wide-reaching, always-on, production or deleting changes get more tests, tighter review and pristine-checkout lint.
- High impact alone is not an exit.

## Only Three Exits

- **Red** — a required check fails or is pending.
- **No undo** — `git revert` cannot restore it. Examples include force-push over protected history, immutable published artifacts, deleted data and sent external messages.
- Shipping to prod or publishing a supersedable bump is not No undo.
- **Murky** — the task source states conflicting options without a default.
- Use a stated default.
- CI verification feeds Red under `rules/ci-safety.md`.
- Unaddressed advisories are not Red under `rules/review-severity.md`.
