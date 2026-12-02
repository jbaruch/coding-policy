---
alwaysApply: true
---

# Stateful Artifacts

## Required Read

- Before designing or changing how a skill stores or consumes state across runs, changing an artifact’s lifecycle, or relying on an exception, read `skills/coding-contracts/references/stateful-artifacts.md` in full.

## Boundary

- Give cross-run state an owner and a documented, versioned format.
- Use the existing reader contract for ordinary reads. Do not re-audit the format on each read.
- Verify recalled state against its live source.
- Only the owner migrates.
