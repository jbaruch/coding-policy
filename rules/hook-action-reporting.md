---
alwaysApply: true
---

# Hook Action Reporting

- Do not rerun startup hooks to reproduce their output.
- Summarize only startup findings that affect the task or need the user's attention. Report skipped or failed checks, such as unchecked pins, in your first reply before task work.
- Name managed dependency pins found at startup. Ask the maintainer to switch them to `latest` where required, respecting intentional holds and scoped exceptions.
- Never rewrite pins in response to startup findings.
- Leave reported worktrees and branches alone unless the user authorizes action.
