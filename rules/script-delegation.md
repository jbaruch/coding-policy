---
alwaysApply: false
applyTo: "** — when choosing between a script, a bounded classifier and the model, authoring the scripts skills invoke, or writing, reviewing or auditing a bounded classifier"
description: Deterministic operations → script, a fixed answer set read by meaning → bounded classification, everything else → LLM, the regex trap, script structure conventions, precheck gating
---

# Script Delegation

## Required Read

- Before designing or changing reusable automation, before writing, reviewing or auditing a bounded classifier, or relying on an exception, read `skills/coding-contracts/references/script-delegation.md` in full.
- Before writing, reviewing or auditing a bounded classifier, also read `skills/jev/references/question-quality.md` in full.

## Boundary

- Use existing tools directly for one-off work. Do not add wrappers just to invoke them.
- Put reusable deterministic logic in executable scripts.
- Bounded classification needs its approved bounds, the `jev` skill's question-quality checks and its standard client.
- Reasoning stays with the model.
- Classification approval waives no unrelated gate.
- It grants no authority for third-party communication, data deletion or merge.
