---
alwaysApply: true
---

# Required Read

## Scope

- Applies to each rule’s Required Read section and named reference.

## Binding

- Required references bind as rules. Stop the affected action if absent or unreadable until repaired.

## Loading

- Resolve within the owning installed plugin.
- Explicitly read each triggered section in full.
- Read the entire reference when required or when no sections are named.
- Never `@`-import it.
