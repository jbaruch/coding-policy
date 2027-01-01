---
name: jev
description: Write, call and change a bounded classification on TypeSafe System One (Jev). Use when adding a Jev/TypeSafe question to a script, changing an existing question's inputs, options or cutoffs, auditing existing Jev integrations, or replacing a hand-rolled TypeSafe client with the standard one.
---

# Jev Skill

Process steps in order. Do not skip ahead.

## Step 1 — Read the Question Quality Checks

Read `skills/jev/references/question-quality.md` in full. Every step below must meet it: inputs, option descriptions, option set, unsure and unavailable routes, outage fallbacks, standing approval, cutoffs, model upgrades and audit.

To audit existing integrations, check each one against every check in that file, the client rules in Step 3 and `skills/jev/references/client-contract.md`. Report each integration with its file, the rules it breaks and the fix, or that it meets them all. Change nothing unless asked, and finish here. Otherwise proceed immediately to Step 2.

## Step 2 — Write the Question

Write one question over the real decision space. If it is a choice, include an explicit unsure option and name its route. Write each option description as a real criterion, and build the input state from the evidence a person would decide from.

Keep the question as one versioned constant in the calling script, in the version format `jev-client.py` `check_version` documents. It holds the model, the question, the cutoffs, the answer-to-action mapping, the `unsure` option, the `reasoning` route, any approved `outage_fallback`, the cutoffs' `rationale` and the `approval` citation for its bounds (`skills/jev/references/question-quality.md` Standing Approval). Behind a Jev gateway, the model is the gateway's alias, such as `jev`; the gateway owns the model version. Proceed immediately to Step 3.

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

## Step 4 — Model Upgrades

The Jev gateway owns model upgrades behind its alias and runs the upgrade check in `skills/jev/references/question-quality.md` Model Upgrades. Under `skills/coding-contracts/references/dependency-management.md` Gateway-Managed Model Carve-Out, callers keep no per-question pins and run no replay.

To compare an old and a new question on recorded cases before shipping a change, `jev-replay.py` lists the flips; see `skills/jev/references/client-contract.md`. It is optional.

Finish here.
