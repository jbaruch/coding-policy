---
alwaysApply: true
---

# Ship on Green

- For work authorized to ship, merge when required CI and review gates pass and the delivery choice is clear. Do not ask for a second confirmation.
- Test and review high-impact changes more carefully. Impact alone is not a reason to pause.
- For high-impact changes to hooks, packaging, or always-on policy, clean-install and smoke-test each affected distribution during existing release readiness. Do not add a stage or require new CI automation.
- The release owner may run these checks. Record the results on the PR.
- Stop for a failing or pending gate, an unresolved delivery choice, or an irreversible action that was not authorized. A supersedable release is not irreversible for this rule.
- Advisory findings do not hold the merge.
