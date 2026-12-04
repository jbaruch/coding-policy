# Context Artifacts

## Scope

- Governs plugin context artifacts in every distribution — rule files, `SKILL.md` files, `README.md`, `CHANGELOG.md`
- Distributed through Tessl: the artifact reaches consumers via `tessl install`, evidenced by a Tessl plugin manifest (`.tessl-plugin/plugin.json` or legacy `tile.json`) or a publish path calling `tessl plugin publish` or `tesslio/patch-version-publish`
- Tessl-bound sections — Plugin Structure, Mandatory Review, Credit-Outage Review Carve-Out, Disagreeing With the Reviewer — bind an artifact distributed through Tessl
- Distribution-independent sections — Artifact Layout, How to Use, Rules Are Prose, Rule Format, Surface Sync, Consistency Check, Post-Edit Rule Audit — bind every plugin artifact, whatever publishes it
- CHANGELOG Hygiene's publish-on-merge, stamp-step and `tesslio/patch-version-publish` bullets are Tessl-bound
- Every other CHANGELOG Hygiene bullet is distribution-independent
- An artifact published through another channel — a GitHub-tag-published ACR package — owes the distribution-independent sections plus `rules/skill-authoring.md`, `rules/testing-standards.md` and `rules/language-diagnostics.md` in full
- It owes `rules/ci-safety.md` too, confirming each publication independently against the channel that carried it, mixed distribution included — see `skills/release/references/release-contract.md` Publication Confirmation

## Artifact Layout

- Skills live in `skills/<name>/SKILL.md`, rules live in `rules/<name>.md`
- Standard directories: `rules/`, `skills/<name>/`
- The plugin's `README.md` is the project's `README.md` — same file. Extend the existing README with rules table, skills table, and installation instructions

## How to Use

- In the README's **How to use** section for plugins distributed through both ACR and Tessl:
  - Lead with ACR installation instructions.
  - Document Tessl only as a legacy fallback when ACR is unavailable to the consumer.
  - If ACR is unavailable to the consumer, suggest migration to ACR to the operator. Do not migrate automatically.
- Remove Tessl registry badges from plugin READMEs in every distribution. No replacement badge is required.

## Plugin Structure

- Every Tessl plugin has a `.tessl-plugin/plugin.json` manifest with `name`, `version`, and `description` — full schema in `rules/skill-authoring.md`
- Use `.tesslignore` to exclude build artifacts and CI files from the published plugin
- Validate structure with `tessl plugin lint` before every publish
- `CHANGELOG.md` and similar repo files show as orphaned in `tessl plugin lint` — lint only tracks manifest-declared paths

## Rules Are Prose

- One concept per rule file — don't combine unrelated concerns
- Compose by reference (`see rules/foo.md`), don't duplicate content across rules — if you want to state the same point in two rules, one states it and the other references it
- Text governing only one skill's workflow lives in that skill's `references/` and is reached from that skill
- A rule that retains a governing obligation keeps a binding pointer to its moved detail
- A moved carve-out follows `rules/context-writing-style.md` Structure
- The coding-policy plugin's own `rules/` total stays within the byte budget `scripts/check-rules-budget.sh` owns (top-of-file constant)

## Rule Format

- H1 title matching the filename concept (e.g., `# Commit Conventions` for `commit-conventions.md`)
- No code blocks unless demonstrating a specific command
- Frontmatter fields, passthrough behavior, and scoping with `applyTo:` — see `rules/rule-frontmatter.md`
- Section count, line budget, prose discipline (what to cut, what to keep, carve-out format) — see `rules/context-writing-style.md`

## Mandatory Review

- Every skill change in a Tessl-distributed plugin must pass `tessl review run --threshold 85` before publish
- Below-threshold scores block the pipeline
- Mixed distribution keeps the gate — a plugin that also ships through another channel still reviews every changed skill before its Tessl publish
- Deleting the Tessl manifest exempts nothing while the content still publishes through Tessl
- Adding another channel's manifest exempts nothing either
- A skill distributed through no Tessl path owes `rules/skill-authoring.md` in full, its repo's CI gates, and its external policy and Claude review — never this command
- CI wiring and the review rubric are binding: read `skills/release/references/skill-review-gate.md` CI Wiring before wiring or changing the review step
- Act on concrete feedback (tighter triggers, extracted reference material, tightened descriptions); re-review until the gate passes
- Credit-outage tolerance is opt-in and narrow — see Credit-Outage Review Carve-Out

## Credit-Outage Review Carve-Out

- Narrow exception for an out-of-credits (403) `tessl review run` failure under the explicit `credit-outage: skip` opt-in
- Applies when `tessl review run` fails with the out-of-credits signature; never a below-threshold score
- Preconditions are binding: read `skills/release/references/skill-review-gate.md` Credit-Outage Review Carve-Out before relying on it
- Every skill reviewed clean, and every non-credit failure, still blocks or passes exactly as Mandatory Review prescribes

## Disagreeing With the Reviewer

- Never lower `--threshold 85` to make a failing skill pass. Bypassing CI by other means (local publish, `[skip ci]`, disabling the review step) is forbidden under `rules/ci-safety.md`
- When you disagree with the reviewer's conclusions, run the fix loop per `skills/release/references/skill-review-gate.md` Fix Loop, a binding read before invoking it
- Shipping the fix loop's output verbatim is forbidden even when the score improved

## Surface Sync

When you add, remove, or rename a rule or skill, update **all** of these:

- The plugin manifest, `.tessl-plugin/plugin.json` for a Tessl plugin — add/remove the rule path in `rules` or the skill path in `skills`
- CI workflow — no edit needed when the canonical changed-skills loop is in use (it picks new/removed paths up automatically via `git diff`); for bespoke workflows, confirm the path glob covers the added skill or excludes the removed one
- `README.md` — update the rules table and/or skills table

## CHANGELOG Hygiene

- Every merge publishes a version (publish-on-merge, e.g. via `tesslio/patch-version-publish`), except this repository's bookkeeping-only changes filtered by `publish.yml`; deliberate releases follow `skills/release/references/PUBLICATION.md` Deliberate manifest-only release
- The PR title (`rules/commit-conventions.md`) is the changelog line
- The PR description carries motivation and detail, per `rules/context-writing-style.md`
- No `Unreleased` section — the heading is forbidden
- `tesslio/patch-version-publish` does NOT stamp `CHANGELOG.md` (it only bumps the manifest version and publishes)
- This repository stamps through `.github/actions/smart-publish` with `mode: auto-bump` and `stamp-changelog: true`; consumers use reusable `.github/actions/stamp-changelog` (`stamp-changelog: true` on `publish-plugin.yml`, or `uses: jbaruch/coding-policy/.github/actions/stamp-changelog@<ref>` before publish)
- The stamp step writes `## <version> — <date>` and one `- <PR title> (#N)` line per PR merged since the last publish
- Un-headed `### ` blocks an older PR left at the top get the heading instead
- Without a stamp step, the merged PR list is the changelog

## Consistency Check

After modifying rules, audit for cross-rule alignment:

- No duplicated bullets across rules — if two rules say the same thing, one should reference the other
- Don't duplicate long command literals or contract statements between rules and skills
- Rules state the behavior
- A script's interface contract lives in its header or a skill reference, never in a rule
- Skills (or their scripts) carry the executable form per `rules/script-delegation.md`
- New rules don't contradict existing ones
- Skills follow the conventions their own rules prescribe
- Documentation tables match the plugin manifest's entries, `.tessl-plugin/plugin.json` for a Tessl plugin

## Post-Edit Rule Audit

After editing a rule, audit its repository against each obligation the edit adds or changes.

- Check the edited rule itself and every repository surface governed by the changed obligation.
- Fix drift introduced by the edit in the same PR.
- Handle independently substantiated pre-existing findings under `rules/boy-scout.md` and `rules/review-severity.md`.
