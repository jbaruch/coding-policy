---
alwaysApply: true
---

# Ship on Green

## Merge on Green

- Merge when required gates pass and no exit below applies.
- Do not ask, suggest or wait for human confirmation.
- Apply to every merge, including outside `skills/release`.

## Verify High-Impact Changes

- Increase tests, review and pristine-checkout lint as stakes rise.
- High impact alone is not an exit.

## Only Three Exits

- **Red** — a required gate fails or is pending.
- **No undo** — `git revert` cannot restore it. Examples include force-push, immutable artifact replacement, deleted data and sent messages.
- Shipping to prod or publishing a supersedable bump is not No undo.
- **Murky** — the task source states conflicting options without a default.
- Use a stated default.
- CI verification feeds Red under `rules/ci-safety.md`.
- Unaddressed advisories are not Red under `rules/review-severity.md`.
