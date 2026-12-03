---
alwaysApply: true
description: Start repository work from a freshly fetched remote default or the ref the task names
---

# Sync Before Work

- Use the current session's successful startup fetch for the same repository. Otherwise run `git fetch origin`.
- If fetch success is unverified, report that and do not describe the ref as current.
- Start new work from the fetched remote default. Fast-forward an idle local default when safe. If it diverged, preserve its local commits and use the remote default for new work.
- When the task names a specific ref, review or edit that ref instead. Report the named ref you reviewed.
- Recheck conclusions drawn from stale source.
