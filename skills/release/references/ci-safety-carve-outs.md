# CI Safety Carve-Outs

The full preconditions of each `rules/ci-safety.md` carve-out, moved out of the always-loaded rule (#642). They bind as rule content: the rule keeps each carve-out's trigger line and requires reading its section here before relying on it. Each section carries only the moved detail; the trigger, applies-when and reset lines stay in the rule.

## Superseded-Bot-Review Dismissal Carve-Out

- Narrow exception for dismissing superseded legacy bot review gates.
- coding-policy and consumer policy Apps approve natively; their ordinary change requests are never dismissed by this carve-out.
- Preconditions (all required):
  1. Run `skills/release/dismiss-stale-reviews.sh` with its existing owner, repository and PR arguments. No hand dismissal is authorized.
  2. The request belongs to a legacy bot on the script's `GATING_BOTS` allowlist, never a human or an approving App. On `jbaruch/coding-policy`, only the legacy workflow identity is eligible for ordinary dismissal; external callers retain the existing same-bot contract.
  3. The same bot posted a later all-clear under the script's decision contract, or the coding-policy identity migration below applies. A dismissal or pending review is never an all-clear.
- Identity migration applies only to an OPEN PR in `jbaruch/coding-policy` whose latest `github-actions[bot]` review requests changes. The latest `coding-policy-fleet-reviewer[bot]` review must be APPROVED on the current PR head and submitted later than that legacy review. Only the legacy identity's requests may be dismissed; an App comment, dismissal, older-head approval or quality approval cannot authorize migration.
- The helper preserves its argument, JSON output, exit-code and API-failure contracts for declared external callers. Decision predicates and identity lists live in its header.
- After migration, use native App approvals for ordinary re-reviews. Retain the helper for open legacy gates and external callers.
- Every other change request still gates until resolved through review.

## Publish-Pipeline Loop-Prevention Carve-Out

- Applies when that commit would otherwise re-trigger the same publish workflow (infinite publish loop)
- Preconditions (all required):
  1. Commit is authored by the CI bot inside the publish workflow — never a human- or agent-authored PR commit
  2. Sole purpose is the workflow's own release bookkeeping — manifest version bump, CHANGELOG version stamp — carrying no source or test changes that need CI validation
  3. No CI-skip marker is added
  4. Prevent recursion through the publish trigger or the push credential's native event suppression
  5. Never suppress failing tests
  6. Never bypass a merge gate
  7. Limit a publish-only paths filter to the bookkeeping paths
  8. Retain `workflow_dispatch` for a deliberate release changing only the filtered paths
  9. Keep other workflows eligible on a path-filtered bookkeeping push
- In this repository, `.github/workflows/publish.yml` owns the ignored path set. Auto-bump, the deploy-key push, the exact-main-ref guard and source-bound publication confirmation remain required
- Every other protected-branch write follows Protected Branches
