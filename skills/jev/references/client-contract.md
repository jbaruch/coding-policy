# Jev Client Contract

`jbaruch/coding-policy` provides the fleet's TypeSafe System One (Jev) client and replay tool. This is the provider declaration that `skills/release/references/script-output-contracts.md` Scoped Plugin Contracts requires before another plugin's script locates them.

## Co-Shipped Scripts

| Script | Input → successful output |
| --- | --- |
| `jev-client.py` | library: `ask(state, questions, *, model, ...)`, with a choice option described by a string or a JSON object → id → P(yes) or `{"choice", "probabilities", "confidence"}`; `nouls` and `choice` shortcuts; `route(version, state, *, incomplete=False, ...)` → `{"action", "reason", "answer"}` plus `"error"` when no answer came back; `check_version(doc)` → the validated version. CLI: `--model --state --question [--criteria]` → one JSON object |
| `jev-replay.py` | `--old`, `--new` version files (model, question, caller routing and optional `long_context`) and `--cases` JSON Lines (shared or per-version state) → JSON `{"cases", "compared", "flips", "unavailable"}`; exit 1 when any answer was unavailable |

Each script's docstring is canonical for its arguments, auth, outputs and exit codes.

- `jev-client.py` sends to `JEV_ENDPOINT` when the host sets it, such as a local Jev gateway, and otherwise to the public TypeSafe endpoint. The host or launcher sets it before any task input exists, like a launcher-pinned path below. A gateway answers with the model name the request used.
- For text calls to `jev.ask`, omit `long_context` or pass `None` to select by request size. Pass `True` to force long context or `False` for the standard window. See `skills/jev/jev-client.py` for `STANDARD_REQUEST_BYTES`, `STANDARD_QUESTION_BYTES`, `MIN_BYTES_PER_TOKEN` and `_needs_long_context`.
- In replay version files, omitted `long_context` and `false` preserve the standard window. Use `true` to force long context or `"auto"` for automatic selection.
- Window selection alone is a transport decision. The approved question and its gates stay unchanged (`skills/jev/references/question-quality.md`, Context Window).
- On HTTP 400 `max_tokens_exceeded`, route `JevUnavailable` with `outage=False` to the recorded fallback.
- Versions can ask different question types. Replay compares routed actions for every pair and also compares raw picks when both questions are choice.
- `jev-client.py` raises `JevUnavailable` for every unusable answer: network failure, non-200 status, oversized body, redirect, or an answer outside the contract. Its message is safe to log.
- `JevUnavailable.outage` is true only when Jev could not answer at all: a network failure or timeout, HTTP 429 or a 5xx. It is false for every other failure, including an answer that came back unusable.
- `ValueError` means the call was malformed and nothing was sent.
- The client never retries. It never returns a default answer.
- `route` takes the approved version's `reasoning` route for an unsure, low-confidence, unavailable or incomplete-input case, and for an outage unless the version declares an `outage_fallback`. It raises `ValueError` before sending when the version lacks `approval`, `reasoning`, a `rationale` for its cutoffs, or a choice's `unsure` option and positive `min_confidence` floor.

## Lookup Scope

A consumer script loads `jev-client.py` from exactly one installed `jbaruch/coding-policy` `jev` skill directory, chosen by the first rule that applies:

1. **Launcher-pinned path.** A trusted launcher may pin the absolute path of the installed `jev-client.py`. The launcher sets it from its own configuration or arguments, before any task input exists; examples are the host's dispatch wrapper or the scheduler that spawns the process. When a path is pinned, the caller uses only that path and never falls back to a search.
2. **Installed skill directory.** Otherwise, search these directories, first under the project root and then under `$HOME`:
   - ACR renders it at `.claude/skills/acr__jbaruch__coding-policy__jev/`, `.codex/skills/acr__jbaruch__coding-policy__jev/`, `.cursor/skills/acr__jbaruch__coding-policy__jev/` or `.agents/skills/acr__jbaruch__coding-policy__jev/`.
   - Tessl renders it at `.tessl/plugins/jbaruch/coding-policy/skills/jev/`, while Tessl delivery lasts (jbaruch/coding-policy#949).

A caller whose working directory may hold untrusted content, such as a pull-request worktree or a worker checkout, never searches its project root. It uses a launcher-pinned path or `$HOME` only, so a file placed by a PR can't stand in for the client.

The consumer then:

- loads `jev-client.py` from that one location by path;
- refuses a target that is missing, not a regular file, or reached through a symbolic link;
- never takes the path from task input, caller data, a worker, or the repository under review;
- fails closed when nothing resolves. It reports that the client is missing and takes its recorded unavailable route, never a hand-rolled fallback request.

## Scope of Authority

- Locating the client grants no runtime authority and waives no check: each caller still meets `skills/jev/references/question-quality.md`, its own approved bounds, and its own tests.
- Callers' tests replace the network through the `transport` argument or recorded fixtures, never a live call (`rules/testing-standards.md`).

## Regression Coverage

- Provider coverage: `tests/jev/tests/test_jev_client.py` and `tests/jev/tests/test_jev_replay.py`.
- Consumer lookup coverage lives in each consumer's tests.
