---
alwaysApply: true
description: Fetch and start from the fresh remote default before repository work
---

# Sync Before Work

## Fetch First

- Run `git fetch origin` before reading or changing a repository for a task.
- Start from the current remote default.

## Align the Checkout

- Fast-forward the local default to `origin/<default>`.
- Resolve a stale or divergent default by rebase or reset before branching.
- Branch from the synced default.

## Staleness Poisons Conclusions

- Recheck conclusions drawn from a materially stale checkout against the fresh tree.
- If the task references missing files, skills or steps, fetch and re-derive.

## Working Against a Pinned Ref

- Narrow exception for an older ref.
- Preconditions:
  1. The user names the ref or commit.
  2. State you start from it instead of `origin/<default>`.
- Otherwise use the synced remote default.
