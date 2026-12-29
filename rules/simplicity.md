---
alwaysApply: true
---

# Simplicity

## KISS and YAGNI

- Solve today’s need and scope lessons to observed failures.
- Add no option, flag, schema version, fallback or extension without a current caller or observed failure.
- Add no abstraction for one caller or setting for one value.
- Prefer deletion. Remove what the change leaves unused.

## Implementation

- State the problem and smallest solution in conversation or PR.
- Before correcting the same area again, restate the problem in the requester’s words and name the simplest feasible approach.
- Try instructions, agent action, platform behavior or deletion before automation.
- Prefer a smaller remedy that meets the same requirement. Keep unrelated defects out of the change.
- Name the simpler options’ gaps. Briefly justify machinery with requirements, platform gaps, maintenance and failure likelihood and impact.
- Add no approval gate.

## ACR Skill Gate

Narrow exception for the ACR skill gate.

1. The owner opts a package into “ACR with lint and reivew gates”.
2. “Also make passing lint a gate” applies to the package. For changed skills, “review should have --json that can be scritable to read and fail”. [Owner decision, 2026-12-29](https://github.com/jbaruch/nanoclaw/issues/1453#issuecomment-8192611049)
3. The trusted fleet review scores each changed skill at most once automatically per PR head. The publisher requires its passing verdict for the exact tree, including the version to tag.

In every other case, add no approval gate.

## Review

- Use `rules/review-severity.md` to judge the simplest design that meets the goal.
- Mark unjustified machinery `[policy mismatch]` with the smallest remedy. If only a rule or design needs it, ask the owner "Is <rule> still needed? It costs <machinery>."
- Consider deletion or authorized narrowing before safeguards.
- Keep policy binding until amended.

## Calibration

- Read `skills/coding-contracts/references/review-calibration.md` in full before model comparisons.
- Calibrate on demand, never as a merge gate.
