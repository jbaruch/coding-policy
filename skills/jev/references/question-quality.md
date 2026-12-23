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

- Questions name the Jev gateway's alias, such as `jev`, under `skills/coding-contracts/references/dependency-management.md` Gateway-Managed Model Carve-Out. The gateway owns the model version behind it.
- The gateway owns its cross-run state: the served version, the last tested version and its request log. It documents their versioned format in its own repository under `rules/stateful-artifacts.md`.
- The gateway keeps two versions: the served one and the last tested one.
- Once a week it reads `/v1/models`. When the newest version is not newer than the last tested one, it does nothing and never retests a version.
- When the newest version is newer, it runs a no-worse check of the served version against it on the 50 most recent logged requests, asking both versions each request. It records the newest version as last tested whatever the result, and switches only when the check passes.
- When TypeSafe drops the served version from `/v1/models`, the gateway moves to the newest version without a check.
- Where the two answers agree, there is nothing to judge. A choice agrees when it picks the same option, and a noul agrees when P(yes) falls on the same side of 0.5.
- The gateway hands each disagreement to a stronger judge model through OneCLI, which says which answer is right for that request.
- The judge is a bounded classification under this reference: a choice of `current`, `new` or `unsure` over the request and its two answers. `unsure` counts as neither a win nor a loss. A TypeSafe judge goes through `jev-client.py`.
- When the judge is unavailable for any disagreement, the check is incomplete. The gateway keeps the served version, leaves the last tested version unchanged and reports the outage, so the next week checks the same newest version.
- Standing approval for the check, the judge and the switch rule: the operator's ruling recorded in jbaruch/coding-policy#997.
- It moves the alias to the new version for every client when the new version wins at least as many disagreements as it loses. Otherwise it stays on the current version and reports the disagreements to the operator.
- The gateway's tests cover this sequence. Serving 1.4, 1.5 appears; 1.4 against 1.5 fails, so 1.4 stays served and 1.5 is last tested. The next week nothing is newer and nothing runs. The week after, 1.6 appears, newer than 1.5, and 1.4 is checked against 1.6. They also cover the move when the served version is dropped.
- The check uses no hand labels or agreement threshold. An upgrade needs no per-question replay or pin and leaves standing approvals in force.

## Audit

- Existing integrations are audited against these checks, not only new ones
- Classify each finding under `rules/review-severity.md`; fixing one outside the current task follows `rules/boy-scout.md` and the owning repository's authorization
- Example failure: inputs of only prompt, schedule type and a script flag, with one-line option texts, made a model-tier picker choose only the cheapest model or "unsure" across 23 real scheduled tasks (jbaruch/nanoclaw#1940)
