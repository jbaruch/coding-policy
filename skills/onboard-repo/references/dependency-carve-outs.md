# Dependency Management Carve-Outs

The full preconditions and authority-of-record detail of each `rules/dependency-management.md` carve-out, moved out of the always-loaded rule (#642). They bind as rule content: the rule keeps each carve-out's trigger line and requires reading its section here before relying on it. Each section carries only the moved detail; the trigger, applies-when and reset lines stay in the rule.

## Runtime-Managed Manifest Carve-Out

- The manifest may use a floating-but-explicit specifier (e.g., `"version": "latest"`) and skip the lock file
- Preconditions (each covered manifest, all required):
  1. Project policy or dependency documentation names the carve-out and every covered manifest

### Authority of Record — consumer `tessl.json`

- Covered manifest: the fleet's consumer `tessl.json`
- tessl writes its resolved state into the gitignored `.tessl/`
- `jbaruch/*`-owned dependencies use the `latest` specifier
- Deterministic check: the plugin-shipped `skills/release/hooks/check-tessl-latest.sh` `SessionStart` hook, which flags any `jbaruch/*` dependency not at `latest`
- `skills/onboard-repo` sets `latest` and gitignores `.tessl/` at onboarding
- Third-party dependencies (`tessl-labs/*`, `tessl/npm-*`, `finsi/*`) pin normally and stay out of the `latest` check
- Renewal mechanism for those pins: the same hook runs `tessl update --yes` each session whenever `tessl.json` exists
- The hook reports each third-party pin the update changed and a rewritten `tessl.json`, whose diff gets its own commit

### Authority of Record — consumer `agents.yaml`

- Covered manifest: the fleet's consumer ACR `agents.yaml` whose top-level `freshness` is `install` or absent (ACR's default, jbaruch/agentic-context-registry#388)
- ACR's own lockfile rule decides, keyed by that policy (jbaruch/agentic-context-registry#382):
  - `freshness: install` or no value: `.agents/registry.lock` is runtime state every session rewrites. Commit neither it nor purely generated native files
  - `freshness: outdated` or `none`: the carve-out does not apply. The lock is the reviewed pin and is committed under Pinning
  - `track_realized: true`, under any policy: the carve-out does not apply. The lock is committed
- ACR (0.15.0 or later) writes the ignore rule itself, as its lock-policy block in `.agents/.gitignore`; run `acr init` to apply it to an existing project, and commit `.agents/.gitignore`. Do not hand-write a rule for the lock
- `github:jbaruch/*` dependencies use `requested: latest` under every freshness policy; outside `install` the committed lock pins what `latest` resolved to
- Deterministic check: the plugin-shipped `skills/release/hooks/check-acr-latest.sh` `SessionStart` hook
- The hook runs `acr update`, then `acr realize`, each session whenever `agents.yaml` exists
- The hook flags any `github:jbaruch/*` dependency not at `latest`
- Under `install` or no value without `track_realized: true`, the hook refuses to update while the lock is tracked or not ignored
- The hook refuses to update when `track_realized` holds a value it cannot read as true or false
- Under any other policy, the hook is the lock's renewal mechanism and reports changed committed files, whose diff gets its own commit
- Dependencies from other owners pin normally and stay out of scope

## Adversarial-Freshness Dependency Carve-Out

- A pin degrades the capability rather than stabilizing it: the pin's renewal cadence competes with the adversary's release cadence, and staleness surfaces as silent capability loss, never as a build break
- The covered reference MAY use a floating specifier (e.g., a `:latest` container tag)
- The exemption reaches that reference alone — never the project's lock file, and never a sibling dependency in the same manifest
- Preconditions (each covered reference, all required):
  1. The project documents every covered reference, the adversary being tracked, and why a pin degrades rather than stabilizes
- "The upstream releases often" does NOT qualify. See Freshness
- "Pinning is inconvenient" does NOT qualify
- A dependency whose consumed surface is a versioned API does NOT qualify in an adversarial domain

## First-Party Co-Shipped Dependency Carve-Out

- The install reference resolves to the dependency's current default branch on every consumer deploy
- The exemption reaches that reference alone — never the project's lock file, and never a sibling dependency in the same manifest
- Preconditions (each covered reference, all required):
  1. Project documentation names every covered reference, who owns both sides, and what stands in for the version-bump review
  2. The dependency's default branch is CI-gated: CI runs its test suite on every merge to the default branch
  3. Consumer rebuilds refetch the reference on every deploy
- "We wrote it" alone does NOT qualify — a dependency with its own release train still pins
- "The bump PRs are noise" does NOT qualify. See Freshness
- A consumed surface the owner does not control end-to-end does NOT qualify

## OS-Package Runtime Carve-Out

- The consumed surface is a command-line invocation or a distro-managed ABI, not a semver-governed source API the project compiles or imports against
- The covered install MAY omit the version specifier
- The exemption reaches the named packages alone — never a language package manager in the same image (`pip`, `npm`, `gem`), which pins normally
- Preconditions (each covered image, all required):
  1. Project documentation names every covered image, the exact package set, and the rebuild cadence that stands in for a pin
  2. The image's base is pinned to a specific tag or digest and scanner-tracked
  3. The image is rebuilt on a stated recurring cadence
- "Pinning apt is annoying" does NOT qualify — the archive-retention failure mode is the test, and a distro that serves historical versions does not meet it
- A language-ecosystem dependency does NOT qualify, whatever installs it

## Same-Repo Reusable-Workflow Action Carve-Out

- The self-reference MAY track the hosting repo's default branch (`@main`) instead of a pin
- Preconditions (all required):
  1. The referenced action lives in the same repository as the reusable workflow
  2. Workflow and action move together on the default branch
  3. The external caller's WORKFLOW ref follows the Pinning contract in `skills/coding-contracts/references/dependency-management.md`

## Gateway-Managed Model Carve-Out

- A bounded classification MAY name a Jev gateway alias in place of a pinned model version
- Preconditions (all required):
  1. The gateway changes the version behind the alias only through the upgrade check its repository documents under `skills/jev/references/question-quality.md` Model Upgrades; that check is the alias's renewal mechanism
  2. That documentation exists before any caller relies on the alias, including the judge's approved question and the state's schema of record
  3. The gateway records the version it serves at each point, so an answer can be traced to its model version
  4. The caller reaches the gateway through `JEV_ENDPOINT` set by its host or launcher (`skills/jev/references/client-contract.md`)
- A caller that sends to the public TypeSafe endpoint does NOT qualify; it pins a model version

## Reviewer Model Carve-Out

- A CI review lane MAY run the newest model of one line in place of a pinned model version
- Preconditions (all required):
  1. The provider picks the version: its CLI's own alias, or the highest listed version of the line in its CLI's model catalog
  2. The line itself is fixed in the repository; moving to another line is a reviewed change
  3. Every posted review names the exact model that ran
  4. The lane fails without a verdict when it cannot resolve a model; it never falls back to another line
