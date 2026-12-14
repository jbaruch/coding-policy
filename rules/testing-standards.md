---
alwaysApply: true
---

# Testing Standards

## Required Read

- Read the named sections of `skills/coding-contracts/references/testing-standards.md` before acting.
- Adding shipped modules or deciding coverage → `Scope` and `Coverage`.
- Authoring, changing or reviewing tests → `Assertions`, `Merit`, `Vacuous Tests`, `Determinism`, `Fixtures`, `Independence` and `Cost`.
- Deleting or consolidating tests, or claiming a test is covered elsewhere → `Merit` and `Mutation Proof`.
- Diagnosing flaky tests → `Determinism` and `Independence`.
- Relying on an instrument-tree exemption → `Scope`.
- Relying on another testing exception → its named carve-out.

## Coverage

- Test every shipped module unless a binding carve-out applies.
- Follow the project's test file naming convention.

## Test Behavior

- Assert outcomes, not implementation details.
- Add a test only when it catches a plausible bug no other test catches.
- Delete a test only when a named survivor fails under a mutation of its branch.
- Use fixed inputs outside binding carve-outs.
- Control time-dependent inputs outside binding carve-outs.
- Keep tests independent of order and shared mutable state.
