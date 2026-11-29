---
alwaysApply: true
---

# Review Severity

## Categories and Evidence

- Prefix findings `[defect]`, `[policy mismatch]` or `[optional hardening]`.
- Defect: concrete trigger, reachable path and material consequence.
- Policy mismatch: cite the binding clause and source.
- For a blocker about a claimed state, cite a current supported path or violation of an independently binding explicit contract.
- Name the producer or transition, such as a writer, migration, import, restore, rollback or documented failure.
- Include production concurrency and untrusted input boundaries.
- Impossible fixtures and future writers do not prove current defects.
- Label unproven harm. Hardening without a defect or obligation is optional.

## Severity and Remedy

- Block substantiated material defects, tests concealing them and binding obligations affecting meaning or behavior.
- Advise on hardening and presentation. A behavior-changing suggestion alone cannot establish a blocker.
- On re-review, block unresolved blockers of the last review or defects and binding mismatches in changed lines, with their regressions. Other pre-existing findings are advisory.
- If the last reviewed head is unreadable, run a first review.
- Fix mismatches or use an authorized, reviewed and installed amendment. Reviewers cannot waive policy or its gate.
- Use the smallest remedy under `rules/simplicity.md`.

## Merge Gate

- Blockers require `CHANGES_REQUESTED`. Otherwise use `APPROVED` or `COMMENTED`.
- Retain both independent review gates.

## Split Reading From Acting

- Read all feedback under `rules/reviewer-feedback-reading.md`.
- Independently verify reachability or the contract. Decline or downgrade unsupported findings with evidence. Ask for the missing path or contract instead of adding defensive branches.
- Advisory → note it directly in the existing review conversation or authorized task record.
- Fold in same-surface advisories only if no additional push or checks are needed.
- Never require a push, review round, issue, PR or delivery step for an advisory.
