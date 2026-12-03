---
alwaysApply: true
---

# Hook Action Reporting

- Do not rerun startup hooks to reproduce their output.
- Summarize only startup findings that affect the task or need the user's attention.
- Name any managed dependency pins identified at startup. Ask the maintainer to switch them to `latest` where required, respecting intentional holds and scoped exceptions.
- Say when startup could not check managed pins.
- Never rewrite pins in response to startup findings.
- Leave reported worktrees and branches alone unless the user authorizes action.
