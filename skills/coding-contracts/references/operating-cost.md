# Operating Cost

## Scope

- Covers the recurring cost shipped software incurs when it runs: compute, storage, data transfer, paid APIs and model calls, licenses and managed services.
- Includes consumption of a subscription, quota or spend cap, even when the price is fixed. Hitting the limit costs the service.
- Applies to designing, estimating, documenting or reviewing a change that adds, removes or changes a paid resource or its use.
- The cost of building the software is out of scope.

## Know the Cost

- State the recurring cost a change adds or removes in conversation or PR.
- Estimate it as unit price times expected volume per period.
- Take prices from the provider's current published rates or the account's billing data.
- Never price from memory.
- Name the source of each price and volume.
- Mark estimates as estimates.

## Budget and Load

- Each metered provider has a budget per period: a spend cap, a plan limit or an owner-set amount.
- Compare the change's estimate with that budget minus the provider's current load, measured from the provider's usage data or the project's own request log.
- "It fits the cap" is not enough on its own. Show the sum of every consumer fits.
- When the load is unknown, measure it before claiming the change fits.

## Design

- Choose the cheapest design that meets the stated requirement, quality, latency and reliability.
- Bound every cost that grows with use, input or time: retention, retries, polling, fan-out, re-reads, model tier, token budget and autoscaling ceilings.
- For a run a person starts after seeing its maximum size, enforced limits on the number of sessions and on each session's time or turns are a sufficient bound. Such a run needs no model-tier, token or spending cap.
- Spend only when the result will be used. Work whose output nobody will see until later runs later.
- Prefer capacity, free tiers and services the project already pays for.
- A cheaper option that misses the requirement is no saving.
- Name the tradeoff for the owner to decide.

## Unattended Software

- Runtime Signal and Overrun Response apply to unattended software: software that spends on its own schedule or continuously rather than per human request, such as always-on services, schedulers, bots and cron jobs.
- A library or plugin that only ships a client is covered by the signal of the software that runs it.

## Runtime Signal

- Each metered provider of unattended software has one runtime signal: utilization so far in the period, projection to period end at the current pace, the projected run-out date, and the top consumers.
- Alert the owner as soon as the current pace projects running out before the period ends, whatever the utilization, and repeat daily while it does.
- Covers metered providers. Add flat-fee or soft-limited services once they start hitting limits.
- Reuse the project's existing signal. Add a provider to it rather than building another.
- Beyond this signal, add no cost-tracking machinery without an observed cost problem, under `rules/simplicity.md`.

## Overrun Response

- Pace the remaining budget evenly across the remaining period.
- Degrade the lowest-value work first. Software doing more than one kind of metered work states which degrades first. Keep owner-facing and owner-requested work running.
- Never go dark for days, and never treat a hard stop or a higher cap as the fix by itself.
- A cap or quota error stops the current pass and is reported the same day.

## Owner-Accepted Uncapped Spend

Narrow exception for one named resource whose spend the owner explicitly accepted uncapped.

1. The owner's decision is recorded, names the resource, quotes the owner's words accepting no cap, and links to the source.
2. The resource has a daily spend signal: spend so far, a projection to the end of the budget period, the date the budget would run out at the current pace, and the top consumers.
3. The owner configured a monthly budget, and the owner is alerted whenever the projection exceeds it, repeating daily while it does.
4. Abuse bounds against untrusted callers (rate limits, input size, fan-out of unauthenticated or third-party triggers) still apply.

- Then the cost-growth bound in Design and the pacing in Overrun Response are not required for that resource. Runtime Signal is met by conditions 2 and 3.
- Know the Cost and Budget and Load still apply.
- A missing or unquoted decision, a second resource, or a missing signal or alert leaves the rule in force.
- The decision covers only the named resource, and the owner can revoke it.

## Review

- Judge each such change against this contract under `rules/review-severity.md`.
- A reachable path that spends without bound, far beyond the stated load, or past the remaining budget is `[defect]`, unless Owner-Accepted Uncapped Spend covers that resource and all its conditions hold.
- Name its trigger, cost driver and volume.
- Material new recurring cost with no stated estimate, budget comparison or justification is `[policy mismatch]`.
- A metered provider of unattended software with no runtime signal is `[policy mismatch]`.
- Recommend the smallest remedy: a bound, or the missing condition for an owner-accepted resource.
- Unproven savings are `[optional hardening]`.
