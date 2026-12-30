# jbaruch/coding-policy

Coding Policy is a context plugin for Baruch’s AI agents. It gives them a small, language-agnostic set of
engineering rules and a repeatable way to release changes. The rules cover
commits, tests, errors, dependencies, file hygiene, CI, secrets, and formatting.

Keep shared rules focused on decisions that apply across repositories. Put
release and onboarding steps in their on-demand skills, and leave
repository-specific conventions in the repository that owns them. Add automation
when it prevents a concrete failure that instructions or the platform cannot
already handle.

See [CHANGELOG.md](CHANGELOG.md) for version history.

## How to use

Install with ACR 0.22.0 or later.

```sh
acr install github:jbaruch/coding-policy@latest
acr realize
```

If ACR is unavailable in your project, use Tessl as a legacy fallback. Ask your
project operator to plan a migration to ACR. These instructions do not migrate
existing installations automatically.

```sh
tessl install jbaruch/coding-policy
```

## Contributor setup

Install Python 3.11+ and Go 1.24.11+. In an isolated Python environment, install
[pre-commit](https://pre-commit.com/) at the pinned revision below (v4.7.0), then
run these commands from this repository's clone:

```sh
python3 -m pip install 'git+https://github.com/pre-commit/pre-commit@65bb884a567e8be6adc51e8bfbcf26f708eb35a2'
pre-commit install --install-hooks
pre-commit run gitleaks
```

The repository-local hook uses [Gitleaks](https://github.com/gitleaks/gitleaks)
to scan staged changes, redact matches in its output and block matching commits.
Run setup in each clone before committing. These commands change no global hooks
or Git configuration. Renovate renews the frozen Gitleaks revision in
`.pre-commit-config.yaml`; manual updates use `pre-commit autoupdate --freeze`.
Maintainers review pre-commit's installation pin monthly and re-pin its release
commit above in a dedicated dependency change.

After editing `.github/renovate.json`, run this command from the repository root.

```sh
npx --yes --package=renovate@45.11.2 -- renovate-config-validator --strict --no-global .github/renovate.json
```

Maintainers check the validator pin against [Renovate releases](https://github.com/renovatebot/renovate/releases)
monthly and update it in a dedicated dependency change when a newer stable release is available.

`--no-global` checks the file as repository configuration. `--strict` makes the
check fail if the file needs migration. The
[`dependencyDashboard.autoclose`](https://docs.renovatebot.com/configuration-options/#dependencydashboardautoclose)
setting lets Renovate close the dashboard issue when no updates remain.

## What's Included

Compact rules keep startup boundaries and point to the relevant
[coding contracts](skills/coding-contracts/SKILL.md) before each affected action.
References load through explicit reads; conditional frontmatter does not reduce
Tessl imports. Combined native-session acceptance lives in
[the acceptance record](docs/installed-context-acceptance.md).

| Category | Rule | Summary |
|----------|------|---------|
| Git | [commit-conventions](rules/commit-conventions.md) | Imperative mood, one change per commit, PR hygiene |
| Git | [sync-before-work](rules/sync-before-work.md) | Fetch and branch from the fresh remote default |
| Policy | [required-read](rules/required-read.md) | Read the named sections or entire reference explicitly in its owning plugin. Missing content stops the affected action. |
| Testing | [testing-standards](rules/testing-standards.md) | Outcome-based, deterministic, no binary fixtures, merit bar, mutation-proven deletions |
| Errors | [error-handling](rules/error-handling.md) | Specific exceptions (with outer-boundary process-contract carve-out), actionable messages, structured logging |
| Deps | [dependency-management](rules/dependency-management.md) | Stdlib-first, pinned versions kept fresh via a renewal mechanism, lock files |
| Files | [file-hygiene](rules/file-hygiene.md) | Proper .gitignore, no generated files committed |
| CI | [ci-safety](rules/ci-safety.md) | Never skip tests, never modify CI without asking |
| Secrets | [no-secrets](rules/no-secrets.md) | No credentials in code, env vars or secrets manager |
| Style | [code-formatting](rules/code-formatting.md) | Use project's formatter, don't mix style with logic |
| Types | [language-diagnostics](rules/language-diagnostics.md) | Enable the project's language server; its findings are non-dismissible without cause; gate the headless checker in CI at zero findings |
| Authoring | [context-artifacts](rules/context-artifacts.md) | Plugin structure, rule format, review iteration, surface sync, consistency checks |
| Authoring | [context-writing-style](rules/context-writing-style.md) | Guidelines for compact rules, skills and READMEs, carve-out format, and moving contracts to references. Style findings are advisory |
| Authoring | [rule-frontmatter](rules/rule-frontmatter.md) | Frontmatter conventions for rule files — passthrough, tiered host filtering of conditional rules, when to path-scope |
| Authoring | [skill-authoring](rules/skill-authoring.md) | SKILL.md structure, step numbering, typed calls, plugin.json reference |
| Authoring | [script-delegation](rules/script-delegation.md) | Deterministic → script, fixed answers read by meaning → bounded classification, everything else → LLM. Standing operator approval permits direct routing within recorded question, model, score and action bounds. Script stdout carve-outs for paths, versions and wrapped commands |
| Authoring | [script-as-black-box](rules/script-as-black-box.md) | Skills reference the script's contract (inputs/outputs/exit codes), not its internal logic — thresholds and predicates live in the script |
| Authoring | [stateful-artifacts](rules/stateful-artifacts.md) | Cross-invocation state: schema, owning skill/runtime/service, schema_version, reader contracts and migrations; runtime-owned tables use their migration schema |
| Review | [reviewer-feedback-reading](rules/reviewer-feedback-reading.md) | Read all original review bodies and inline comments before disposing of feedback or merging. |
| Review | [review-severity](rules/review-severity.md) | Require a supported path or binding contract for blockers about claimed states. Verify findings independently before acting. |
| Design and review | [simplicity](rules/simplicity.md) | KISS and YAGNI — build only what today's problem needs; overengineering is forbidden, and machinery without a current caller or observed failure is a review finding; calibrate reviewers with matched inputs and useful outcomes |
| Design and review | [operating-cost](rules/operating-cost.md) | Price the recurring cost shipped software adds from current rates, choose the cheapest design that meets the requirement, bound use-scaled spend unless the owner explicitly accepted uncapped spend for a named resource with a daily signal and budget alert; other unbounded spend is a review finding. Full contract in `skills/coding-contracts/references/operating-cost.md` |
| Concurrency | [agent-worktree-isolation](rules/agent-worktree-isolation.md) | Mandatory git worktrees for concurrent agent work; main-checkout ownership; cleanup; read-only exception |
| Discipline | [boy-scout](rules/boy-scout.md) | Fix coherent in-scope defects; record unrelated blocking risks once; advisories and maintenance create no delivery obligation |
| Scope | [external-repo-contributions](rules/external-repo-contributions.md) | Default deny on issues, PRs, comments, reactions, and discussions in repos the operator does not own; explicit permission required per repo and action type |
| Communication | [response-clarity](rules/response-clarity.md) | Lead with the answer or action. Give verifiable outcomes and plain errors. Confirm destructive actions. |
| Discipline | [ship-on-green](rules/ship-on-green.md) | Merge authorized work once required gates pass, without asking twice. |
| Docs | [documentation](rules/documentation.md) | Keep docs and comments current, concise and readable; comments only instruct or clarify; wording is advisory in review |
| Automation | [hook-action-reporting](rules/hook-action-reporting.md) | Summarize actionable startup findings and leave reported work alone without authorization. |

## Skills

| Skill | Description |
|-------|-------------|
| [coding-contracts](skills/coding-contracts/SKILL.md) | Binding policy detail loaded before the action named by each rule router; ordinary startup loads the compact boundaries. |
| [jev](skills/jev/SKILL.md) | Write, call and change a bounded classification on TypeSafe System One (Jev): the question-quality checks, the standard `jev-client.py` every Python classifier uses, with `route` applying the approved answer-to-action routing, `JEV_ENDPOINT` for a local Jev gateway that owns model upgrades behind its alias, and the optional `jev-replay.py` to list flips between an old and a new question on recorded cases. |
| [release](skills/release/SKILL.md) | PR creation or explicit source-verified existing-PR resumption, Codex policy review + Claude code-quality review, merge + publication confirmation and cleanup |
| [onboard-repo](skills/onboard-repo/SKILL.md) | Bootstrap a consumer repo onto coding-policy, then open a PR. Scaffolds the fleet reviewer (`.github/fleet-review-enabled` marker, a thin `.github/workflows/review-trigger.yml` that fires immediate Codex policy and Claude quality reviews in `coding-policy`); pins `jbaruch/*` tessl deps to `latest` (third-party pins left as-is); and adds the tessl-generated-artifacts `.gitignore` block (keeping `AGENTS.md`/`CLAUDE.md`/`GEMINI.md` committed). The `coding-policy-fleet-reviewer` GitHub App reviews policy with Codex; the separate `jbaruch-claude-reviewer` App reviews code quality with Claude; both subscription credentials live only in `coding-policy`; the consumer sets one `FLEET_DISPATCH_TOKEN` PAT. Supports `--override` for in-place upgrades. |
| [adopt-fork-pr](skills/adopt-fork-pr/SKILL.md) | Classify a PR by number. Same-repo PRs pass through to the reviewer; fork PRs get adopted into the base repo as a same-repo PR, preserving the contributor's commits. |
| [migrate-to-plugin](skills/migrate-to-plugin/SKILL.md) | Migrate a legacy `tile.json` plugin to the `.tessl-plugin/plugin.json` form: runs `tessl plugin migrate`, renames `.tileignore`, removes the obsolete `tile.json`, re-lints, then reconciles residual "tile" wording to "plugin" while preserving contract surfaces. |

On-demand [review calibration](skills/coding-contracts/references/review-calibration.md) compares a small fixed PR sample with the same role, instructions and source packet for both models. Assess useful defects, unsupported blockers, unnecessary work and observed rounds. The ordinary Codex-policy and Claude-quality lanes have different contexts and do not establish a matched model comparison.

The fleet policy reviewer loads the latest published ACR release of Coding Policy. It selects additional GitHub packages from the captured target commit's root `agents.yaml`. Use an exact release tag or commit, or `latest` for a first-party package. The reviewer validates an authored `agent-plugin.yaml` at the captured PR head.

For legacy Tessl dependencies, fleet consumers can commit `.github/fleet-review-manifests` with one repository-relative manifest path per line, such as `tessl-workspace/tessl.json`. Blank lines and comments beginning with `#` are allowed. The policy reviewer reads the list and manifests from the captured PR target commit. An absent or blank/comment-only list uses only the root `tessl.json` for Tessl. First-party (`jbaruch/`) plugins may use `latest` in extra manifests; third-party plugins declare exact registry versions. Missing or invalid optional manifests and unavailable optional installs appear in the review summary while review continues with the available rules.

A structurally valid `jbaruch/nanoclaw-core` declaration with a `version` and no `source` in a trusted Tessl manifest enrolls Core. The reviewer installs the declared version: `latest` resolves to the registry's current release at review time, and an exact version installs that release. Any other declared version falls back to the reviewer's pinned Core. The review prompt and run log name the installed version and where it came from. If the reviewer cannot materialize enrolled Core, it stops before review.

### Required ACR publishing check

Coding Policy runs offline `acr lint` in its required `acr-manifest` job. For a fleet publisher, add the bare repository name to the central Actions variable `ACR_LINT_REPOS` (a JSON array). For same-repository PRs to main, the existing fleet quality dispatch also starts the ACR workflow on Coding Policy’s main branch. The fleet App needs Contents read, Pull requests read and Commit statuses write on the enrolled repository. After its first status appears, require `acr/lint` from that App in the publishing branch’s ruleset. Require branches to be up to date before merging and publish the protected main commit.

Scoring defaults off. Keep it off until the shared subscription’s period budget, current load and pacing leave capacity for ACR. The per-head limit alone cannot establish that capacity. Then set the repository’s maximum changed skills per head in `ACR_SCORE_LIMITS` (a JSON object). Require `acr/skill-review` from the same App in place of `acr/lint`. The combined status runs lint first, then uses ACR v0.25.0 rubric v5 once per changed or newly published skill. Every dimension must score at least 3. A confirmed lint defect or low score holds the head until the source changes. After an interruption or runner error, explicitly rerunning the workflow can spend the batch again. Use a same-repository branch for changes that require paid scoring.

### Historical central fleet publication

The central publisher is retired. The [historical publication contract](skills/release/references/fleet-publication.md) retains source-bound resolver, archive, proof and confirmation readers for existing releases. The finalizer archives previously admitted runs and supports explicit later source proof without publication or consumer writes. New releases use each consumer's reviewed publication workflow; the [reusable publisher](docs/fleet-publish-setup.md) remains available.

## Hooks

The release skill owns the hooks.

| Hook | Event | Description |
| ---- | ----- | ----------- |
| [session-start](skills/release/hooks/session-start.sh) | SessionStart (native: Claude Code + Codex; portable: other agents) | The plugin's only SessionStart entry. Native for Claude Code and Codex, so it keeps the session's environment; the portable entry serves other agents and exits under a native one, so each session runs it once. Runs the five hooks below in order (`check-acr-latest` before `check-tessl-latest`, so a renewed `tessl.json` pin does not block the ACR update's clean-tree gate) and merges their statuses into one payload. Natively, the same text also goes to the user as a `systemMessage`, so a skipped update is visible without the agent relaying it. A failed hook is reported as its own status line. Never blocks. |
| [check-git-sync](skills/release/hooks/check-git-sync.sh) | SessionStart (via session-start) | Fetches origin every session and fast-forwards a local default branch strictly behind `origin/<default>`; git refuses a non-fast-forward or an overwrite of local changes, and the refusal is reported. Repo hooks do not run. A diverged branch is reported only. Never blocks. |
| [check-tessl-latest](skills/release/hooks/check-tessl-latest.sh) | SessionStart (via session-start) | Runs `tessl update --yes` in every session where `tessl.json` exists, whatever it declares, renewing third-party pins. Reports every `jbaruch/*` dependency's version, flagging one pinned instead of `latest` (`rules/dependency-management.md`), each third-party pin the update changed, and a rewritten `tessl.json` whose diff needs its own commit. Never blocks. |
| [check-tessl-block](skills/release/hooks/check-tessl-block.sh) | SessionStart (via session-start) | Runs `skills/onboard-repo/tessl-hygiene.sh --check` and reports a stale or malformed coding-policy Tessl block in `.gitignore`, with the command that refreshes it, so repos onboarded earlier get the block's updates. Never edits `.gitignore`: the main checkout's owner applies the refresh through a pull request. Silent for a current block or a repo never onboarded. Never blocks. |
| [check-acr-latest](skills/release/hooks/check-acr-latest.sh) | SessionStart (via session-start) | In a project with `agents.yaml`, runs `acr update` once the checkout is freshly fetched, contains origin's default branch, and has a clean tree: moves every eligible ACR dependency (each declared `latest`, `tessl:` sources included) forward, runs `acr realize` after every successful update, and reports each `SOURCE OLD -> NEW` row with any realize output other than "already current". Not throttled. An unsafe checkout gets a "not updated" status naming why, and nothing changes. Pinned tags and commits never move; `agents.yaml` is not rewritten. An `acr` older than `ACR_MIN_VERSION` (top of the script) is reported, not run. It names `github:jbaruch/*` dependencies not at `latest`. The `freshness` policy in `agents.yaml` picks the lockfile rule (`rules/dependency-management.md` Runtime-Managed Manifest Carve-Out, jbaruch/agentic-context-registry#382): under `install`, or with no value since that is ACR's default, the hook refuses to update while `.agents/registry.lock` is committed or not ignored, unless `track_realized: true` is set; under `outdated` or `none`, or with `track_realized: true` under any policy, the lock is committed, and committed files the update changed are reported for their own commit. Silent without `agents.yaml`. Never blocks. |
| [check-leftover-worktrees](skills/release/hooks/check-leftover-worktrees.sh) | SessionStart (via session-start) | Cleans the session's own repository through its owner script, `skills/release/lib/prune-worktrees.sh`. Idle clean worktrees origin holds and local branches origin holds or merged go silently, including squash and rebase merges proven by `skills/release/landed-proof.py`. GitHub's delete-branch-on-merge setting handles merged PR branches on origin. Idle worktrees whose commits landed but which hold uncommitted work are backed up by `skills/release/worktree-backup.py` first, then removed, and named in one line with the `list` and `restore` commands. Lists only what the operator must decide: idle unpushed worktrees (and dirty ones holding unpushed commits), worktrees too large to back up, worktrees kept for review (an operation in progress, credential-named files, cloud-synced storage) and unpushed local branches. `skills/release/worktree-explain.py` names the owner of every entry in the worktree root. A failed, timed-out or tool-less check is one "could not check" line. Runs under `skills/release/lib/bounded-run.sh` and never blocks. |
| [session-end-cleanup](skills/release/hooks/session-end-cleanup.py) | SessionEnd (Claude Code + Codex), sessionEnd (Cursor) | Removes the ending session's opt-in `.coding-policy-disposable` scratchpad folder. See [file-hygiene](rules/file-hygiene.md) and the script's docstring for the cleanup contract. |
| [worktree-closeout](skills/release/hooks/worktree-closeout.py) | SessionEnd (Claude Code + Codex), sessionEnd (Cursor), through the same native hook | When the session ends inside a linked worktree without `.factory-input`, starts a detached closeout and returns at once. The closeout waits for the session to let go, then judges only that worktree with `prune-worktrees.sh --only`, with the idle window waived and every other safeguard kept. It logs to `~/.worktree-backups/closeout.log`. Antigravity has no session-end event, so there the session-start cleanup is the only one. |
| [merge-guard](skills/release/hooks/merge-guard.py) | PreToolUse (ACR: every supported agent; Tessl native: Claude Code + Codex) | Denies a shell command that runs `gh pr merge` or `gh api .../pulls/N/merge` and tells the agent to resume the release skill and merge with `skills/release/merge-pr.sh`, which re-checks the issue declaration and the review and CI gates, and refuses when the head or the feedback changed since the agent's Step 5 read. Matches command text, so it catches a forgotten skill, not deliberate evasion. Allows unreadable input. |

## Philosophy

- **Language-agnostic code rules.** The code quality rules (commits through formatting) apply to Python, TypeScript, Go, Rust, Java — any language. No framework-specific assumptions.
- **Context authoring rules.** These apply when working on plugin artifacts. Channel-specific requirements apply only to the channel in use.
- **One concern per rule.** Each file covers one topic. Easy to read, easy to reference, easy to override if a project needs an exception.
- **Opinionated but practical.** These rules reflect real patterns found across 17+ repositories and the Tessl plugin authoring workflow. They solve problems that actually come up when agents write and ship code.
- **Scoped by intent, filtered cheapest first.** Universal rules are `alwaysApply: true`. Rules whose prescriptions only fire in specific files or actions are `alwaysApply: false` with `applyTo:` declaring the scope. A host may omit them by script, then bounded classifier, and the agent's model narrows whatever reaches it. See `rules/rule-frontmatter.md`.

## Maintainers

See [fleet publishing](docs/fleet-publish-setup.md) for enrollment and release recovery.
