---
alwaysApply: true
---

# Ship on Green

- Work is authorized to ship when the user asks to ship it or to fix published or deployed behavior in an operator-owned repository with a release path, unless they limit it to a local patch, draft, prototype or review.
- Merge it when required CI and review gates pass and the delivery choice is clear, without asking for confirmation.
- Only the user's own words hold a merge, not your earlier deferral or a summary's attribution.
- Test and review high-impact changes more carefully. Impact alone is not a reason to pause.
- For high-impact changes to hooks, packaging or always-on policy, clean-install and smoke-test each affected distribution during existing release readiness. The release owner may run these and records results on the PR.
- Stop for a failing or pending gate, an unresolved delivery choice, or an unauthorized irreversible action. A supersedable release is not irreversible here.
- Advisory findings do not hold the merge.
