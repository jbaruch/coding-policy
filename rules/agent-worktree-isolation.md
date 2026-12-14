---
alwaysApply: true
---

# Agent Worktree Isolation

## Required Read

- Before concurrent repository inspection or writes, main-checkout upkeep, worktree or branch lifecycle operations, or cleanup reporting, or relying on any exception to this rule, read `skills/coding-contracts/references/agent-worktree-isolation.md` in full.

## Boundary

- Isolate writes that may run concurrently with another agent in a separate git worktree and task branch.
- The main checkout's session keeps it current. Other agents only read it.
- Preserve unrelated work.
- Remove only this task's owned worktree through the binding cleanup order.
- A review or scratch session's launcher removes its worktree when the session ends.
- During cleanup, never touch or report a protected origin branch.
- A single-machine single-agent workflow may proceed without a worktree.
