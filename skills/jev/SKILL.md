---
name: jev
description: Write, call and change a bounded classification on TypeSafe System One (Jev). Use when adding a Jev/TypeSafe question to a script, changing an existing question's inputs, options, model or cutoffs, auditing existing Jev integrations, or replacing a hand-rolled TypeSafe client with the standard one.
---

# Jev Skill

Process steps in order. Do not skip ahead.

## Step 1 — Read the Question Quality Checks

Read `skills/jev/references/question-quality.md` in full. Every step below must meet it: inputs, option descriptions, option set, unsure and unavailable routes, cutoffs, replay and audit. Proceed immediately to Step 2.

## Step 2 — Write the Question

Write one question over the real decision space. If it is a choice, include an explicit unsure option and name its route. Write each option description as a real criterion, and build the input state from the evidence a person would decide from.

Keep the question text, criteria and cutoffs as versioned constants in the calling script. Document each cutoff's rationale beside it, and cite the approval for its bounds (`rules/script-delegation.md` Bounded Classification). Proceed immediately to Step 3.

## Step 3 — Call the Standard Client

Call TypeSafe only through the shipped `jev-client.py`. Locate it under `skills/jev/references/client-contract.md` Lookup Scope, then load it by path. A hand-rolled client, or a copy of this one, does not meet the contract.

```python
answers = jev.ask(state, {"route": {"type": "choice", "instructions": TEXT, "criteria": OPTIONS}}, model=MODEL)
```

- Input: a JSON-object state, question objects, and the caller's model. There is no default model.
- Auth comes from the environment: `TYPESAFE_API_KEY`, or a gateway that injects the key.
- Output: per question id, a P(yes) for a noul, or `{"choice", "probabilities", "confidence"}` for a choice.
- Handle every `JevUnavailable` and every unsure or low-confidence answer by recording it and taking the named route. Never retry into another answer, never fall back to a default pick, and never cache an outage as a verdict.
- In tests, pass a `transport` that replays recorded answers. Never call Jev live.

Proceed immediately to Step 4.

## Step 4 — Replay Before Going Live

When this changes an existing question, its options, inputs, model or cutoff, replay both versions over recorded real cases:

```bash
python3 <jev-skill-dir>/jev-replay.py --old old.json --new new.json --cases cases.jsonl
```

- Input: two question files (`{"model", "question"}`, plus a `cutoff` for a noul) and JSON Lines cases (`{"id", "state"}`). `<jev-skill-dir>` is the skill directory resolved in Step 3, or `skills/jev` in a clone of coding-policy.
- Output: JSON with every `flips` entry and every `unavailable` case. Exit 0 when the replay ran; 2 on an input error.
- Review every flip, and record the review in the PR. A new question carries no replay; finish here.

Finish here.
