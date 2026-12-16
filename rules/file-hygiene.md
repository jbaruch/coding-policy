---
alwaysApply: true
---

# File Hygiene

## .gitignore

- Ignore build output, caches, editor and OS files, and dependency dirs in `.gitignore`.
- Start with a github/gitignore template.

## Generated Files

- Do not commit reproducible output.
- Allow compiled artifacts only when the host must read them and cannot compile them. Commit source and output.
- Commit dependency lock files, not per-machine installer state.
- Mark allowed compiled output `linguist-generated=true` and `merge=ours` in `.gitattributes`.

## Standalone Scripts

- Guard standalone entry points.

## I/O Conventions
- Send results to stdout and diagnostics to stderr.
- Exit 0 on success and nonzero on failure, with meaningful codes when supported.
- Keep reruns safe when outputs or resources already exist.

## Session Scratchpads

- Use `.coding-policy-disposable/` in a native scratchpad for reproducible files and temporary environments.
- Keep deliverables, continuation material, shared files and background-task inputs outside it.
- Follow `skills/release/hooks/session-end-cleanup.py` for SessionEnd cleanup.
