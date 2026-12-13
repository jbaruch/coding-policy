# Jev Question Quality

The binding checks for every bounded-classifier question (`rules/script-delegation.md` Bounded Classification). Writers meet them before a question ships; reviewers check them on every new or changed question, input, option set, fallback and threshold, and audit existing integrations against them.

- A question written or reviewed only "as written" does not meet them

## Inputs

- Inputs carry the evidence a person would decide from
- Resolve references, e.g., a `Skill(...)` call to that skill's description
- Include the tools or actions involved, the full text up to a stated bound, the surrounding conversation or thread, and owner context where relevant
- A thin snippet (author and text, title and location, source and notice, a prompt excerpt) fails this check

## Option Descriptions

- Each option states a real criterion: the work it fits, observable signals, 2–3 concrete examples and explicit exclusions
- A one-line label fails this check

## Option Set

- One choice question covers the real decision space, never chained yes/no questions or a collapsed subset
- Keep distinct outcomes distinct, e.g., "no request", "can't tell" and "answered"
- Offer every allowed answer, e.g., every model a tier picker may select

## Unsure and Unavailable

- An explicit "unsure" option names which reasoning round it enters (`skills/coding-contracts/references/script-delegation.md` Bounded Classification): the reasoning model, the main agent or the operator
- Low-confidence and invalid answers take the same route, recorded, never silently defaulted
- An unavailable classifier has a defined, recorded fallback that is never silent and never drops work
- That fallback is the reasoning route, except under Cost-Tier Outage Default in `skills/coding-contracts/references/script-delegation.md`
- Never cache an outage verdict as a real answer

## Cutoffs

- Fix option descriptions and inputs before moving a cutoff, and never tune a cutoff to manufacture picks
- Document each cutoff's rationale beside its constant

## Replay and Audit

- Before a changed question goes live, replay the old and new versions on recorded real cases and review every flipped answer
- Existing integrations are audited against these checks, not only new ones
- Classify each finding under `rules/review-severity.md`; fixing one outside the current task follows `rules/boy-scout.md` and the owning repository's authorization
- Example failure: inputs of only prompt, schedule type and a script flag, with one-line option texts, made a model-tier picker choose only the cheapest model or "unsure" across 23 real scheduled tasks (jbaruch/nanoclaw#1940)
