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
- Name the simpler options’ gaps. Justify machinery with requirements, platform gaps, maintenance and failure likelihood and impact.
- Keep justification brief. Add no approval gate.

## Review

- Use `rules/review-severity.md` to judge the simplest design that meets the goal.
- Mark unjustified machinery `[policy mismatch]` with the smallest remedy.
- Consider deletion or authorized narrowing before safeguards.
- When machinery exists only because a rule, contract or earlier design requires it, name that requirement. Ask whether it is still needed and whether a later owner decision contradicts it.
- Unless it is clearly still needed, end the finding with an owner question: "Is <requirement> still needed? Here it costs <machinery>."
- Keep policy binding until amended. A doubted requirement becomes an owner question, never a waiver.

## Calibration

- Read `skills/coding-contracts/references/review-calibration.md` in full before model comparisons.
- Calibrate on demand, never as a merge gate.
