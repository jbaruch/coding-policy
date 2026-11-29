---
alwaysApply: true
---

# No Secrets

## Never Commit Secrets

- Never commit credentials or `.env` files, including for tests or development.
- Rotate any committed secret immediately. Removing the commit is insufficient.

## Logging

- Never log secrets, including in errors and traces.
- Redact before logging or monitoring.

## Runtime

- Read secrets from environment variables or a secrets manager. Never hardcode them.

## Document Configuration

- List required variables in `.env.example` with placeholders, purpose and source.
- Link hosted-CI secret settings in its header.
- Use the GitHub `https://github.com/<owner>/<repo>/settings/secrets/actions` or GitLab `https://gitlab.com/<group>/<project>/-/settings/ci_cd` deep link as applicable.

## Pre-commit

- Scan for secrets with a pre-commit hook.
- Block commits matching secret patterns.
