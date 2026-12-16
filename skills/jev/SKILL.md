---
name: jev
description: Write, call and change a bounded classification on TypeSafe System One (Jev). Use when adding a Jev/TypeSafe question to a script, changing an existing question's inputs, options, model or cutoffs, auditing existing Jev integrations, or replacing a hand-rolled TypeSafe client with the standard one.
---

# Jev Skill

Process steps in order. Do not skip ahead.

## Step 1 — Read the Question Quality Checks

Read `skills/jev/references/question-quality.md` in full. Every step below must meet it: inputs, option descriptions, option set, unsure and unavailable routes, outage fallbacks, standing approval, cutoffs, replay and audit. Proceed immediately to Step 2.

## Step 2 — Write the Question

Write one question over the real decision space. If it is a choice, include an explicit unsure option and name its route. Write each option description as a real criterion, and build the input state from the evidence a person would decide from.

Keep the question as one versioned constant in the calling script, in the version format `jev-client.py` `check_version` documents. It holds the model, the question, the cutoffs, the answer-to-action mapping, the `unsure` option, the `reasoning` route, any approved `outage_fallback`, the cutoffs' `rationale` and the `approval` citation for its bounds (`skills/jev/references/question-quality.md` Standing Approval). Proceed immediately to Step 3.

## Step 3 — Call the Standard Client

Call TypeSafe only through the shipped `jev-client.py`. Locate it under `skills/jev/references/client-contract.md` Lookup Scope, then load it by path. A hand-rolled client, or a copy of this one, does not meet the contract.

Route a new or changed question through `route`, which applies the Unsure and Unavailable rules and Outage Fallbacks for the caller:

```python
result = jev.route(VERSION, state, incomplete=inputs_truncated)
```

- Input: the version constant from Step 2 and a JSON-object state. Pass `incomplete=True` when the inputs miss evidence the decision depends on, such as truncated text; nothing is sent.
- Auth comes from the environment: `TYPESAFE_API_KEY`, or a gateway that injects the key.
- Output: `{"action", "reason", "answer"}`, plus `"error"` when no answer came back. Take `action` and record `reason`.
- `route` raises `ValueError` before sending when the version lacks its approval, reasoning route, cutoff rationale, or for a choice its unsure option and positive `min_confidence` floor.
- `route` never retries. A Staged Evidence re-ask calls it again with the supporting evidence only when the first `reason` is in the recorded unsure band.
- An existing caller that still routes `ask` answers itself meets the same rules: record every `JevUnavailable` and every unsure or low-confidence answer and take the named route. Never retry into another answer, never fall back to a default pick, and never cache an outage as a verdict.
- In tests, pass a `transport` that replays recorded answers. Never call Jev live.

Proceed immediately to Step 4.

## Step 4 — Replay Before Going Live

When this changes an existing question, its options, inputs, model or cutoff, replay both versions over recorded real cases:

```bash
python3 <jev-skill-dir>/jev-replay.py --old old.json --new new.json --cases cases.jsonl
```

- Input: two version files and a JSON Lines cases file. `<jev-skill-dir>` is the skill directory resolved in Step 3, or `skills/jev` in a clone of coding-policy.
  - Each version file is the caller's version constant from Step 2, so replay routes with the same function `route` uses.
  - Replay defaults to the standard window. Set `"long_context": "auto"` to match the client default. See `skills/jev/references/client-contract.md` for all modes.
  - Each case is `{"id", "state"}`, or `{"id", "old_state", "new_state"}` when the input shape changes.
  - For a Staged Evidence re-ask, use the same question in both files and replay recorded unsure-band cases. Set `old_state` to core evidence when introducing staging or to the previous deciding inputs when changing a re-ask. Set `new_state` to the proposed deciding inputs.
- Output: JSON with every `flips` entry and every `unavailable` case. For mixed noul and choice versions, a flip means the routed actions differ. When both versions ask choice questions, a raw choice change also counts.
- Exit codes: 0 when every case was compared, 1 when any answer was unavailable, 2 on an input error.
- On exit 1, stop: the replay is incomplete, so rerun it later before going live.
- On exit 0, review every flip and record the review in the PR.
- A new question carries no replay; finish here.

Finish here.
