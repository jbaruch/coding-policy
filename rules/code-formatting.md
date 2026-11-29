---
alwaysApply: true
---

# Code Formatting

## Tooling

- Use the existing formatter and linter. Let tooling decide style.
- Require team consensus for a new formatter.

## CI Integration

- Run fast standalone format and lint checks before tests.

## Separate Changes

- Separate formatting commits under `rules/commit-conventions.md` One Change Per Commit.

## Basics

- Use consistent project indentation, no trailing whitespace and one final newline.
- Enforce these through editor config or pre-commit, not manually.
