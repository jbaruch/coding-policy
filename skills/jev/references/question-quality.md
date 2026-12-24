# Jev Question Quality

The binding contract for every bounded classifier (`rules/script-delegation.md`). Writers meet it before a question ships; reviewers check them on every new or changed question, input, option set, fallback and threshold, and audit existing integrations against it.

- A question written or reviewed only "as written" does not meet it

## Context Window

- See `skills/jev/references/client-contract.md` for window selection and overrides in client calls and replay files.
- Window selection alone leaves an approved question unchanged and does not reopen Inputs, Option Descriptions, Option Set, Unsure and Unavailable or Standing Approval
- On `max_tokens_exceeded`, route `JevUnavailable` with `outage=False` to the caller’s recorded fallback

## Inputs

- Inputs carry the evidence a person would decide from
- Resolve references, e.g., a `Skill(...)` call to that skill's description
- Include the tools or actions involved, the full text up to a stated bound, the surrounding conversation or thread, and owner context where relevant
- A thin snippet (author and text, title and location, source and notice, a prompt excerpt) fails this check
- The answer that decides carries everything its decision depends on
- Supporting evidence the decision does not need, e.g., cited files, is not required on every call

### Staged Evidence

- A caller may ask first on the core decision evidence
- It re-asks only answers in its recorded unsure band, with the supporting evidence attached
- A confident first answer stands
- The second answer decides under the same bands
- Unavailable and invalid answers are never re-asked; they follow Unsure and Unavailable

## Option Descriptions

- Each option states a real criterion: the work it fits, observable signals, 2–3 concrete examples and explicit exclusions
- A one-line label fails this check

## Option Set

- One choice question covers the real decision space, never chained yes/no questions or a collapsed subset
- Keep distinct outcomes distinct, e.g., "no request", "can't tell" and "answered"
- Offer every allowed answer, e.g., every model a tier picker may select

## Unsure and Unavailable

- One allowed answer is an explicit "unsure" ("not enough evidence to tell")
- It names which reasoning round it enters: the reasoning model, the main agent or the operator
- An answer outside the list takes the same route, never a retry into another answer
- Low-confidence and invalid answers take the same route, recorded, never silently defaulted
- A Staged Evidence re-ask comes first; an answer still in the unsure band after it takes the route
- An unavailable classifier has a defined, recorded fallback that is never silent and never drops work, except as Default-Silence Route permits
- That fallback is the reasoning route, except as Outage Fallbacks below permits
- Never cache an outage verdict as a real answer

## Outage Fallbacks

An outage is the standard client's `JevUnavailable` with `outage` true: a network failure or timeout, HTTP 429 or a 5xx.

### Cost-Tier Default

- Narrow exception for a classifier whose only effect is choosing the cost or model tier of work that runs either way. It replaces the reasoning route.
- Applies only on an outage
- Preconditions are binding:
  1. The answer changes only cost, never whether the work runs or what it does
  2. The default tier is operator-approved and recorded beside the question constant
  3. Each fallback records its reason, such as `tier_default_jev_unavailable`
- Every other answer, non-outage failure and classifier follows Unsure and Unavailable unchanged

### Default-Silence Route

- Narrow exception for a classifier that decides whether a chat message reaches the agent (a relevance or silence gate). It replaces the reasoning route and the no-drop obligation.
- Applies only on an outage
- Preconditions are binding:
  1. The fallback is the chat's documented, operator-approved default-silence rule, cited beside the question constant
  2. In a trigger-required chat other than the operator's main chat, it delivers only direct address, including a configured active trigger-pattern match; it may withhold other messages
  3. The operator's main chat never drops an operator message, and an untriggered chat delivers everything
  4. Each fallback records its reason
- Every other answer, non-outage failure and classifier follows Unsure and Unavailable unchanged

## Standing Approval

- Standing operator approval names the question version, the model or gateway alias, score field, thresholds and answer-to-action mapping
- For new approvals, cite the approving issue and question version beside the question constant
- Existing operator rulings in linked PRs or issues remain valid when they cover the same bounds
- Within that approval, route directly: skip reasoning, mark handled or message the operator's own chat without per-item model review
- A script applies thresholds to the approved probability or API confidence field
- Unapproved labels may add reversible gates; they never remove gates, approve, accept or skip checks
- A reversible gate is a recorded obligation that a recorded clear removes
- Classification approval waives no unrelated required gate and authorizes no third-party communication, data deletion or merge

## Cutoffs

- Fix option descriptions and inputs before moving a cutoff, and never tune a cutoff to manufacture picks
- Document each cutoff's rationale beside its constant

## Model Upgrades

- Questions name the Jev gateway's alias, such as `jev`, under `skills/coding-contracts/references/dependency-management.md` Gateway-Managed Model Carve-Out. The gateway owns the model version behind it and its upgrade check.
- The operator's ruling recorded in jbaruch/coding-policy#997 sets the check:
  - The gateway keeps the served version and the last tested version.
  - Once a week it reads `/v1/models`. When the newest version is not newer than the last tested one, it does nothing.
  - Otherwise it asks the served and the newest version the 50 most recent logged requests, at most, so one check costs at most 100 Jev calls plus one judge call per disagreement. Agreeing answers need no judging; a judge decides each disagreement.
  - It records the newest version as last tested whatever the result. It switches every client only when the newest wins at least as many disagreements as it loses, and otherwise reports them.
  - When TypeSafe drops the served version, it moves to the newest without a check.
- The gateway's repository documents the check, the judge and the state. It is the source of record for them:
  - The judge is an approved bounded question under this reference, called through `jev-client.py`, with an unsure answer that counts as neither a win nor a loss. A judge outage leaves the check incomplete and changes no version.
  - The served version, the last tested version and the request log follow `rules/stateful-artifacts.md`.
  - Its tests cover a version that fails, a following week with nothing newer, and the next newer version being checked against the still-served one, plus the move when the served version is dropped.
- An upgrade needs no per-question replay or pin and leaves standing approvals in force.

### Owner-ruled gateway upgrade test

Narrow exception for a Jev gateway whose repository records the owner's weekly upgrade ruling (jbaruch/coding-policy#1003). It may use recorded answers and a subscription judge under these conditions:

1. Use the serving version's recorded answers to at most 50 recent requests from trusted callers. Keep the sample private and set an expiry. Replay each request to the newest version with only the model changed.
2. Count each malformed candidate answer as a loss. Judge each disagreement between valid answers once. Compare choice labels or, for `noul`, the sign of `P(yes) - 0.5`.
3. Use Claude Sonnet via OneCLI on the Claude subscription. Document the fixed, versioned judge prompt as the owner-approved question. The ruling replaces the Jev client, option and standing approval requirements for this judge alone.
4. Present the original state and question with both answers in random A/B order. Score A or B for the selected version. Ignore a vote of “neither” (both wrong or unsure).
5. An invalid verdict, provider or judge outage, oversized payload or exhausted budget leaves the run incomplete. Keep both `serving` and `last_tested` unchanged. On completion, mark the candidate tested and switch only if its wins equal or exceed its losses, including zero disagreements.
6. Bound replay and judging per run. Record both in the gateway's usage journal. Charge judging to subscription quota and exclude upgrade work from the owner-traffic abuse limit.

All other Model Upgrades requirements apply. Every other gateway follows the default check above.

## Audit

- Existing integrations are audited against these checks, not only new ones
- Classify each finding under `rules/review-severity.md`; fixing one outside the current task follows `rules/boy-scout.md` and the owning repository's authorization
- Example failure: inputs of only prompt, schedule type and a script flag, with one-line option texts, made a model-tier picker choose only the cheapest model or "unsure" across 23 real scheduled tasks (jbaruch/nanoclaw#1940)
