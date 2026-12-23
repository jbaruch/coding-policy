---
alwaysApply: true
---

# No Secrets

- Never commit credentials or `.env` files, including for tests or development.
- Rotate any committed secret immediately. Removing the commit is insufficient.
- Never log secrets, including in errors and traces.
- Redact before logging or monitoring.
- Read secrets from environment variables or a secrets manager. Never hardcode them.
- List required variables in `.env.example` with placeholders, purpose and source.
- Link hosted-CI secret settings in its header: GitHub `https://github.com/<owner>/<repo>/settings/secrets/actions` or GitLab `https://gitlab.com/<group>/<project>/-/settings/ci_cd`.
- Scan for secrets with a pre-commit hook.
- Block commits matching secret patterns.
