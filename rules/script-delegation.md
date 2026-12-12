---
alwaysApply: false
applyTo: "** — when choosing between a script, a bounded classifier and the model, or authoring the scripts skills invoke"
description: Deterministic operations → script, a fixed answer set read by meaning → bounded classification, everything else → LLM, the regex trap, script structure conventions, precheck gating
---

# Script Delegation

## Required Read

- Before designing or changing reusable automation, before designing, changing, reviewing or auditing a bounded classifier, or relying on an exception, read `skills/coding-contracts/references/script-delegation.md` in full.

## Boundary

- Use existing tools directly for one-off work. Do not add wrappers just to invoke them.
- Put reusable deterministic logic in executable scripts.
- Bounded classification needs its approved bounds and meets the reference's Question Quality checks: rich inputs, real option criteria, a complete option set, and routed unsure and unavailable fallbacks.
- Reasoning stays with the model.
- Classification approval waives no unrelated gate.
- It grants no authority for third-party communication, data deletion or merge.
