# Operating Cost

## Scope

- Covers the recurring cost shipped software incurs when it runs: compute, storage, data transfer, paid APIs and model calls, licenses and managed services.
- Applies to designing, estimating, documenting or reviewing a change that adds, removes or changes a paid resource or its use.
- The cost of building the software is out of scope.

## Know the Cost

- State the recurring cost a change adds or removes in conversation or PR.
- Estimate it as unit price times expected volume per period.
- Take prices from the provider's current published rates or the account's billing data.
- Never price from memory.
- Name the source of each price and volume.
- Mark estimates as estimates.

## Design

- Choose the cheapest design that meets the stated requirement, quality, latency and reliability.
- Bound every cost that grows with use, input or time: retention, retries, polling, fan-out, model tier, token budget and autoscaling ceilings.
- Prefer capacity, free tiers and services the project already pays for.
- A cheaper option that misses the requirement is no saving.
- Name the tradeoff for the owner to decide.
- Add no cost-tracking machinery without an observed cost problem, under `rules/simplicity.md`.

## Review

- Judge each such change against this contract under `rules/review-severity.md`.
- A reachable path that spends without bound, or far beyond the stated load, is `[defect]`.
- Name its trigger, cost driver and volume.
- Material new recurring cost with no stated estimate or justification is `[policy mismatch]`.
- Recommend the smallest bounded remedy.
- Unproven savings are `[optional hardening]`.
