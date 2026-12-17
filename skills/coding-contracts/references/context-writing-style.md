# Context Writing Style

## Scope

- Applies to auto-loaded artifacts: rules declared in the plugin manifest, `SKILL.md` on skill invocation, READMEs on plugin fetch.
- Files an agent opens only after following a pointer, such as `skills/<name>/references/**`, are out of scope.
- PR descriptions are out of scope. They carry the motivation, incidents and examples cut from rules, at whatever length that needs.

## Guidelines

- Keep loaded text short: the directive and its binding conditions.
- Move rationale, incidents and worked examples to the PR description or a reference.
- Keep file paths, commands, flags, versions, error codes and constraint words such as required or forbidden.
- One directive per bullet, in plain active sentences.
- Keep each rule to one concept and a few sections.
- Wording and length are judgment, not checks. Style findings are advisory under `rules/review-severity.md`. Lost binding content or a broken carve-out is not.

## Carve-outs

- Lead with "Narrow exception for X.", then numbered preconditions, then a one-line reset stating every other case follows the rule.
- Keep preconditions in full, in the rule or in the reference its pointer names.
- A rule whose preconditions moved to a reference keeps its trigger ("Narrow exception for X." plus one applies-when line), the pointer `Preconditions are binding: read <path> <Section> before relying on it`, and its reset.
- A Required Read section never restates `rules/required-read.md`.

## Moving a Contract to a Reference

A rule may route its complete single-concept contract to a co-shipped skill reference and keep only a short router. The router must:

1. Preserve the rule's applicability and affected-action trigger.
2. Require the full reference before every affected action, including reliance on an exception.
3. Preserve applicable obligations not removed or changed by the authorized amendment.
4. Keep unconditional role, authorization and security boundaries in the startup rules.
5. Gate the reference through a Required Read section that `rules/required-read.md` governs.
6. Package references required by each distribution's shipped contract.
7. Retain trust-boundary review coverage.
8. For changes affecting activation, reference loading or packaging, verify complete contract retention and the required native reference read in installed-session acceptance.

## Consult the Archive

- The PRs that changed a rule are its archive for motivation, incidents and worked examples. Find them with `git log` on the rule file or the `(#N)` on `CHANGELOG.md` lines. Older `CHANGELOG.md` entries carry the archive from before PR titles replaced entries.
- Read each plugin's archive when a rule spans plugins.
- Pull the archive when judging an edge case, debugging an unexpected directive or auditing whether a rule still describes current reality.
- Missing rationale in a rule body does not make the rule incomplete.
