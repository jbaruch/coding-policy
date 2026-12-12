# Jev Client Contract

`jbaruch/coding-policy` provides the fleet's TypeSafe System One (Jev) client and replay tool. This is the provider declaration that `skills/release/references/script-output-contracts.md` Scoped Plugin Contracts requires before another plugin's script locates them.

## Co-Shipped Scripts

| Script | Input → successful output |
| --- | --- |
| `jev-client.py` | library: `ask(state, questions, *, model, ...)` → id → P(yes) or `{"choice", "probabilities", "confidence"}`; `nouls` and `choice` shortcuts. CLI: `--model --state --question [--criteria]` → one JSON object |
| `jev-replay.py` | `--old`, `--new` version files (model, question, and the caller's routing: noul cutoff, or choice confidence floor, per-option probability thresholds and action mapping) and `--cases` JSON Lines (shared or per-version state) → JSON `{"cases", "compared", "flips", "unavailable"}`; exit 1 when any answer was unavailable |

Each script's docstring is canonical for its arguments, auth, outputs and exit codes.

- `jev-client.py` raises `JevUnavailable` for every unusable answer: network failure, non-200 status, oversized body, redirect, or an answer outside the contract. Its message is safe to log.
- `ValueError` means the call was malformed and nothing was sent.
- The client never retries. It never returns a default answer.

## Lookup Scope

A consumer script resolves only an installed `jbaruch/coding-policy` provider. The `jev` skill directory is one of these, checked in order, first under the project root and then under `$HOME`:

1. `.claude/skills/acr__jbaruch__coding-policy__jev/`, `.codex/skills/acr__jbaruch__coding-policy__jev/`, `.cursor/skills/acr__jbaruch__coding-policy__jev/`, or `.agents/skills/acr__jbaruch__coding-policy__jev/`, as ACR renders it
2. `.tessl/plugins/jbaruch/coding-policy/skills/jev/`, while Tessl delivery lasts (jbaruch/coding-policy#949)

The consumer then:

- loads `jev-client.py` from that one directory by path;
- refuses a target that is missing, not a regular file, or reached through a symbolic link;
- never takes the directory from caller data, an environment variable or the repository under review;
- fails closed when no directory resolves. It reports that the client is missing and takes its recorded unavailable route, never a hand-rolled fallback request.

## Scope of Authority

- Locating the client grants no runtime authority and waives no check: each caller still meets `skills/jev/references/question-quality.md`, its own approved bounds, and its own tests.
- Callers' tests replace the network through the `transport` argument or recorded fixtures, never a live call (`rules/testing-standards.md`).

## Regression Coverage

- Provider coverage: `tests/jev/tests/test_jev_client.py` and `tests/jev/tests/test_jev_replay.py`.
- Consumer lookup coverage lives in each consumer's tests.
