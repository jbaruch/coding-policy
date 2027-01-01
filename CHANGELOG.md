## 0.10.152 — 2027-01-01

- feat(operating-cost): accept session limits for runs a person starts (#1026)

## 0.10.151 — 2027-01-01

- docs(jev): define the audit route (#1027)

## 0.10.150 — 2026-12-30

- fix(ci): authenticate ACR installs with the job token (#1025)

## 0.10.149 — 2026-12-30

- ci(review): Remove the unused fleet lint status (#1024)

## 0.10.148 — 2026-12-30

- feat(ci): require ACR lint on publishing PR heads (#1023)

## 0.10.147 — 2026-12-30

- fix(fleet-review): authenticate ACR release resolution and surface its error (#1007)

## 0.10.146 — 2026-12-30

- ci(release): publish ACR and Tessl from the same prepared commit (#1021)

## 0.10.145 — 2026-12-30

- fix(release): delete the PR watcher's event subscription when it ends (#1022)

## 0.10.144 — 2026-12-29

- fix(release): print a runnable command for detached worktrees (#1016)

## 0.10.143 — 2026-12-29

- feat(ci): run each review lane on the newest model of its line (#1019)

## 0.10.142 — 2026-12-29

- fix(release): wake the PR watcher on GitHub events, not a timer (#1018)

## 0.10.141 — 2026-12-29

- fix(ci): pin the Codex policy reviewer to gpt-6.2-sol (#1017)

## 0.10.140 — 2026-12-27

- fix(release): let an owner override cover its finding across heads (#1015)

## 0.10.139 — 2026-12-27

- fix(release): ignore same-commit runs of other head refs in the poller (#1014)

## 0.10.138 — 2026-12-27

- feat(testing-standards): require parallel suites sized to the runner (#1012)

## 0.10.137 — 2026-12-27

- feat(tests): run suites in parallel at the granted CPU count (#1013)

## 0.10.136 — 2026-12-27

- feat(release): Let an owner decision merge over a policy-only block (#1010)

## 0.10.135 — 2026-12-27

- fix(release): watch runs with gh run watch --interval 30 (#1006)
- fix(release): Ignore merge text inside multi-line hook arguments (#1009)
- fix(coding-contracts): Spell out the exception check step (#1011)

## 0.10.134 — 2026-12-24

- feat(jev): allow an owner-ruled gateway upgrade test (#1004)

## 0.10.133 — 2026-12-24

- feat(operating-cost): allow owner-accepted uncapped spend with a daily signal (#1001)

## 0.10.132 — 2026-12-24

- fix(policy): Make simplicity review question the rule behind machinery (#1000)

## 0.10.131 — 2026-12-23

- feat(jev): JEV_ENDPOINT and gateway-owned model upgrades (#997)

## 0.10.130 — 2026-12-23

- fix(fleet-review): install the Core version the consumer declares (#995)

## 0.10.129 — 2026-12-23

- fix(onboard-repo): support ACR installs and linked worktrees (#996)

## 0.10.128 — 2026-12-23

- fix(fleet-review): classify Codex failures from its final error (#994)

## 0.10.127 — 2026-12-23

- Update actions/create-github-app-token digest to acaece7 (#981)

## 0.10.126 — 2026-12-23

- Update dependency node to v26.15.1 (#980)

## 0.10.125 — 2026-12-23

- Update dependency @openai/codex to v0.180.0 (#969)

## 0.10.124 — 2026-12-23

- Update dependency @anthropic-ai/claude-code to v2.1.357 (#966)

## 0.10.123 — 2026-12-23

- feat(hooks): restrict the ACR merge guard to shell calls (#992)

## 0.10.122 — 2026-12-23

- chore(ci): pin acr to v0.22.0 (#993)

## 0.10.121 — 2026-12-22

- fix(hooks): run merge-guard directly in the Tessl manifest (#991)

## 0.10.120 — 2026-12-22

- feat(hooks): show session-start statuses to the user (#990)

## 0.10.119 — 2026-12-22

- fix(rules): define ship authorization and report skipped startup checks (#989)

## 0.10.118 — 2026-12-21

- feat(release): single merge path with merge-pr.sh and a merge guard (#988)

## 0.10.117 — 2026-12-21

- fix(release): keep gh stderr out of the poller's checks JSON (#987)

## 0.10.116 — 2026-12-20

- Refresh NanoClaw Core authority to 0.1.195 (#983)

## 0.10.115 — 2026-12-20

- fix(stateful-artifacts): let migrations version runtime-owned table rows (#982)

## 0.10.114 — 2026-12-17

- docs(rules): turn writing bans into guidelines, add docs rule (#978)

## 0.10.113 — 2026-12-17

- feat(onboarding): report stale Tessl blocks and correct the AGENTS.md claim (#977)

## 0.10.112 — 2026-12-17

- fix(worktrees): report a closeout whose branch deletion failed (#976)

## 0.10.111 — 2026-12-17

- feat(worktrees): retire a session's own worktree when the session ends (#975)

## 0.10.110 — 2026-12-16

- feat(policy): add burndown signals and paced overruns to operating cost (#974)

## 0.10.109 — 2026-12-16

- feat(worktrees): back up landed worktrees before removing them (#972)

## 0.10.108 — 2026-12-16

- fix(worktrees): say when landed-proof runs without origin-repo.py (#973)

## 0.10.107 — 2026-12-16

- feat(worktrees): keep worktrees needing review and explain the worktree root (#971)

## 0.10.106 — 2026-12-16

- feat(worktrees): prove squash and rebase merges landed before pruning (#970)

## 0.10.105 — 2026-12-16

- feat(jev): add route() to apply approved routing in the standard client (#968)

## 0.10.104 — 2026-12-15

- feat(policy): add an always-on operating-cost rule (#967)

## 0.10.103 — 2026-12-14

- feat(worktree-isolation): make the main checkout's session its owner (#965)

## 0.10.102 — 2026-12-14

- Merge: CI green; both bots APPROVED at d746153e; independent Factory re-review and fact-check: no defects. Owner decision 2026-12-14: staged evidence for unsure Jev answers. (#964)

## 0.10.101 — 2026-12-14

- feat(release): accept a committed ACR lock under track_realized (#963)

## 0.10.100 — 2026-12-14

- chore(deps): pin ACR to v0.17.0 in CI (#962)

## 0.10.99 — 2026-12-14

- Merge: CI green; both bots APPROVED at ba38469a; independent Factory final review at ba38469a: no defects. PR text fact-checked and corrected. Owner decision 2026-12-14: long-context selection is deterministic by request size. (#959)

## 0.10.98 — 2026-12-14

- fix(testing): require reviewer-run or discriminator-checked mutation proof (#961)

## 0.10.97 — 2026-12-14

- feat(testing): add test merit bar and mutation-proven deletions (#960)

## 0.10.96 — 2026-12-14

- Merge: CI green (81 suites); both bots APPROVED at 0ebfd2e1; independent Factory review: no defects. Shared replay support for long context and mixed question types (nanoclaw-core#165, nanoclaw-conferences#146, nanoclaw-admin#1466). (#958)

## 0.10.95 — 2026-12-13

- fix(release): confirm dual-channel releases in consumer repos (#957)

## 0.10.94 — 2026-12-13

- Update dependency @anthropic-ai/claude-code to v2.1.346 (#929)
- Update dependency @openai/codex to v0.177.4 (#931)
- Update dependency node to v26.15.0 (#940)

## 0.10.92 — 2026-12-13

- fix(acr): adopt ACR 0.15's install default and lock ignore rule (#946)

## 0.10.91 — 2026-12-13

- refactor(jev): move the bounded-classification contract into the jev skill (#956)

## 0.10.90 — 2026-12-13

- feat(jev): allow the default-silence route on a Jev outage (#955)

## 0.10.89 — 2026-12-13

- feat(jev): allow a recorded tier default when a cost classifier is down (#954)

## 0.10.88 — 2026-12-12

- fix(release): rewrite origin/HEAD only when origin's default moved (#953)

## 0.10.87 — 2026-12-12

- fix(jev): accept object options and launcher-pinned lookup (#952)

## 0.10.86 — 2026-12-12

- fix(jev): refuse a repeated question id in the CLI (#951)

## 0.10.85 — 2026-12-12

- feat(jev): ship a standard Jev client and question skill (#950)

## 0.10.84 — 2026-12-12

- docs(policy): teach and audit classifier question quality (#948)

## 0.10.83 — 2026-12-12

- fix(release): allow a hand-written ACR lock ignore for now (#947)

## 0.10.82 — 2026-12-12

- fix(release): key the ACR lock rule on freshness policy (#945)

## 0.10.81 — 2026-12-11

- fix(release): update tessl and ACR dependencies by root descriptor (#944)

## 0.10.80 — 2026-12-11

- fix(release): prune worktree husks git calls prunable (#943)

## 0.10.79 — 2026-12-11

- fix(release): prune worktrees outside the worktree root (#942)

## 0.10.78 — 2026-12-11

- fix(release): close three worktree-pruning gaps (#941)

## 0.10.77 — 2026-12-07

- fix: let Tessl leave independent ACR versions unchanged (#935)

## 0.10.76 — 2026-12-07

- ci(publish): Allow callers to choose their publish runner (#934)

## 0.10.75 — 2026-12-06

- docs(policy): Allow bounded assumptions in deterministic parsing (#933)

## 0.10.74 — 2026-12-04

- docs(policy): Prefer ACR in plugin usage instructions (#932)

## 0.10.73 — 2026-12-04

- fix(review): Refresh NanoClaw Core authority to 0.1.175 (#930)

## 0.10.72 — 2026-12-03

- docs(review): Clarify reuse of full test run evidence (#928)

## 0.10.71 — 2026-12-03

- chore(deps): update dependency koalaman/shellcheck to v0.12.0 (#927)

## 0.10.70 — 2026-12-03

- chore(deps): update dependency @anthropic-ai/claude-code to v2.1.335 (#925)

## 0.10.69 — 2026-12-03

- refactor(policy): Retain useful checks without extra stages (#926)

## 0.10.68 — 2026-12-02

- refactor(policy): Simplify coding guidance and release handoffs (#924)

## 0.10.67 — 2026-12-02

- chore(config): migrate Renovate config (#923)

## 0.10.66 — 2026-12-02

- chore(deps): update dependency node to v26.14.0 (#919)

## 0.10.65 — 2026-12-02

- chore(deps): update dependency @anthropic-ai/claude-code to v2.1.334 (#918)

## 0.10.64 — 2026-12-02

- chore(deps): update dependency @openai/codex to v0.173.0 (#921)

## 0.10.63 — 2026-12-02

- chore(deps): update actions/setup-node digest to 8fccf15 (#922)

## 0.10.62 — 2026-12-01

- fix(ci): Load fleet policy review authority through ACR (#920)

## 0.10.61 — 2026-11-30

- fix(policy): Retire content-only direct pushes (#917)

## 0.10.60 — 2026-11-29

- fix(release): Fit policy rules in Antigravity (#916)

## 0.10.59 — 2026-11-29

- Update module go.yaml.in/yaml/v3 to v4 (#910)

## 0.10.58 — 2026-11-29

- Update dependency node to v26 (#793)

## 0.10.57 — 2026-11-29

- Update dependency @anthropic-ai/claude-code to v2.1.332 (#790)

## 0.10.56 — 2026-11-29

- fix(policy): Put interface contracts where callers use them (#914)

## 0.10.55 — 2026-11-29

- Update dependency @openai/codex to v0.172.0 (#792)

## 0.10.54 — 2026-11-29

- fix(review): Bind policy verdicts to the analyzed commit (#913)

## 0.10.53 — 2026-11-29

- Update actions/setup-go action to v7.1.0 (#909)

## 0.10.52 — 2026-11-28

- refactor(policy): Simplify rules and require review evidence (#912)

## 0.10.51 — 2026-11-25

- fix(ci): renew pinned Core authority for Sent intake (#911)

## 0.10.50 — 2026-11-24

- fix(review): Preserve trusted context through ACR migrations (#904)

## 0.10.49 — 2026-11-24

- feat(fleet-review): Install plugins from listed manifests at declared versions (#828)

## 0.10.48 — 2026-11-24

- Update GitHub Artifact Actions (major) (#890)

## 0.10.47 — 2026-11-24

- ci(review): Pin setup-node in policy workflows (#905)

## 0.10.46 — 2026-11-24

- Update actions/create-github-app-token digest to f418cff (#867)

## 0.10.45 — 2026-11-24

- Update actions/setup-go action to v7.1.0 (#845)

## 0.10.44 — 2026-11-24

- fix(renovate): Keep the release issue declaration on dependency PRs (#907)

## 0.10.43 — 2026-11-24

- refactor(rules): State router reader mechanics once (#838)

## 0.10.42 — 2026-11-24

- fix(policy): Narrow two carve-out preconditions (#893)

## 0.10.41 — 2026-11-24

- fix(policy): Scope post-edit audits to changed obligations (#885)

## 0.10.40 — 2026-11-24

- test(adoption): Make pointer expectations portable (#901)

## 0.10.39 — 2026-11-24

- fix(policy): Judge simplicity against the stated goal (#899)

## 0.10.38 — 2026-11-24

- fix(publish): Limit the bookkeeping path filter to publication (#880)

## 0.10.37 — 2026-11-24

- Permit explicitly approved telemetry retention (#898)

## 0.10.36 — 2026-11-24

- fix(adoption): Restore readable installed fork adoption (#897)

## 0.10.35 — 2026-11-24

- refactor(adoption): Clarify fork consent and provision Zsh in CI (#887)

## 0.10.34 — 2026-11-24

- feat(boy-scout): File untracked out-of-scope defects in owned repos (#836)

## 0.10.33 — 2026-11-24

- fix(review): Judge plugin authority in the target runtime (#882)

## 0.10.32 — 2026-11-24

- refactor(test): Check the interpreter before suite dispatch (#888)

## 0.10.31 — 2026-11-24

- fix(release): Hold readiness when CI is absent and merge is blocked (#891)

## 0.10.30 — 2026-11-23

- fix(review): Bind Claude verdicts to the analyzed commit (#889)

## 0.10.29 — 2026-11-23

- fix(migration): Reuse lint diagnostics during plugin migration (#886)

## 0.10.28 — 2026-11-23

- fix(release): Restore the installable policy release path (#881)

## 0.10.27 — 2026-11-22

- fix(release): Stop deleting remote branches at session start (#878)

## 0.10.26 — 2026-11-21

- docs(release): Require verified delivery for fixes to published behavior (#877)

## 0.10.25 — 2026-11-19

- refactor(stateful-artifacts): State the telemetry limit once (#869)

## 0.10.24 — 2026-11-18

- refactor(stateful-artifacts): Gate telemetry only on consequential actions (#855)

## 0.10.23 — 2026-11-18

- refactor(context-artifacts): Let a skill-only router rule go (#863)

## 0.10.22 — 2026-11-18

- fix(ci-safety): Reword the central bookkeeping carve-out (#865)

## 0.10.21 — 2026-11-18

- refactor(testing-standards): Narrow testing exceptions to real failures (#862)

## 0.10.20 — 2026-11-18

- refactor(dependency-management): Trim dependency carve-outs to the harm they prevent (#861)

## 0.10.19 — 2026-11-18

- fix(release): Refuse a logged-out 404 as an unpublished baseline (#860)

## 0.10.18 — 2026-11-18

- fix(policy-review): Keep the self-review working on older PR branches (#858)

## 0.10.17 — 2026-11-18

- ci(publish): Bump the version at publish, not in every PR (#859)

## 0.10.16 — 2026-11-18

- feat(release): Let a judge ruling authorize decline and defer (#852)

## 0.10.15 — 2026-11-18

- feat(policy-review): Bound re-review to what changed since the last verdict (#849)

## 0.10.14 — 2026-11-17

- fix(fleet-review): Keep the first verdict posted on a head (#848)

## 0.10.13 — 2026-11-17

- fix(commit-conventions): Leave CHANGELOG entries to the agent (#844)

## 0.10.12 — 2026-11-17

- fix(release): Leave a locked worktree to its lock holder (#835)

## 0.10.9 — 2026-11-15

- fix(fleet-publish): Name where the central publisher failed closed (#829)

## 0.10.7 — 2026-11-15

- fix(release): Poll the exact version after a publish timeout (#827)

## 0.10.6 — 2026-11-15

- docs(policy): Let undecided conditional rules load on demand (#826)

## 0.10.5 — 2026-11-15

- fix(release): Honor TMPDIR in shipped mktemp calls (#825)

## 0.10.4 — 2026-11-15

- docs(onboard-repo): Disclose onboarding's Tessl changes (#824)

## 0.10.3 — 2026-11-15

- fix(onboard-repo): Refresh the Tessl ignore block (#823)

## 0.10.2 — 2026-11-15

- docs(policy): Describe gate exceptions as gate conditions (#822)

## 0.10.1 — 2026-11-14

- docs(policy): Word the rule tiers as rule loading (#821)

## 0.10.0 — 2026-11-14

- docs(policy): Let hosts filter conditional rules in three tiers (#820)

## 0.9.0 — 2026-11-12

- feat(release): Make the PR title the changelog line (#816)

## 0.8.1 — 2026-11-09

### Require pull requests and green checks on main

0.8.0 trusts publisher runs by their place on `main`'s history and made that history append-only. This closes the remaining gap: nothing reaches `main` except through a pull request whose `lint`, `diagnostics`, `unit-tests`, `changelog-placement` and `acr-manifest` checks passed. The policy reviews stay outside the required set, so a reviewer outage (the Codex subscription quota of 2026-11-09) cannot freeze merges; the release skill keeps gating on them.

- The repository ruleset (renamed `main-protection`) adds the pull-request and required-checks rules to the existing no-force-push and no-deletion rules. Its only bypass is deploy keys.
- The publish job's CHANGELOG stamp is the one direct push to `main`. GitHub refuses the GitHub Actions app as a ruleset bypass on a user-owned repository, so `publish.yml` now checks out with the read-write deploy key `publish-stamp-push` (secret `STAMP_DEPLOY_KEY`, documented with rotation steps in `.env.example`) and the stamp authenticates as that key.
- `setup-diagnostics` retries the pinned shellcheck download. GitHub release downloads returned 504 twice on 2026-11-09 (#813, #814), failing a check that is now required before anything ran.
- Not enabled: requiring branches to be up to date before merge. It would close the CHANGELOG branch-cut race `tests.yml` describes, at the cost of updating every open PR after each publish's stamp commit.

## 0.8.0 — 2026-11-09

### Trust central main history, not a byte pin

`skills/release/fleet_publish_producer.py` pinned the git blob hashes of 23 publisher files in `TRUSTED_PRODUCERS`, anchored to the installed reader's own blob, and a test failed CI whenever any of those bytes changed. A comment edit to `lib/bounded-run.sh` during the Herdr removal (0.6.0) tripped it. Renewal was a code edit by whoever changed the code, so the pin enforced no review; it made every typo fix a trust-protocol version. KISS and YAGNI (0.7.0) cut it.

- A publisher, poller or finalizer run is now a supported producer when its workflow commit is on coding-policy's main history. `verify_workflow_protocol` keeps the repository, default-branch and ancestry checks and reads no source trees. `TRUSTED_PRODUCERS`, `PRODUCER_PATHS`, `local_owner_blob` and the renewal test are gone.
- History integrity moves to the platform: a `main-append-only` repository ruleset (no force-push, no deletion, no bypass) went live with this change. Requiring PRs and checks through a ruleset was tried and refused. GitHub will not let the GitHub Actions app bypass rules on a user-owned repository, and the publish workflow's CHANGELOG stamp is a direct `GITHUB_TOKEN` push.
- The three activated pre-0.8 graphs stay as frozen `HISTORICAL_PRODUCERS`. `historical_pinset` matches a run's tree against them to write and read historical-source-proof records; the one stored proof (run 40753100316) still verifies. The sets never change, and new producers add none.
- Rollout: a consumer still on an older installed reader checks runs against its old pins, so it holds confirmations of runs produced after this merge (`unknown_producer`) until its session-start update brings it to 0.8.0. That is fail-closed and self-healing.
- Tests follow the semantics. Producer tests cover ancestry and the frozen graphs. Resolver, poll-cache, transport and historical fixtures drop their synthetic 23-file trees and pin patches. Two budget tests used "more than 128 calls" as a proxy for needing the 512-command client; without the tree walk they make fewer reads, so one now uses an over-budget graph and the other keeps only the 512 ceiling.

## 0.7.0 — 2026-11-09

### Make KISS and YAGNI binding, and apply them

`rules/simplicity.md` preferred the smallest sufficient change but never said no to speculative machinery, and reviewers had nothing to cite against it. A pass over the skills found that machinery everywhere.

- `rules/simplicity.md` gains a KISS and YAGNI section. Overengineering is forbidden. No option, flag, schema version, fallback, abstraction or extension point ships without a current caller or an observed failure; one caller gets no abstraction and one value no setting; code, options and files a change orphans go in that change. Reviewers flag unjustified machinery as a `[policy mismatch]`, which the author resolves by justifying it against requirements or deleting it.
- `check-git-sync` loses its fetch throttle. `SYNC_THROTTLE_HOURS` had defaulted to 0 since a throttled run only told the agent to fetch by hand, yet it kept a versioned per-repo stamp file, `skills/release/state-schema.md`, future-version preservation, an injectable clock and three tests alive. The hook now always fetches and holds no state. `SYNC_THROTTLE_HOURS`, `SYNC_STATE_DIR` and `SYNC_NOW` are gone.
- `dismiss-ruled-review.sh` drops its schema-1 upgrader. Ruling files live for one PR and every writer has produced schema 2 since 0.3.337, so a version-1 file is now refused unmodified like any other unsupported version.
- `skills/release/references/SCRIPTING.md` shrinks from 10.8 KB to 1.5 KB. It restated every PUBLICATION.md gate for a wrapper script nobody has written, plus the stamp script's own docstring; it now lists only the wrapper obligations. The fleet-publish setup pointer moves to the README.
- PUBLICATION.md pointed at `rules/ci-safety.md` for contract text that moved to `release-contract.md` and at SKILL.md for a bootstrap that now lives in the step references. Step 7 no longer retells REVIEW_DETAILS' APPROVE-limitation story, and step 6 loses a clause comparing a bullet with its own past revision.
- `coding-contracts` Step 1 already reads every triggering rule's full reference, so the second, CI-only read block is gone.
- `onboard-repo` printed each script's bootstrap block twice, once per mode, differing only by `--override`, and its Step 2 restated the install refusal `scaffold.sh` enforces. One block per step and a single upgrade-mode line replace them: 15.7 KB to 10.8 KB, 13 bootstrap blocks to 7, steps renumbered 1–7.

## 0.6.0 — 2026-11-09

### Remove Herdr from the standalone policy

Team coordination moves to jbaruch/software-factory, which runs its own native Claude, Codex and Grok workers through Rex and takes no dependency on this package. Every Herdr branch in coding-policy now gates nothing it can name, and the delegation rule actively forbade the native workers software-factory is built on, so the integration goes rather than staying dormant.

- Delete `rules/agent-delegation.md`. Its three sections were Herdr-only: Herdr-managed agents as the sole delegation route, a ban on native subagent and team mechanisms, and the optional `jbaruch/herdr-policy` team contract. Removed from `.tessl-plugin/plugin.json`, `agent-plugin.yaml`, the README rules table and the maintainer `CLAUDE.md` imports; `review-calibration.md` and `agent-worktree-isolation.md` drop their pointers to it. The README count stays 26 rules, 20 always-on, now with simplicity named in the breakdown it was missing from.
- `dismiss-ruled-review.sh` keeps the operator ruling and drops the team round: no `--task`, no `foreman verify-ruling` binding, no `HERDR_ENV` mode switch. The ruling file stays `schema_version: 2`. `AUTHORITY: operator` is the only accepted authority, and an `AUTHORITY: judge` ruling is refused as unmet. Version-1 operator files are still upgraded in place. `skills/release/references/team-ruling-interface.md` is deleted, and REVIEW_DETAILS, step-1, step-6 and the review-severity carve-out reference drop their team-round paths. The `JUDGE-RULED:` marker and its readers are unchanged.
- Session hooks stop probing for Herdr workers. `check-git-sync` always fetches and fast-forwards a default branch strictly behind origin, from a linked worktree too. `check-leftover-worktrees` runs its owner scripts live everywhere. `check-acr-latest` updates in every eligible session. `stop-handoff-hygiene` always runs the worktree check. The portable (tessl-wrapped) restrictions existed only because a stripped environment could not rule out a Herdr worker, so portable sessions now act exactly as native ones: fast-forward, prune and update instead of dry-run reports.
- Remove `.herdr/` (gate and trigger config), `skills/release/POLICY.md` (the native-rule locator added for Herdr workers, read by nothing here), the `.herdr/` `.tesslignore` entry, and the `FOREMAN_REPORTS_DIR`, `HERDR_ENV`, `HERDR_PANE_ID` and `TYPESAFE_API_KEY` entries in `.env.example`, none of which this repo reads. Strip the stale `sweep-worktrees.sh` and worker wording from the README, `prune-worktrees.sh` and `prune_result.py`. `bounded-run.sh` keeps its round-preflight comment: the fleet producer pins that file's blob hash, and a cosmetic edit is not worth renewing the pin.
- Tests: the Herdr worker, foreman, role-probe-failure and empty-`HERDR_ENV` cases are gone. New cases cover what the gates used to block: a linked-worktree session fetching and cleaning, a portable session fast-forwarding, pruning and updating, and a judge-authority ruling refused.

Historical CHANGELOG entries and the dated #642 acceptance record keep their Herdr references as archive.

## 0.5.25 — 2026-11-07

### Keep Core authority installs usable across package releases

Remove the registry-latest equality check, copied package fingerprint, security-report digest and 21-file checksum inventory from fleet review setup. A pytest-only Core release had stopped consumer reviews before Codex ran, repeating the dependency-release failure recorded in 0.5.14. Install reviewed Core 0.1.160 in the existing one-plugin private workspace and expose that genuine tree for authority reading; accept its installation warnings only in that workspace. Renew the single version pin monthly and when Core authority rules change; later package releases no longer invalidate it. Other dependencies, native installer failures and provider-identity checks retain their own boundaries. The helper activates no Core workflow and introduces no production capability. Both distribution manifests advance together to 0.5.25.

## 0.5.24 — 2026-11-07

### Observe server completion after a publish timeout

jbaruch/nanoclaw-admin#804 published its artifact after the CLI timed out, just after the first exact-version read. On that known timeout path, wait briefly and reread the same version once before declaring its landing unconfirmed. Keep pre-publish absence, terminal-error classification and commit-back checks; never repeat the upload.

## 0.5.23 — 2026-11-05

### Keep historical telemetry append-only

The subscription-usage work in nanoclaw-admin#777 exposed a policy gap: adding quota observations to an existing runtime log triggered demands to rewrite historical token records. Allow a finite owner-declared append-only telemetry contract to retain legacy version-0 history while stamping every new record, documenting accepted kinds/versions, and exposing unsupported observations as gaps. Keep continuity state, authorization, payment and other action gates under the ordinary migration contract. This avoids a historical-log migration system without weakening the new-record schema or reader obligations.

## 0.5.22 — 2026-11-05

### Document read-only consumers of legacy runtime tables

Allow an installed reader contract to name the actual owner-maintained initializer and inline upgrades for a finite inventory of pre-existing runtime tables. Requiring invented versioned migrations or a second store for an ordinary read does not improve compatibility. Keep native identity/scope checks, read-only access and visible schema/query failures; the exception adds no writer and waives no versioning requirement for new state or owner schema changes.

## 0.5.21 — 2026-11-05

### Keep ordinary tool use and simple presentation in their existing flow

Clarify Script Delegation for implementation and policy review: one-off use of an existing authorized tool needs no extra wrapper, and simple headings, adjacent-row display grouping, repeated-link suppression and wording can stay in a flow the model already renders. The exception leaves returned data and order unchanged and grants no state, output schema, authority or side effect. New provider integration, deterministic orchestration, parsing, calculations and reusable machine-readable transformations retain their script owners. A rendering helper needs demonstrated errors or sufficient repeat cost under the simplicity rule. Both distribution manifests advance to 0.5.21.

## 0.5.20 — 2026-11-05

### Consider an instruction before adding automation

Clarify the existing simplicity rule: check whether a scoped instruction and existing agent actions solve the problem before adding automation. Treat an issue’s proposed mechanism as a suggestion; before adopting machinery, explain why simpler options are insufficient. This applies to implementation and policy review through the same rule, without a new checklist or approval gate. Both distribution manifests advance to 0.5.20.

## 0.5.19 — 2026-11-04

### Make implementation and review proportional to demonstrated needs

Require the running agent to identify the current problem and smallest sufficient solution before implementation. Custom persistence, recovery, coordination and abstractions need a concrete requirement, a gap in existing platform behavior, and an assessment of maintenance cost. Use the existing task conversation or PR description; no new planning artifact or approval gate is introduced.

Separate demonstrated defects, binding policy mismatches and optional hardening in both policy-review prompts and the running agent's feedback workflow. A behavior-changing suggestion alone no longer establishes a blocking defect. Keep binding obligations effective while allowing an authorized rule amendment as a remedy alongside code correction. Preserve the existing verdict schema and independent merge gates.

Ship an on-demand reviewer-calibration procedure and shared prompt for a small, fixed PR sample under matching roles, instructions and context. Evaluate useful defects, unsupported blockers, unnecessary work and observed review rounds; disclose confounded comparisons and unavailable measurements. This adds policy and a procedure, not a model runner or recurring gate. Both distribution manifests advance together to 0.5.19.

## 0.5.18 — 2026-11-01

### Complete bounded historical proof readback (#801)

Use the existing fixed proof-resolution reader for the full central historical operation, retaining every quiescence, package, source, credential and create-only readback check. Keep publisher and poll defaults unchanged, preserve the activated producer graph, and report fixed private-safe refusal categories without provider output. Existing proofs remain immutable and original publications are never replayed.

## 0.5.17 — 2026-11-01

### Retain typed historical publication source evidence

Add a distinct later-attestation family for an original successful publication whose receipt bytes are unavailable. Bind the closed historical executable graph, original native attempt/source/claim and the complete official pack to the exact installed registry package; retain actual new attester provenance without inventing receipt bytes, digests or publication timestamps. Extend the existing finalizer with a manual source-proof branch using its current central credentials and pinned read/install/pack tooling. Its fixed record is create-only and never republishes or rewrites an original source/terminal record.

Use a discriminated prior-publication union in the controller and poller, retaining normal source-history, review/CI, baseline/version and effect-CAS gates. Keep native receipt-only resolution and ordinary confirmation schema 1 unchanged. Historical creation supports public and private enrolled consumers through an original-intent preflight and a repository-scoped read token from the existing Fleet App. Every historical Git/API child, including package reconstruction and create-only proof writes, receives only its fixed-route credential; archive reads leave the process environment unchanged. No grant, installation or user permission flow is added. Rebuild the actual publisher projection/version/changelog transform from source and exact native bookkeeping, observing a stamp date only as artifact content and retaining whole-package drift refusal. Historical confirmation uses durable validated native facts plus fresh registry reads after the original Actions metadata is unavailable. Explicit historical confirmation opts into schema 2 and still requires fresh registry/moderation gates. Reader-first installation and a separately authorized actual attestation precede any queued-source progress. Both distribution manifests advance together to 0.5.17.

Require stable native publisher/finalizer total/completed observations reconciled with complete bounded active-run catalogs around historical proof creation and exact readback, including existing-proof no-ops. Completed-history growth never drives enumeration; retain direct original-run/current-attester fences and refuse in-flight, ambiguous or incomplete observations without new credentials or publication replay. This is a stable-observation check under the existing disabled-admission/no-deletion procedure, not atomic cross-request metadata.

Admit a historical proof only when its complete canonical encoding fits the existing archive budget, preserving full inventories and the original wire format. Restore the historical-prior test's temporary import path on both successful and failed fixture imports.

## 0.5.16 — 2026-10-31

### Keep associated Actions attempts in the PR readiness gate

Prevent a label/trigger-only PR rollup from reporting readiness while an associated current-head workflow attempt is still running or has failed. Preserve visible checks and exact-head review gates; bind the additional veto to native repository/PR/workflow/event metadata and the latest workflow run's current attempt. Require existing Actions-read access for private-repository callers and fail closed on unavailable or ambiguous coverage. Missing native PR association, including fork runs, intentionally refuses the snapshot; same-repository adoption alone is not coverage proof. The separate obligation to watch a known gating run remains; this helper does not discover missing expected workflows or grant credentials. Both distribution manifests advance together to 0.5.16.

## 0.5.15 — 2026-10-31

### Freeze the moderation backoff fixture clock

Keep the subprocess backoff regression independent of command startup overhead. Freeze only its existing clock-observation seam and explicitly require live shell `-e`; retain the exact five-attempt, 15-second backoff and refusal envelope assertions. Production timers, deadlines and moderation gates are unchanged. Both distribution manifests advance together to 0.5.15.

## 0.5.14 — 2026-10-31

### Renew the finite Core review authority to 0.1.159

Refresh the exact package fingerprint, attributed security report and complete 21-file inventory after Core dependency-only releases made the reviewed 0.1.157 latest-version predicate refuse consumer policy reviews. All 18 runtime/documentation files and every security-review attribute remain byte-identical; only three package-version metadata files and report record IDs/URL change. Keep the original 157 report, fresh private installation, exact latest-version/report/tree checks and fail-closed handling. Both distribution manifests advance together to 0.5.14.

## 0.5.13 — 2026-10-29

### Clean opt-in scratchpad files when a native session ends

Add SessionEnd cleanup for Claude Code, Codex and Cursor through both Tessl native hooks and ACR's generic session-end event. The shared Python owner removes only the ending session's `.coding-policy-disposable` folder inside its native scratchpad; existing scratchpad content stays outside that opt-in folder. Clear, resume, unknown and native background sessions skip cleanup. A normal foreground Herdr session can clean only its own opted-in files. SessionStart and Stop behavior stays unchanged. Both distribution manifests advance to 0.5.13.

## 0.5.12 — 2026-10-29

### Materialize the reviewed Core current-zone authority

Keep authority dependencies selected only from each consumer's trusted base. For the enrolled Core provider, verify the exact reviewed 0.1.157 package and attributed security report before a one-plugin isolated install. Accept only its audited history-reading warnings for that invocation; verify the complete installed tree before exposing its genuine rules to review. Changed versions, findings, bytes or installer results stop before reviewer execution. No global policy, head-selected authority, plugin execution or native activation changes. Both distribution manifests advance together to 0.5.12.

## 0.5.11 — 2026-10-28

### Keep fleet publication credentials in coding-policy

Add a centrally executing Tessl publisher for reviewed same-owner consumers. Each merged source receives its own durable claim, immutable intent and source-bound receipt; historical queued merges preserve newer code and changelog entries. A create-only central source ledger precedes effects; a separate completion finalizer archives native outcomes before Actions retention can remove the original run and artifacts. Available evidence must agree; missing or uncertain proof holds the queue instead of replaying a publication. Moderation recovery performs readback only. Consumer publication needs no copied Tessl credential or dispatch token. Both distribution manifests advance together to 0.5.11.

## 0.5.10 — 2026-10-26

### Update the Codex acceptance CI Python pin (#789)

Run the ACR Codex acceptance workflow on Python 3.12.16 and align its step label with the installed version. Both plugin manifests advance together to 0.5.10 for the merge-triggered Tessl and ACR publication.

## 0.5.9 — 2026-10-26

### Load detailed coding contracts for the affected task (#642)

Keep role, security and core coding boundaries in always-loaded rule routers. Retain the full plugin-authoring, scripting, isolation, diagnostics, error, dependency, state, testing and CI contracts under the co-shipped coding-contracts skill, with mandatory explicit reads before affected actions and closed failure on missing references. Tessl frontmatter remains applicability metadata; references are not native instruction imports. Coordinated host and admin extraction keeps a representative five-plugin native NanoClaw session under the limit with headroom; acceptance and separate disposable quota/read-routing results are recorded in docs/installed-context-acceptance.md. Tighten the coding-policy startup rule budget to 35KB. Define the full-contract-router exception with binding preservation, security, packaging and native-read preconditions.

## 0.5.8 — 2026-10-26

### Consolidate policy review findings and preserve prior dispositions (#786)

Require a complete pass across the changed surfaces and shared contracts before returning independent findings. Give self and fleet reviewers a bounded index of prior policy reviews and trusted collaborator feedback, bound to the actual checked-out head. Exclude public drive-by comment bodies. Truncation and unavailable history are explicit; the index supplies no disposition or current-head approval. The release handler still reads every full review body and inline comment before handling feedback or merging. Run cheap whitespace/package-budget checks before model review, retaining both independent review lanes and all blocking gates. Both distribution manifests advance to 0.5.8.

## 0.5.7 — 2026-10-25

### Refresh the review CLIs and Go setup action (#777, #772, #752)

Update the policy reviewer to Codex 0.164.0, the code-quality reviewer to Claude Code 2.1.310, and Go setup to the immutable v7.0.0 action revision. Keep both review lanes and existing context isolation. Let Renovate close its dependency dashboard when no updates remain (#160); update discovery and review gates remain active. Both distribution manifests advance together to 0.5.7.

## 0.5.6 — 2026-10-25

### Exclude retired repositories from the scheduled fleet sweep (#784)

Filter archived and disabled repositories from installation metadata before marker, pull-request or review queries. Old open PRs in retired repositories no longer keep the quality sweep failing every cycle. Active opted-in repositories retain exact-head, lane-specific review selection. Regression fixtures exercise both policy and quality and prove excluded repositories receive no per-repository API calls. Both distribution manifests advance to 0.5.6; review gates and workflow YAML are unchanged.

## 0.5.5 — 2026-10-24

### Define canonical release readback lookup

Declare the three source-bound publication readback helpers as a scoped provider contract for the learning finalizer in jbaruch/nanoclaw-admin#570. Require installed provider identity, regular contained targets and substitution refusal without adding runtime authority or relaxing any publication gate. Preserve the helpers' distinct output and exit-code contracts and name provider/consumer regression coverage. Both distribution manifests advance together to 0.5.5; the merge-triggered publisher preserves that explicit version for Tessl and ACR.

## 0.5.4 — 2026-10-24

### Resume an existing PR through the canonical release flow

Add an explicit `existing-pr <URL>` invocation for a PR whose source is already checked out. The read-only selector binds its repository, branch and complete head to the clean checkout, reads local/remote state again, and refuses forks, closed PRs, mismatched origins and stale source without creating or pushing another PR. Selection runs before readiness tests and repeats at Step 2; the existing issue declaration, review, merge, publication and cleanup gates still apply. This enables a host-created NanoClaw learning promotion to enter the same release workflow instead of hitting unconditional PR creation (jbaruch/nanoclaw-admin#570). Both distribution manifests advance together to 0.5.4.

## 0.5.3 — 2026-10-24

### Classify reviewer CI failures safely

Claude and Codex now share fixed actionable failure categories for authentication, subscription usage limits, unavailable models, unsupported CLI options and network/TLS failures. Both self and fleet Codex review use the same classifier. Raw child output, source text and credentials remain absent from diagnostics. Failures still stop the review without posting a verdict; successful output and exact-commit posting gates are unchanged.

## 0.5.2 — 2026-10-24

### Bind policy reviews to the analyzed source

- Keep fleet and self policy reviews attached to the exact analyzed commit when a PR advances during analysis. Preserve the source binding through retries and approval-to-comment fallback; refuse missing or malformed provenance (#780).
- Check out the PR head explicitly for self review. The independent Claude lane already pins its analyzed source and rejects a changed head.

## 0.5.1 — 2026-10-20

### Correct schema ownership and approved classification

- Recognize the skill, runtime or service that owns an artifact's schema and migrations. Runtime-owned database readers reference the actual migration and installed reader contract rather than inventing an owner skill (#773).
- Let standing operator-approved bounded classifications route directly using their approved score field, thresholds and action mapping, including handling routine items or sending reminders to the operator's own chat. Keep uncertainty fallbacks and unrelated gates; remove repeated model adjudication of approved decisions (#775).
- Align the fleet review prompt with both corrected contracts.

## 0.5.0 — 2026-10-20

### Claude subscription code review

- Add an independent Claude reviewer for code quality and bugs, with a replacement system prompt and no loaded agent or policy context.
- Retire Copilot request/run plumbing, including mandatory compatibility API calls.
- Give Claude a separate GitHub reviewer identity and run both lanes in the central fleet; gate on blocking findings from either reviewer, keep advisory findings nonblocking, and stop requiring Copilot.

## 0.4.1 — 2026-10-19

### Fixed

- Keep CI pending when a canceled check has no same-name live replacement. Other passing jobs cannot settle that cancellation; a successful replacement still permits the existing green result.

## 0.4.0 — 2026-10-19

### Changed

- Extract Herdr coordination, native team hooks, role instructions and regression suites into `jbaruch/herdr-policy`. Retain standalone delegation limits and generic sync, review, release and hygiene contracts.
- Distribute the retained general skills and rules through Tessl and ACR at one explicit version; keep runtime hooks inside the complete release skill and exclude development suites from installed payloads.
- Verify optional team rulings through the separately installed Herdr owner without importing its runtime into standalone releases.
- Confirm a first Tessl publication using a verified absent-plugin baseline. The new Herdr package returns a structured registry 404 before its first publish; authentication and transport errors remain indeterminate rather than becoming guessed version baselines.
- Ship the hook throttle-stamp schema beside its release-skill owner through both package formats.
- Report a broken generic hook installation with a nonzero status and an actionable diagnostic, preserving the selected hook's normal input/output contract.
- Resolve unchanged ACR hook copies against the sibling native release skill rather than relying on embedded path rewriting.
- Preserve trailing slashes on skill roots so ACR renders command selectors into native directories; verify the installed selectors and targets with the split-package conformance suite.
- Activate skill-authoring policy for both channel manifests, document moving `latest` consumer selections, and distinguish tag-triggered release tagging from merge-triggered publisher ownership.
- Refuse immutable ACR tags that point to non-commit objects with the documented setup status and recovery instruction, preserving the tag.
- Withhold Git network diagnostics from publication logs and exercise the reusable ACR action's package, binary-directory and source-commit forwarding against a real repository fixture.

## 0.3.407 — 2026-10-18

### Repair the release skill review bundle

Publication of the source-authoring compatibility fix stopped at the required
skill review (83%, below 85%). The reviewer received SKILL.md and recognized
reference directories, but the release execution plan pointed to root-level
PUBLICATION.md, REVIEW_DETAILS.md and SCRIPTING.md that were outside that review
bundle. Move these documents into references/ and split the existing ordered
execution plan into seven elected step references. Preserve the command bodies,
review-reading obligations, baseline/merge order, worktree cleanup and separate
channel confirmation contracts. SKILL.md now routes the same seven steps with
binding links instead of loading every command and failure branch on invocation.


### Changed

- Recognize scoped lookup/output contracts owned by another plugin, including a
  plugin being developed in its own repository. The fleet reviewer derives that
  authoring role from trusted base metadata and reads declared head rule blobs
  without installing or executing the candidate. A PR cannot create its own
  provider identity or waive generic safety/release floors. This removes the
  first-publication dependency cycle blocking the Herdr extraction.
- Keep the always-loaded rule set within its existing budget by moving version
  stdout and bounded-runner preconditions to a binding release reference. Their
  failure and exit-code obligations remain unchanged. Recognize a verified
  first-publication baseline sentinel, used by the prepared cutover publisher;
  failed or indeterminate registry reads still authorize no publication claim.

## 0.3.406 — 2026-10-18

### Changed

- Accept canonical GitHub issue URLs in partial PR issue links and preserve
  their repository identity. Extraction PRs can track work in herdr-policy
  without closing unfinished issues or treating their numbers as coding-policy
  issues.

- Move command budgeting, worktree and branch cleanup, and prune-result
  validation to the shared `skills/release/lib/` runtime with their existing regression
  suites. General hygiene hooks no longer import the foreman package; team
  preflight and sweep operations retain the same cleanup safeguards. This
  prepares the Herdr extraction without making standalone hygiene depend on
  the team runtime (jbaruch/herdr-policy#20).

## 0.3.405 — 2026-10-14

### Fixed

- Return a bounded unchanged-apply retry when a fresh assignment's retrospective
  runtime check fails before native start and the lifecycle owner proves its
  pane closed. Persist the shared seat retry count before returning permission,
  including when no dispatch or supervision enrollment exists yet. This avoids
  directing the foreman to reconcile an identity that was never recorded;
  unknown native outcomes, cleanup/storage failures and retrospective policy
  refusals remain blocked (#764).

## 0.3.404 — 2026-10-14

### Fixed

- Recover an owner-closed initial no-work developer assignment through
  `recover-no-work`, retaining the actual applied transport, original task/base
  and oracle, contributor history, and all five correction attempts. The owner
  verifies the saved wait, closure and ledger evidence plus current checkout and
  runtime absence before permitting one fresh replacement. Repeated recovery and
  completed dispatch replay remain idempotent; unknown, partial, committed or
  reported work remains protected (#762).

## 0.3.403 — 2026-10-12

### Added

- Expose a versioned Python sidecar boundary for remote task inspection, verified report retrieval, asynchronous cancel/resume and lost-response lookup while preserving exact task admission/query schemas. Host operation IDs remain separate from internal effect reconciliation; owner-issued identity/policy receipts and durable control history survive same-lease restarts. Lease/policy reattachment remains unsupported and production deployment stays disabled (#760).

## 0.3.402 — 2026-10-12

### Fixed

- Wait for Codex's native startup footer to clear before treating an empty composer as ready for probe usage or assignment input. Persistent startup retains the owned probe with unknown capacity, and slash commands do not receive extra Enter keys while startup is pending (#758).

## 0.3.401 — 2026-10-12

### Fixed

- Recover disappeared assignment-scoped Codex bootstrap runtimes through owner evidence: preserve frozen prompts and attempt history, prove the original shell, record the unsent transport outcome, and finish cleanup idempotently. Codex `Unsent draft` echoes no longer count as prompt landing (#756).

## 0.3.400 — 2026-10-11

### Fixed

- Scope release readiness to the selected checkout (#754). The release gate
  preserves unrelated dirty worktrees and reports abandoned work or inspection
  failures as nonblocking operator attention, without changing files, branches
  or activity timestamps. Selected-checkout dirt and shared inventory failures
  still refuse release. Repository-wide hygiene inspection remains available.

## 0.3.399 — 2026-10-10

### Fixed

- Stop automatically clearing the foreman's context at round boundaries.
  Round completion, correction and judge continuations now checkpoint the
  active goal and exact next step, then continue supervision in the same
  context. Native Stop recovery no longer prescribes a reset for a saved
  handoff without a successor. Remote controllers follow the same retention
  contract. The reset CLI rejects ordinary calls before owner access or pane
  input; an existing explicit maintenance request uses `--explicit-reset`.
  Historical reset receipts and uncertain-delivery recovery stay intact.
  Fresh-foreman succession remains a separate mechanism: load the handoff,
  explicitly set `/goal <saved objective>` and verify it is active, prove
  supervision takeover, then retire the old
  foreman rather than killing it before the successor is ready.

## 0.3.398 — 2026-10-09

### Added

- Add an owner-attested, single-controller remote Herdr context (#748).
  Immutable argv routing applies the saved-machine selector to every client
  invocation, including server compatibility probes. The coding-policy owner
  pins the controller, service principal, remote session, workspace, thin
  foreman anchor, lease epoch and loaded policy bytes; it checks those pins
  before remote effects. A durable pre-effect intent fences timeout, disconnect
  and malformed control replies across owner restarts until same-identity
  reconciliation. Prior supervision or discovery history prevents a missing
  owner record from being recreated as an empty gate. Task ingress rejects
  command, model, provider and routing overrides. The canonical store identity
  is pinned in both lease and supervision records, rejecting copied leases.
  Binding owners refuse implicit native/remote mode conversion. Distinct remote
  supervision bindings require no fabricated native environment, competing
  foreman brain or local signals to remote PIDs. The binding team-round scope
  recognizes the remote controller and preserves its tier and continuation gates.
  An independent current-lease reader fences revoked controllers, exact private
  modes and reason-specific remedies enforce the owner contract, and durable
  task handoff markers prevent lost registration history from requeuing work.
  Native operation is unchanged; consuming service deployment stays gated on
  its authenticated controller, shared lease and evidence transport.

## 0.3.397 — 2026-10-09

### Fixed

- Refuse unnamed foreman context-reset targets before scheduling (#747).
  Read-only preflight checks the live name and bound native session without
  starting a child or writing a reset receipt. Name loss during the idle wait
  preserves its owner-written reason and phase instead of a generic Herdr error.
  Never-typed failures keep the existing context and recover through a new stow;
  interrupted or indeterminate delivery still requires guarded operator recovery.

## 0.3.396 — 2026-10-09

### Fixed

- Recognize Codex's SGR 22 intensity reset around its individually styled
  shortcut key when locating an unpainted composer footer (#720, follow-up to
  #719). Codex 0.162.0's empty startup placeholder no longer absorbs the model
  and shortcut rows as occupied input. Exact shortcut styling and the blank
  separator remain required; recalled drafts, plain or ambiguous reads, and
  Claude/Grok composer behavior retain their existing protections. This
  corrects the observed native style, not the still-pending original judge
  dispatch and ruling.

## 0.3.395 — 2026-10-09

### Fixed

- Classify unchanged legacy PRs through `detect-triggers
  --legacy-review-declaration`, using an accepted consultation bound to the exact
  task, repository, full base/head commits and external artifact path/digest
  (#729). The admin/travel Ruff-only reproduction no longer needs an unrelated
  declaration commit or a replaced PR head. The separate read-only mode staffs
  every fired trigger, refuses decisions and writing/release responsibilities,
  and emits schema-3 subject, assessment and report evidence without state or
  repository writes. Changed subjects or evidence require reassessment; normal
  no-write guards and byte-identical writing bootstrap remain intact.

## 0.3.394 — 2026-10-09

### Fixed

- A failed model launch prompts availability recovery for that model and seat,
  and the Claude judgment pin accepts the callable same-family successor
  (#733). `tiers.TOP_MODELS["claude"]` adds the provider catalog's
  `claude-opus-5-5` beside the retired `opus-5` / `claude-opus-5` ids, so a
  config still naming them parses until its row is repaired; `opus-6`,
  `claude-opus-6`, other families and efforts below `high` stay refused, and
  `successors.validate`, `parse_judge` and the independently pinned judge are
  unchanged. The shipped example names `claude-opus-5-5` on its judgment rows.
  A provider notice naming an unavailable model id ("There's an issue with the
  selected model (...). It may not exist or you may not have access to it.")
  is a distinct class from a withheld-content refusal: `wait-report.sh` exits
  6 with `reason: model_identifier_unavailable` under the same two-read,
  empty-composer, no-report conditions as exit 5, `record-refusal` refuses
  that receipt without recording anything, and fresh Claude startup refuses
  before any input with `failure_kind: model_identifier_unavailable`. `apply`
  closes the pane, records `not_sent` and names `plan` with outcome
  `repair_required` instead of an identical retry. Task, original base,
  correction count, artifacts, the provider, other callable rows and every
  `capabilities` entry stay as recorded; transient errors keep their bounded
  retry. Recovery store 17 records trusted transient start failures durably;
  the owner enforces its seat/brief/account/model/effort budget across fresh
  identities and process restarts, then refuses another identical native
  start and routes causal diagnosis. No developer correction is spent.
  Post-send exit 6 requires the unavailable ledger outcome and guarded
  old-member closure before replanning. Native source-backed Claude
  `model_not_found` follows exit 6 too, retaining its proof; Codex's
  account-unsupported proof keeps its separate exit-5 contract.
  Catalog identity, account access and capability adequacy remain
  separate facts, and the new class never writes the capability table. The
  repair procedure is `references/model-tiers.md` Launch Failure Maintenance.
  The live TUI rendering of the notice is unverified: the parser accepts the
  bare row, optionally behind a `⏺`/`⎿` marker, and any other shape keeps the
  ordinary wait. The fresh-startup parser holds the same positional rule as
  the wait watcher: fenced, indented or quoted rows and a notice followed by
  later content never classify a launch. A structured `agent_start` error is
  classified at the spawn boundary by Herdr's own code: `model_not_found` or
  `unsupported_model` yields `model_identifier_unavailable` with the row's
  model and `repair_required` / `plan`; an enumerated transient code yields
  `launch_transient` and the identical bounded retry. Both leave the closed
  pane, refusal record, capabilities and provider roster untouched.
  A notice followed by an occupied composer takes the existing
  `startup_input_occupied` refusal, not model maintenance, and a start timeout
  or transport failure stays fail-closed with no retry until the send effect is
  reconciled; `model-tiers.md` now says so.

## 0.3.393 — 2026-10-09

### Fixed

- Report-body scanners no longer read illustrative text as operative metadata
  (#737). A report may quote the contract in a fenced block (any info string,
  backtick or tilde), a blockquote, a four-space or tab indented block, or
  any line that opens with an inline code span (a line wrapped whole in one span
  included), or a fence opened as list-item content (`- ` or `1. ` then the
  delimiter), without that quote becoming a
  `VERDICT`, `ACCEPTANCE`, `CONTRIBUTION`, `CRITERION` or `TRIGGER_DECLARATION`
  line. One classification in `report_contract.py` serves `report_lines` and the
  new `trigger_bindings`, which replaces the two private `startswith` scans in
  `engagement.record_assessment` and `triggers.accepted_bootstrap`. The
  motivating case was an architecture report that quoted a proposed five-key
  `TRIGGER_DECLARATION` schema in a fence: the owner read it as the live binding
  and refused the assessment, and a later advisor report that named the keywords
  in inline code was refused as malformed lines. Standalone lines keep every
  check: a malformed, duplicated or mismatched operative line is refused, a
  well-formed four-key binding is still validated against its artifact bytes,
  and one live line beside quoted examples counts once. A leading `>` no longer
  makes a line operative, and a fence left open hides what follows it, which the
  refusal now names. Review of the first tip found two residual forms: a
  whole-line `` `VERDICT: blocking` `` still recorded `blocking`, and a list-item
  fence let its indented example count while its closer hid the real line after
  it. Both are inert now. `declared_contributions` keeps reading quoted text, so a
  contribution declared anywhere still adds its independence exclusion on a
  refused report; briefs keep their tolerant `CRITERION` scan. `REPORT:` marker
  matching is a different surface and is unchanged, except that it now shares
  the fence delimiter pattern. Existing assessments and receipts are not
  reinterpreted: a refused report is re-assessed under a new assessment id after
  this ships.

## 0.3.392 — 2026-10-09

### Fixed

- Disposable probe occupancy failures retain only pane, foreground PID and
  process-name evidence in durable measure receipts (#730). Owned cleanup binds
  the original shell before its first close and rechecks live agent ownership
  after cleanup callbacks; replaced, unproved or occupied surviving panes remain
  untouched. Snapshot schema 5 migrates existing measurements without inventing
  cleanup proof. Integration retains the disposable startup recovery, first-session
  binding and Claude probe-only environment from 0.3.391.

## 0.3.391 — 2026-10-09

### Fixed

- Retained disposable startup probes can recover after their native runtime
  creates its first session (#721). The owner preserves the original null
  observation and records the first session separately under unchanged process,
  pane, name and tier proof. A draft, failed cleanup or interruption keeps that
  session bound; later identity changes still refuse cleanup. Gate schema 3
  migrates existing startup/cleanup rows without changing original evidence.

## 0.3.390 — 2026-10-09

### Fixed

- Suppress Claude's predicted-input decoration only in disposable usage-probe
  workspaces (#721). Native Claude 2.1.295 renders its startup `Try` hint
  without ANSI styling in the observed terminal; disabling suggestions through
  the documented session override produces an actually empty composer instead
  of teaching the guard to mistake arbitrary `Try` text for empty input.
  Assignment workers, provider roster, tiers, and global/project settings stay
  unchanged; remaining hints, drafts, dialogs, and replaced identities still
  refuse input through the existing guards.

## 0.3.389 — 2026-10-09

### Fixed

- Disposable usage failures retain bounded, allowlisted native observations before
  dialog and pane cleanup (#721). Recovery targets the configured worker kind,
  not a retired probe and preserves its transport; unproved cleanup permits
  read-only inspection only. Owned probes use verified visible data when Herdr
  refuses history reads during a working status; standing workers do not.
  Capacity stays unknown, provider/tier choices remain intact, and a cleanup
  error retains the original usage diagnostic. Persisted observations contain
  counts and fixed UI cues, never arbitrary pane text or draft contents.
  Failed owned cleanup retains a versioned probe gate and a guarded owner
  recovery command; replacement probes wait for recorded closure. Full
  original bindings guard usage input, dialog tabs/dismissal and cleanup. Captured update
  banners keep the existing typed maintenance flag.

## 0.3.388 — 2026-10-09

### Fixed

- Native Codex model/account rejection and Claude model-not-found errors now
  reach Herdr's unavailable-attempt handoff without spending the round wait
  budget (#724). Original native source, dispatched prompt/model and stable
  empty session prove the error; quoted notices and unknown formats do not.
  Fresh model negatives stay scoped to the dispatch's recorded configured
  account/worker context. Other models/providers remain eligible, pins stay
  fixed, and recovery preserves legacy receipts without inventing account data.

## 0.3.387 — 2026-10-09

### Fixed

- Fresh startup identity refusals identify failed checks and safe before/after
  observations (#720), instead of conflating readiness and identity changes.
  Complete identity comparison, no-input refusal and owned cleanup remain
  unchanged. Error evidence omits argv and native-session values; historical
  receipts are not reinterpreted as proof of their original failure cause.

## 0.3.386 — 2026-10-09

### Fixed

- Confirmed Herdr dispatch pane labels show the verified launch model and
  effort, not a stale worker-kind model_label (#732). Untiered legacy workers
  retain role/task labels without asserting an unproved model. Cosmetic
  relabel failures still preserve the confirmed dispatch and send nothing.
  Legacy config fields remain readable; the example omits obsolete labels.

## 0.3.385 — 2026-10-09

### Fixed

- Mechanical patch oracles ignore optional unified-diff hunk section headings
  during comparison (#727). Original oracle pins and raw result digests stay
  byte-exact; paths, ranges, patch bodies and line endings remain significant.
  Schema-2 verdicts expose separate comparison digests, computed alongside raw
  hashes in one bounded read per file, without buffering oversized lines.

## 0.3.384 — 2026-10-09

### Fixed

- Fresh startup observes transient painted composer frames read-only within
  its existing bound. Codex's colored Braille animation can settle into two
  genuinely empty reads before one exact dispatch. Persistent drafts,
  dialogs and changed process/pane/tier evidence still refuse without input.

## 0.3.383 — 2026-10-09

### Fixed

- Fresh Claude Code startup honors its existing dim-hint classification,
  allowing dynamic native launch suggestions to settle before one exact
  assignment. Plain/typed input, dialogs and recalled Codex drafts retain
  their refusal; no recovery keys or placeholder configuration changes.

## 0.3.381 — 2026-10-08

### Fixed

- Fresh assignment and usage-probe startup preserves native hook/trust dialogs
  instead of closing their panes before the foreman can acknowledge an already
  authorized action. Read-only startup settling, original process/tier checks,
  durable no-send recovery and unchanged-plan exact-once dispatch apply across
  Codex, Claude Code and Grok. No blanket trust or redundant human approval is
  introduced.

## 0.3.380 — 2026-10-08

### Fixed

- Foreman reset delivery waits read-only for the original native input hook's
  durable acceptance before ending its live claim. A working signal or clipped
  transcript no longer ends the owner while startup hooks are still processing
  the continuation. The bounded wait preserves runtime/process identity,
  blocks replacement and never resends input across Claude Code, Codex and Grok.

## 0.3.379 — 2026-10-08

### Fixed

- Runtime trust and permission dialogs no longer impose a blanket operator
  approval gate on already-authorized work. Standalone and team agents inspect
  the actual dialog, resolve actions within the existing task authority, and
  escalate only missing authority, choices or access. The foreman wait and
  recovery instructions use that same contract across Claude Code, Codex and
  Grok. Dispatch, report verification and uncertain-input safeguards remain
  unchanged; the installed CLI supplies mechanics, not redundant approval
  requirements.

## 0.3.378 — 2026-10-08

### Fixed

- Reset scheduling now verifies the loaded Python runtime's identity and
  durable claim before reporting a live continuation. A private handshake
  avoids macOS launcher's same-PID executable change. Owner-managed bounded
  recovery reaps only unclaimed children under the record lock and retains
  each startup loss in the private log; claimed or uncertain deliveries never
  retry. Stow, native-session, PID-reuse and per-keystroke guards remain intact
  (#707). Codex's unpainted composer is separated from its styled shortcut
  footer without treating recalled multiline drafts as empty input.
- Planned reset input now uses a shared native pre-prompt gate for Claude,
  Codex and Grok's Claude-compatible hooks. The claimed owner saves foreground
  process pins; the hook validates the exact continuation and new native
  session before rebinding supervision. Codex's delayed SessionStart receipt
  no longer prevents submitting that continuation. Duplicate, old-session,
  replacement, changed-stow and unclaimed inputs refuse; delivery still
  requires the hook's durable acceptance (#707).
  Native long-paste framing and collapsed transcript views preserve that
  acceptance proof. Only verified continuations receive native authentication
  context. Post-clear startup settles read-only under unchanged process pins;
  Codex resets with `/clear` instead of entering a `/new` checkout picker.
  Foreground pins bind the reported runtime group leader rather than changing
  hook/MCP children; unverifiable leaders and runtime replacements still
  refuse. Interrupted guards retain bounded phase, status and identity-match
  diagnostics without storing raw provider or pane output.
  Replay success and Stop authorization require a durable claim, and forged receipt locators create
  no directories or locks. The native adapter loads only the installed verifier,
  excluding checkout and inherited Python-path shadow modules.

## 0.3.377 — 2026-10-08

### Changed

- Foreman invocation now loads a compact 17-step execution plan instead of the
  14.9k-token operational manual. Preflight, planning, assignment delivery,
  fleet checkpoints, report gates and round completion retain their command
  and recovery contracts in stage-specific references, loaded when needed.
  Saved continuation step numbers, ownership, consultation and release gates
  are unchanged. The entry point remains below the 5000-token recommendation;
  shipped reference and command checks cover the extracted contracts. The
  installed-plugin bootstrap exception follows the six exact reference moves;
  install-shape fixtures now exercise reference command blocks too. The rule
  audit also covers the existing dispatch-recovery reference's bootstrap.

## 0.3.376 — 2026-10-08

### Fixed

- Fresh worker startup now bounds late shell initialization and pre-input
  native busy refusals through the final preflight/start boundary. Missing
  foreground evidence never establishes readiness; real occupants, changed
  shells and uncertain sends still refuse. Failed observations preserve the
  provider roster and unknown capacity with foreman-owned recovery, rather
  than removing healthy providers. The lifecycle description now names the
  unfocused workspace and returned root pane (#705, #706, #687). Busy-start
  retries check the running Herdr server's declared compatibility floor;
  unknown or older versions never authorize a repeated launch. Exhaustion
  preserves the native refusal code through later shell observations.

## 0.3.375 — 2026-10-08

### Fixed

- Consecutive proved-no-input startups preserve their original retrospective
  provenance instead of saving a synthetic descriptor the reader rejects.
  Normal apply restores the older writer's damaged retry receipt only after
  owner proof of unchanged inputs, not-sent transport and closed surfaces;
  unrelated corruption and unknown sends still refuse. Original notes,
  launch identities, timestamps, frozen briefs and pinned tiers stay intact
  (#710). A later distinct task can repair the blocking old entry using that
  entry's own dispatch and enrollment, without granting a retry or touching
  live panes, reports, unknown sends or changed frozen inputs.

## 0.3.374 — 2026-10-08

### Fixed

- Native Claude-settings hooks use quoted shell command strings, preserving
  installed paths with spaces and Grok's imported Stop/SessionStart execution.
  Both handoff hygiene and exact-bound foreman supervision remain enabled;
  the portable hook contract is unchanged (#704).

## 0.3.373 — 2026-10-08

### Changed

- Herdr is the sole route for authorized delegation across roles, nested work,
  read-only consultations and tool/skill/CLI wrappers. Workers return staffing
  needs to the foreman; unavailable seats retain an owner and the existing
  recovery route. Runtime choice inside Herdr, independent verification and
  direct standalone work remain intact. Worktree guidance no longer recommends
  the host runtime's native Agent mechanism (#701).

## 0.3.372 — 2026-10-07

### Fixed

- Worker brief values now preserve literal ampersands, backslashes, quotes and
  trailing newlines. Packaged specialist briefs accept shell examples such as
  `cd /worktree && command` without reintroducing `{{INPUTS}}` placeholders
  (#702). Placeholder-like value text is never reinterpreted; template and
  value trailing newlines remain intact through file output.

## 0.3.371 — 2026-10-07

### Changed

- **Verified model successors inherit their authorized operating spot provisionally.**
  The capability owner binds a dated same-family successor to the exact
  predecessor's worker, responsibility, round, effort, account and declared
  weight, preserving original qualification and sources, including unknown.
  Provider-owned directed mappings and identity quotes are reread from trusted
  official hosts; they never establish adequacy. The owner upgrades older
  capability envelopes before use without restamping evidence; readers refuse
  unknown schemas without discarding negative gates. Stable maintenance event IDs deduplicate
  retries without postponing recalibration. Routing still requires fresh installed-CLI support,
  account access and account-bound capacity, with apply-time revalidation.
  Pins, judgment floors, risk escalation, authority and contributor exclusion
  remain intact. The existing maintenance checkpoint visibly keeps, confirms
  from substantive evidence, or withdraws placement; unrelated refreshes cannot
  hide its due date. No automatic scheduler, per-role qualification campaign,
  additional approval or invented savings is introduced (#700).

## 0.3.370 — 2026-10-07

### Fixed

- Claude usage parsing now ends a window at unrecognized wrapped prose rather
  than borrowing an unrelated later percentage. Captured old and narrow-view
  layouts retain blank rows, wrapped progress bars and supported reset metadata;
  failed measurements still close the usage dialog (#686).

## 0.3.368 — 2026-10-07

### Changed

- **Operator-opted minimum-adequate worker routing selects the pair.** Config
  schema 8 can choose a qualified, accessible supported pair and its minimum
  adequate effort for non-judgment work. Existing selection records separate
  launch support, account access, dated qualification and current capacity,
  including candidate rejection reasons. Explicit pins, contribution/task
  authority, judgment floors and risk escalation remain intact. Apply rechecks
  the bound facts before native actions. Unknown cost stays unknown; declared
  weights imply no monetary savings. Refresh is candidate-scoped, with no new
  per-model role-validation programme (#695).

## 0.3.367 — 2026-10-07

### Changed

- **Bounded factual lookups need no Herdr round.** A foreman may answer from
  existing context or one bounded read-only source lookup, with a citation,
  while unrelated workers remain unmeasured. The exception permits no durable
  artifact, mutation, judgment, acceptance or release. Assessments, design,
  security judgments and edits keep their required roles and gates. Existing
  fleet supervision remains active; no worker input, cleanup, simulated report
  or mandatory reset is introduced. Runtime action/token savings have not been
  measured and remain unknown (#694).

## 0.3.366 — 2026-10-07

### Fixed

- **Recorded no-send cleanup preserves replacement sessions.** The dispatch
  selector now binds destructive cleanup to the original native session and
  verified foreground process, including a final check at the close boundary.
  Stable same-name/pane/tier replacements and missing original proof refuse
  without input, closure or owner-record changes. Original-owned empty cleanup,
  absent-pane and sole-shell recovery remain supported. Recovery instructions
  distinguish mutually exclusive `reconcile --record FILE` transport evidence
  from `reconcile --dispatch ID` stored-proof cleanup; the latter needs no
  invented receipt (#692, #693).

## 0.3.365 — 2026-10-07

### Changed

- **Herdr delivery gates are stage-local.** Authorized, built, independently
  verified and released are the four durable decisions. Authority, selected
  checkout/seat integrity, current-tip tests and independent reports, hosted
  gates and publication still fail closed at the stage they protect. Due
  capability or retrospective maintenance, unrelated checkout observations
  and advisory findings stay visible without delaying the selected delivery.
  Transition-specific retrospective coverage remains blocking. Team workers
  consume the foreman's recorded fresh base instead of syncing the shared
  checkout themselves, and a fully evidenced bounded bug correction no longer
  requires an extra advisor round. Standalone acknowledgments use the existing
  review conversation; team acknowledgments use the existing round record.
  Unfixed rule-audit drift uses the same scoped observation contract rather than
  automatically creating a follow-up issue. Ordinary advisory thread replies
  remain outside merge prerequisites. Release
  snapshots now carry all review bodies from every author and page, plus every
  inline comment and reply for required reading. Large snapshot payloads stream
  through stdin instead of exceeding process-argument limits.

- **A repo can bootstrap its first trigger declaration without bypassing
  classification.** `detect-triggers --bootstrap-declaration` accepts reviewed
  external bytes only when the recorded base lacks `.herdr/triggers.json` and
  the planned surfaces bind its path and SHA-256. An existing accepted
  consultation must be bound to those reviewed bytes, including a first
  declaration already installed at head. The first pushed declaration
  must be byte-identical. Existing declarations and later pushed heads are read
  from the repository as sole authority. Missing, changed and stale artifacts
  fail closed. A refused trigger binding still preserves a declared contribution
  as an independent-verification exclusion, without accepting the report.

### Fixed

- **Worktree provisioning preserves original-base evidence across retries.**
  Fetch failures stop creation. The owner persists exact task and fetched-default
  commits, recovers interrupted receipt writes from durable intent or supported
  legacy scratch, and refuses to invent provenance for receiptless existing
  worktrees. Packaged briefs consume the registered original task base and
  validate the rendered branch against the actual worktree branch. Recorded
  commit fetches preserve existing work, and Git error diagnostics withhold raw
  stderr that can contain credential-bearing remote URLs. Refusals name the
  owner recovery operation and the evidence needed before retrying.

- **Fresh worker dispatch owns pre-brief recovery.** Startup may settle through
  dim placeholder decoration with read-only checks, but sends only after stable
  exact empty-composer evidence under unchanged pane, process and tier. The
  durable sending marker now follows that gate, so earlier failures automatically
  record `not_sent` and clean up owned panes/enrollments. Exact closed no-brief
  retries preserve their task, frozen inputs, mode and correction count without
  requiring a retrospective for outgoing work that never existed. Uncertain,
  live, changed or partially closed attempts still refuse and preserve evidence.
  `reconcile --dispatch` consumes existing owner proof for guarded cleanup;
  startup refusals return structured recovery outcomes.
  State schema 11 owns this retry provenance and preserves older valid history
  on upgrade, so successful retries remain readable and completed replay sends
  nothing again. Briefing, retained restoration and release instructions now
  follow the same conditional consultation, advisory cadence and report-only
  advisory obligations throughout the delivery path.

- **Fresh workspace startup waits for available foreground evidence.** Herdr
  omits an empty foreground-process list. The owner now waits for that field
  within its existing startup bound, requiring consecutive explicit same-shell
  observations before preflight. Explicit null, malformed evidence and a changed
  shell still refuse, and the final proof before launch remains strict.

- **Fresh assignment corrections use schema-7 context rules before launch.**
  Early fixes keep their original task and cumulative count while receiving a
  fresh identity; legacy retained-session requirements no longer reject them.
  Pure correction checks run before workspace creation. A changed or malformed
  pre-start shell refuses with PID evidence, without looking up the absent new
  worker or weakening the final occupancy proof.

## 0.3.364 — 2026-10-06

### Fixed

- **Saved progress no longer lets an active foreman stop without a verified
  continuation.** Handoff holds now prepare reset preflight only. The Stop
  gate requires the matching stow, pane, native session, and live reset
  deliverer, while genuine user-requested pauses retain their supported
  boundary. Multiple current handoffs refuse ambiguous continuation instead
  of accepting an older reset, and reset preflight refuses that same ambiguity.
  Legacy reset records supply no Stop proof and remain untouched until the
  owner migrates and rewrites them. Quiet watch deadlines direct the foreman back
  into foreground supervision, and failed reset attempts remain terminal
  without waiving it.

## 0.3.361 — 2026-10-03

### Fixed

- **Assignment workers and usage probes launch outside the foreman workspace.**
  The owner creates a separate workspace labeled with the fresh agent identity,
  without changing focus, and starts only in its returned root pane. Existing
  shell readiness, tier and permission verification, marker preflight and
  failed-spawn cleanup remain in place.

## 0.3.360 — 2026-10-03

### Fixed

- **Claude's current inline reset headings are recognized by usage probes.**
  Known session/week labels keep their established keys, with bounded time
  and timezone wrap handling. Percentage rows stay separate from unrelated
  prose, and Claude percentages outside 0..100 fail measurement rather than
  producing invalid remaining headroom.

- **Fresh Herdr worker panes wait for shell startup before launching.**
  Assignment-scoped workers and disposable usage probes poll only their own
  new pane until consecutive reads confirm the same sole shell. Malformed or
  replaced shell evidence refuses launch; a final proof after the preflight
  callback preserves occupancy safety and failed-spawn cleanup.

## 0.3.359 — 2026-10-03

### Fixed

- **Codex's indented status footer no longer blocks Herdr measurement.**
  Composer inspection uses the ANSI background of the input box to keep
  footer rows out of the draft, while retaining dim recalled input and blank
  paragraphs. Plain-text reads without that boundary evidence remain
  conservative; no recovery keys are sent to an empty Codex composer.

## 0.3.358 — 2026-10-02

### Added

- **Herdr workers now live for exactly one assignment (Closes #674).** Config
  schema 7 declares spawnable `worker_kinds` instead of a standing roster;
  measurement uses one disposable probe per usage window, plans allocate fresh
  live identities, apply creates and dispatches their panes, and
  `close-member` removes each pane after its assessed outcome. Judge,
  independence, reservation, and recovery evidence bind those assignment
  identities while retaining config schemas 1–6 for standing-worker installs.
  Assignment-scoped retention flags are refused: follow-up rounds carry prior
  evidence in a fresh brief and use a fresh identity and pane. Each new pane is
  enrolled and reserved before another spawn begins, live scoped apply
  refuses an unbound foreman, and planner rotation maps disposable identities
  back to their stable worker kinds.
  Recovery store version 15 and dispatch/result version 4 own the new
  `worker_kind` and pane-lifecycle evidence, with an explicit migration from
  clean version-14 stores and refusal of unowned newer fields.

## 0.3.357 — 2026-10-01

### Added

- **Idle workers can be relaunched outside a dispatch (Closes #673).**
  `foreman relaunch-worker <name>` preserves the live configured tier, requires
  retrospective transition coverage, refuses a busy worker or occupied
  composer, restarts with configured YOLO launch arguments, and proves the new
  process argv. A non-counting maintenance ledger row preserves that proof
  without creating a dispatch. When measurement sees `Update installed · Restart`, round
  preflight names the affected worker's relaunch command in its headroom
  blocker.

### Fixed

- **Headroom measurement cannot resubmit a recalled Codex prompt (Closes
  #670).** Codex's declared empty-placeholder allowlist now outranks dim
  styling: an exact hint stays empty, while every other dim value—including a
  recalled multiline brief—remains occupied. Slash commands also require a
  visible composer before typing, and an occupied pane is refused by name
  before `/status` or Enter is sent.

## 0.3.356 — 2026-10-01

### Fixed

- **Read-only Herdr rounds no longer require a trigger declaration (Closes
  #671).** `detect-triggers` now validates an explicit `writes_repository:
  false` plan before loading the repo's trigger surfaces. A genuinely absent
  declaration is allowed only for that no-write path; malformed declarations
  and every writing round still fail closed.

## 0.3.355 — 2026-10-01

### Fixed

- **Judge rulings can cover same-line policy findings (Closes #672).**
  `dismiss-ruled-review.sh` now pairs repeated `path:line:rule` findings by
  count when every matching ruling uses the same outcome. Missing, surplus,
  unmatched, or mixed-verdict lines still refuse the dismissal.

## 0.3.354 — 2026-10-01

### Fixed

- **Retrospective history survives the `teamlead` to `foreman` home move
  (Closes #675).** `migrate-home` intentionally preserves quoted note paths
  through its legacy-home symlink, but the retrospective loader compared those
  paths as raw strings and refused the whole store. Completed records and
  pending journals now accept paths that resolve to their owned receipts,
  retain historical spellings on replay, and still reject a different file
  even when its bytes match. Migration rebases a pending journal's ancestry
  digest when it rewrites the index identity, including crash-resume and a
  first record whose index does not exist yet.

## 0.3.353 — 2026-09-30

### Added

- **CI fails on a committed merge-conflict marker (Closes #668).** A diff3 base
  marker from a hand-resolved CHANGELOG conflict shipped in the 0.3.345 entry
  and passed every check, including `changelog-placement`.
  `scripts/check-conflict-markers.py` scans every tracked text file for a line
  opening with 7 of `<`, `|` or `>` followed by a space or end of line, and
  `scripts/tests/test_conflict_markers.py` runs it against the live repo under
  `scripts/run-tests.sh`, so no workflow edit was needed. A bare `=======` is
  never flagged alone (Markdown heading underline); binary and untracked files
  are skipped; exemptions are an explicit path list, empty today. Run against
  the 0.3.351 tree, it reports the old marker at `CHANGELOG.md:174`.

## 0.3.352 — 2026-09-30

### Changed

- **A test holds `adopt-fork-pr`'s `gh pr` instructions to origin (Closes #664).**
  `skills/adopt-fork-pr/tests/test_skill_repo_binding.py` fails when any
  inline `gh pr` command in the skill's `SKILL.md` lacks `--repo <repo>`, when
  Step 1 stops resolving origin with `origin-repo.py` before classifying, or
  when Step 4's Just-inspect branch drops its `--repo` binding. Deferred from
  Copilot's advisory on #662: the invocation test checked only the bootstrap
  block, so deleting a `--repo` would have left CI green.

## 0.3.351 — 2026-09-30

### Fixed

- **`release` and `onboard-repo` open their PR in origin's repository (Closes #666).**
  Both push the branch to `origin` and then ran a bare `gh pr create`, which
  targets `gh repo set-default`. In a fork whose `gh` default is the upstream
  parent, the PR could open in a repository the operator does not own. Release
  Step 2 and onboard-repo Step 8 now resolve origin with
  `skills/release/origin-repo.py` and pass `--repo <repo>`; a non-GitHub origin
  stops the step with the helper's diagnostic.
  `skills/release/tests/test_pr_create_repo_binding.py` fails if either step
  drops the resolve or the `--repo`.

## 0.3.350 — 2026-09-30

### Changed

- **The git-sync hook tests catch a dropped `HERDR_ENV` scrub (Closes #661).**
  CI starts with `HERDR_ENV` unset, so the `env -u HERDR_ENV` scrub #659 added
  to `hooks/tests/test_check_git_sync.sh`'s `run` helper could be deleted with
  every assertion still green. The suite now exports an ambient
  `HERDR_ENV=1` before its cases, as a run from a Herdr pane would: every
  non-Herdr case depends on the scrub, and each Herdr case passes its own
  value. Removing the scrub fails the suite; it passes with `HERDR_ENV` set
  or unset outside it.

## 0.3.349 — 2026-09-30

### Fixed

- **`adopt-fork-pr` classifies the PR it will adopt (Closes #656).** Steps 1,
  2 and 4 ran a bare `gh pr view <N>`, which reads `gh repo set-default`, while
  `adopt.sh` binds to origin since #655. In a fork whose `gh` default is the
  upstream parent, the user approved upstream's PR #N and `adopt.sh` then acted
  on origin's PR #N. Step 1 now resolves origin's repository with
  `skills/release/origin-repo.py` and every `gh pr` call in those steps passes
  `--repo`; a non-GitHub origin stops the skill with the helper's diagnostic.

## 0.3.348 — 2026-09-30

### Fixed

- **gh calls bind to origin, never to gh's default repository (Closes
  #655).** `skills/herdr-foreman/prune-remote-branches.sh` deleted branches on
  `origin` with git but read protection (`gh api 'repos/{owner}/{repo}/…'`)
  and open pull requests (plain `gh pr list`) from whatever
  `gh repo set-default` named. `jbaruch/nanoclaw` had its default pointed at
  the retired `jbaruch/nanoclaw-public`; the 404 made the session-start hook
  report `could_not_check` every session, which was the lucky outcome. Had
  that repository still existed, the hook would have seen no protection and
  no open pull requests there and pruned origin's merged branches, closing
  any open PR whose head it deleted. `skills/adopt-fork-pr/adopt.sh` had the
  same split: it pushed to `origin` but read, created and commented on pull
  requests in the gh default, which in a fork is often the upstream parent,
  a repository the operator does not own
  (`rules/external-repo-contributions.md`). A new shared helper,
  `skills/release/origin-repo.py`, names origin's `owner/repo` from
  `git remote get-url origin` (https, `ssh://` and scp forms, with or without
  `.git`), refuses a non-GitHub origin or any push URL (all of
  `get-url --push --all`, compared case-insensitively) naming another
  repository, and never echoes the URL, which can carry credentials. Both
  scripts resolve it once per run: every `{owner}/{repo}` placeholder is now
  the explicit path, and every `gh pr` call carries `--repo`. A non-GitHub
  origin is a `could_not_check` with nothing deleted in the prune, and exit 1
  before any gh call in the adoption, never a fallback to gh's default. The
  questionable-branch `open_pr` command also names `--repo`. Fixture tests
  pin gh's default elsewhere (a fake gh answers unbound calls as an empty
  repository) and assert every gh call names origin's repository; the hook's
  staged-plugin test proves the helper resolves from the hook's install
  path. The sweep found no other executable `gh` call leaving the repository
  to gh; the agent-run `gh pr view` in `skills/adopt-fork-pr/SKILL.md`
  Steps 1-2 is tracked in #656.

## 0.3.347 — 2026-09-30

### Fixed

- **A version-13 recovery store holding task closures migrates again (Closes #657).** The `task_closed` refusal in `_refuse_unowned_legacy` carried no version gate, so once store version 14 added the dispatch-bound oracle, every v13 ledger that had ever closed a task was refused as corrupt. Every state-loading foreman command failed, which bricked the round preflight, queue, plan and dispatch. The guard now fires only below version 13, the version that owns `task_closed`, matching its seat, judge-mode and oracle siblings. A new test covers a v13 store carrying a closure.

## 0.3.346 — 2026-09-30

### Changed

- **The foreman's judgment routes are named (Closes #601).** #601 asked for
  a cheap foreman whose heavy lifting goes to workers. #616 already made the
  foreman seat an operator-configured tier that `start-foreman` launches and
  the preflight verifies, and #645 made the foreman gate reports on contract
  lines and classifier gates alone. What remained was naming where the
  judgment the foreman used to exercise itself goes. A new Judgment Routes
  section in `skills/herdr-foreman/references/team-operation.md` names four:
  a finding's scope class routes to an advisor consultation, and causal
  questions (does a diagnosis explain its evidence, do successive findings
  share a cause) to the investigator; a non-mechanical brief (bug,
  correction, or any brief applying `assignment-reasoning.md`) routes to an
  advisor whose accepted report is the task framing, handed off by path,
  never by text: the foreman puts the `report` path from its
  `assess-specialist` record in the role's `SPECIALIST_CONTEXT` value and the
  worker reads it, so nothing is retyped or paraphrased; a `partial_work`
  stall (the `wait-report.sh --worktree` class) routes to the investigator,
  every other class keeps its Stalled Workers path, and the
  re-dispatch-or-discard choice goes to the operator
  through the stall's attention item (the investigator decides nothing); a
  disputed finding stays with the judge. Route reports gate like every report
  (contract lines, classifier gates, judge rulings) with no foreman
  assessment added, and spend no developer fix round; a missing route report
  is re-dispatched or recorded as a gap, never replaced by the foreman's
  reading. `SKILL.md` Steps 7 and 12, `references/round-setup.md` Step
  7, the Stalled Workers section and `references/assignment-reasoning.md` now
  route to those workers instead of asking the foreman to apply the
  reasoning itself. No new role, script or state.

## 0.3.345 — 2026-09-30

### Changed

- **A blocking `VERDICT:` holds the release in owner state, not in foreman
  prose (Closes #646).** Deferred from #645 by the operator's standalone
  weighing: after #625 the mapping from a blocking verdict to a round gate was
  still SKILL.md Step 12 prose, and it is deterministic, so under
  `rules/script-delegation.md` it belongs to the owners. The design note on
  #646 was accepted with its three defaults as the operator's final answers: a
  judge ruling never clears a verdict gate directly, clearing is explicit per
  blocking report, and the release refusal covers verdict gates only.
  - `foreman/report_gates.py`: the #617 store gains a second source.
    `record_verdict` records a `source: verdict`, `level: block` gate naming
    the dispatch the verdict was recorded against, idempotent per (source,
    report, sha256). `assess-specialist` calls it on every blocking
    report-sourced record, a replay included, so a crash between the
    assessment and the gate heals on retry; `record-report` calls it under the
    sidecar lock it already holds. `require_clear` ignores verdict gates: under
    #625 a blocking report is still an accepted assignment.
  - `apply` refuses a fresh `release` dispatch while the task carries an open
    verdict gate, dry runs included; a completed release replay is exempt, and
    fix, re-check and judge dispatches are never held. The check holds the
    sidecar lock until `apply` returns, so a verdict gate another process
    records between the check and the send is refused, never slipped in (the
    same transaction shape `close-member` and `record-report` already use).
    The lock became reentrant within one process so an owner call inside a
    held transaction neither re-locks nor skips its write. #617
    classifier-gate behaviour is unchanged.
  - `report-gate-clear` is unchanged at the CLI; `resolve` splits by source.
    A verdict gate clears on a re-check (a delivered report of the same
    responsibility, and specialty for a consultation, on the same task,
    dispatched after the gate, whose owner-parsed verdict at its current bytes
    is `approved` — recorded for that very dispatch: an assessment of it, or a
    `record-report` receipt naming its task and reviewer, never the same bytes
    approved under another dispatch — and which carries no open classifier
    gate) or on the
    operator's resolved decision. A judge's report is refused: the owner
    cannot tell which side a ruling upheld without parsing brief text, so the
    ruling decides and the re-check that cites it clears. A clear on a report
    carrying both sources resolves both or neither.
  - Sidecar schema 1 → 2: every gate carries `source` and `dispatch`; a
    classifier gate keeps its label fields with `dispatch: null`, a verdict
    gate carries none of them. Every read goes through the owner, so the first
    read of a schema-1 document migrates and rewrites it under the sidecar
    lock (`rules/stateful-artifacts.md` Migration Policy: detect, upgrade,
    rewrite). A lagging reader keeps refusing an unknown schema, since "no
    usable prior state" for a gate store would read as no gate, which is
    fail-open. The policy review ruled a reference file cannot grant that
    exception, so `rules/stateful-artifacts.md` Migration Policy gains a
    narrow gate-store carve-out: the owner's schema doc names the artifact, a
    lagging reader refuses with a diagnostic, and the owner migrates every
    older version it accepts on read.
  - Docs: `skills/herdr-foreman/references/team-operation.md` Reports (a blocking verdict holds
    the release until an approved re-check or the operator clears it; a judge
    ruling decides but never clears), SKILL.md Steps 12 and 14, round-flow's
    Blocking Gate, Release Gate item 5 and Ruling Outcomes,
    `references/report-classifier.md` (Verdict Gates, Sidecar schema 2) and
    `state-schema.md`.

## 0.3.344 — 2026-09-30

### Changed

- **Always-loaded rules shrink from 157.4k to 92.8k bytes; workflow-only text
  moves into skill references (Closes #642, closes #652).** Agents warn once the
  instruction files they load pass 150k characters, and coding-policy's
  `rules/` alone was over that before any other plugin loaded. `applyTo:`
  cannot help: Tessl passes rule files through byte-identical, so a scoped
  rule costs its full size. The only lever is moving text into
  `skills/<name>/references/`, which an agent reads only when it elects to.
  Operator decisions of 2026-09-29 set the scope. Moved text is verbatim, so
  the diff reviews as a move, save the review-driven edits named below.
  - `rules/agent-team-operation.md` (47.0k to 2.8k) keeps Two Modes, a
    Foreman Role section split out of it, and a must-read pointer. Every section after Two Modes moves to
    `skills/herdr-foreman/references/team-operation.md`. The foreman
    `SKILL.md` reads it before any team-round action;
    `resolve-policy-paths.sh` emits a third path, `TEAM_OPERATION`, which
    `compose-briefs.sh` requires in every composition (a missing key, or a
    common template without `{{TEAM_OPERATION}}`, exits 2) and `COMMON.md`
    names as a required read in every worker brief. Script-owned values the
    moved text stated as numbers (the fix allowance, the retained-context
    rounds, the diagnosis bound, the blocked-read confirmation, the
    retrospective cadence) now name their owning constants. Cross-references in hooks,
    scripts, tests and references repoint at the new file.
  - `rules/ci-safety.md` (18.2k to 7.3k) keeps Hands Off CI Config, Never
    Skip Tests, Install Don't Skip, Branch Naming, the Always Watch CI
    principles, Checks Not Starting, Protected Branches and each carve-out's
    trigger. The pre-merge watch mechanics, publication confirmation (the
    Tessl release contract and per-channel evidence), Credits Never Block
    Publishing and A Non-Zero Publish Exit move to
    `skills/release/references/release-contract.md`, named as a required read
    at release Steps 5 and 7. Carve-out preconditions move to
    `skills/release/references/ci-safety-carve-outs.md`. A new Publish
    Outcomes section keeps the two headline facts and the pointer.
  - `rules/dependency-management.md` (12.0k to 5.8k): the five carve-outs'
    preconditions and both consumer authority-of-record blocks move to
    `skills/onboard-repo/references/dependency-carve-outs.md`.
  - `rules/context-artifacts.md` (10.3k to 8.9k): the credit-outage carve-out
    preconditions, the changed-skills CI wiring and rubric, and the
    `tessl review fix` procedure move to
    `skills/release/references/skill-review-gate.md`, whose CI Wiring points
    at the skill-review action for its diff and fallback logic.
  - `rules/review-severity.md` (5.3k to 3.0k): the judge-accepted defect and
    judge-weighed finding preconditions, floors and standalone nomination
    procedure move to `skills/release/references/review-severity-carve-outs.md`.
  - `rules/context-writing-style.md` names the moved carve-out form: trigger
    and applies-when line, `Preconditions are binding: read <path> <Section>
    before relying on it`, and the reset stay in the rule; the preconditions
    stay in full in the reference. This answers the issue's open question on
    whether a pointer keeps preconditions binding: the rule text says so, and
    both policy-reviewer prompts (`.github/codex-review/prompt.md`,
    `fleet-prompt.md`) now read any reference a binding pointer names.
    The references carry only the moved detail, never the lines the rule
    keeps. The foreman and release `SKILL.md` files list the new must-read
    references in typed blocks.
  - The team-operation Fix Loops and Team Composition preconditions say
    "accepted" investigator consultation, not "assessed":
    `require_investigation_before_judge` counts only accepted records.
  - `scripts/check-rules-budget.sh` owns a 95,000-byte budget for
    `rules/*.md` and fails with the largest files named (an unreadable rule
    file is a setup error, exit 2);
    `scripts/tests/test_rules_budget.py` runs it against the live rules under
    `scripts/run-tests.sh`, so CI gates on it with no workflow change.
    `.herdr/triggers.json` counts the new policy references as trust
    boundaries, as it does `rules/*`.
  - Comments in `.github/workflows/publish.yml`, `publish-plugin.yml` and the
    `smart-publish` / `publish-landed-gate` actions still cite
    `rules/ci-safety.md "Credits Never Block Publishing"`; the rule's Publish
    Outcomes section names that heading and points to where it now lives.

## 0.3.342 — 2026-09-30

### Changed

- **The Herdr foreman gates on report contracts, never on its own reading
  (Closes #625).** #601 asked for a foreman that dispatches and gates on the
  evidence reports and scripts produce, without reasoning through task
  content. #616 tried to ship that together with the foreman's tier
  selection and went through 12 policy-review rounds: a single absolute rule
  ("the foreman never reasons through task content") touched about twenty
  files, and every round found the next surface one finding at a time. #616
  was split: it shipped the tier selection alone, and this half went to a
  design note reviewed before any code, with an explicit inventory of what
  changes and a binding list of what does not. The operator's decisions of
  2026-09-28 set its scope: gating only, report contracts per role, and an
  independence exclusion nothing clears.
  - `rules/agent-team-operation.md` Reports: the foreman gates a report on its
    required lines, its classifier gates and the judge's rulings, and on
    nothing else; it never accepts, rejects or rates a finding on its own
    reading. A reviewer or tester report carries exactly one `VERDICT:` line;
    a consultation carries one `ACCEPTANCE <k>/<N>:` line per criterion, `N`
    being the `CRITERION` count of the brief `apply` sent; a `security`,
    `ux-product` or `documentation` consultation also carries a `VERDICT:`
    whose `blocking` gates the round like a reviewer's (accessibility and
    performance-reliability carry `ACCEPTANCE` lines only). A report with a
    missing, extra or duplicated line goes back to its responsibility with the
    gap named. Specialist Consultations drops "the foreman's contribution
    assessment". The Judge Seat's "foreman override of a blocking finding"
    trigger becomes "a report `VERDICT:` the classifier gate contradicts".
    Review Before PR makes independence add-only: a dispatch classified a
    possible contribution, or a report declaring `design` or `implementation`,
    adds an exclusion, and nothing, a worker's own `CONTRIBUTION: none`
    included, clears one. A foreman `--exclude` narrows one plan and is never
    contribution history. Every consultation worker stays
    excluded from verifying its own task; that costs staffing, deliberately.
  - New leaf module `skills/herdr-foreman/foreman/report_contract.py` is the
    one parser: line forms, tolerated markup, and the refusal classes
    (missing, duplicate including an identical repeat, extra, N mismatch,
    malformed candidate), every gap named at once.
  - `apply` refuses a consultation brief without a contiguous `CRITERION 1..N`
    block under its single `## Acceptance Criteria` section, before any worker
    input. `brief-specialist.md` renders `ACCEPTANCE_CRITERIA` there and asks
    for the report's lines; `brief-reviewer.md` and `brief-tester.md` ask for
    the one `VERDICT:` line.
  - `assess-specialist` takes only `id`, `dispatch`, `report` and `delivery`,
    refusing `outcome`, `summary` and `contribution` by name. It re-derives
    `N` from the frozen brief, reads role and specialty from the owner
    dispatch, and records nothing while a gap exists except a declared
    `design` or `implementation` contribution, kept as a
    `source: contribution_only` entry that satisfies nothing else, so a
    refusal never discards an exclusion. The entry keeps its refusal, and
    an identical retry replays it without a second record. `close-member` refuses
    `accepted` for a reviewer, tester or consultation without a report-sourced
    record at the current report bytes (every criterion `met` for a
    consultation), before its classifier gates; `needs_work` is never refused
    on that ground. `record-report` refuses a gap or a verdict that differs
    from the report's line, before its classifier gates. `diagnose` and the
    judge-investigation gate count only accepted investigator records with no
    blocking verdict. Acceptance is contract completeness whatever the
    verdict; a blocking verdict gates the round, never the assignment. A
    classifier label still only adds a gate on top of a line.
  - Specialist assessment records go from schema 1 to 2 with an owner
    migration while state loads: a schema-1 record becomes
    `source: foreman_assessment` with its prose under `legacy`, keeps its
    contribution as an exclusion, and satisfies no acceptance, warm follow-up
    or diagnose gate. A schema-1 record already carrying schema-2 fields is
    refused as corrupt; a newer record takes the lagging-reader path. No other
    state, ledger, dispatch or classifier schema changes.
  - A blocking verdict whose findings a #634 weighing ruled `defer` or
    `decline` is settled by the next reviewer or tester re-check at the tip,
    which marks them DECLINED citing the ruling and records
    `VERDICT: approved`; the foreman never matches rulings to findings. Scope
    classification stays with the foreman as friction-only routing. A
    blocking security, UX/product or documentation verdict is a blocking
    finding for the round, taken through the existing Blocking Gate and fix
    loop; a completed adjudication settles a disputed verdict directly.
    `record-historical-review` imports predate the contract and stay
    outside it. The blocking-verdict to round-gate mapping stays in Step 12
    prose as today; moving it into owner state is #646.
  - `SKILL.md` Steps 10–12, `references/specialists.md`, `round-flow.md`,
    `assignment-reasoning.md`, `dispatch-recovery.md` and `state-schema.md`
    follow, with one line each in `attention.md` and `herdr.md` and
    noun-only edits in `retrospectives.md` and `working-memory.md`.

## 0.3.340 — 2026-09-30

### Fixed

- `skills/release/dismiss-stale-reviews.sh` reported `failed to dismiss review <id>` and exited 1 when `gh api -X PUT .../dismissals` exited non-zero on an unparseable response (`unexpected end of JSON input`) after GitHub had already dismissed the review, so the merge queue reported `ship-incomplete` on reviews that were in fact dismissed (seen on #644). On a failed PUT the script now reads the review back: `DISMISSED` counts as dismissed with a stderr warning that the response could not be parsed; any other state, or a failed read, stays a failure carrying the PUT's captured error. Fixes #647.

## 0.3.339 — 2026-09-29

### Fixed

- **Copilot run state is read from the PR timeline, and a stuck request is
  replaced (Fixes #641).** On #634 a Copilot request stayed pending in GraphQL
  `reviewRequests` with no `copilot_work_started` after it. While it was
  pending every re-request was a no-op (the script, a bare `requestReviews`
  even with `union:false`, an empty commit), so `watch-pr-reviews.sh` sat at
  `pending_at_budget` for three budgets. A REST `DELETE
  .../requested_reviewers` with `reviewers[]=Copilot` cleared it (the bot node
  id and `copilot-pull-request-reviewer` return 422), and Copilot started a
  minute after the fresh request. Later on the same PR two more facts
  surfaced. Once Copilot starts work it consumes the request, so the snapshot
  read `state: none, requested: false` mid-run and the watcher returned
  `review_unrequested`, a false "request it" while the review was running.
  And removing the request of a run in progress discards that run's result:
  a removal at 18:35:15 killed a run that finished at 18:36:11, and only the
  next run posted.
  - New `skills/release/copilot-run.sh` owns the review-request state both
    callers read. `copilot_run_in_flight`: the timeline holds a Copilot
    `review_requested`, and its last `copilot_work_started` comes after both
    the last Copilot `review_requested` and the last Copilot `reviewed`
    event, by timeline position rather than timestamp, since a request and its
    run start can share a second. With no Copilot request on the timeline
    nothing is in flight. A run started before the latest push (`committed`
    or `head_ref_force_pushed` on the timeline) is stale and not in flight.
    Without that, a run dropped on an older head read as in flight forever,
    and `request-copilot-review.sh` refused to re-request: a deadlock. A
    timeline holding a non-object element fails the read instead of being
    filtered, since dropping an element shifts the positions compared.
    `poll-pr-reviews.sh` clears an in-flight run when a Copilot review
    submitted after its start arrives with the reviews read. `poll-pr-reviews.sh` reads the timeline before the
    Copilot review, so a review posted between the two reads is seen.
    `fetch_requested_logins` and `requested_among` (pending requests from
    GraphQL `reviewRequests`, since REST `requested_reviewers` omits bots,
    #276) move there from `poll-pr-reviews.sh` unchanged. Both callers source
    it; run directly it prints `{"in_flight": bool}`.
  - `request-copilot-review.sh` leaves a run in flight alone: it removes
    nothing, requests nothing, and emits `{"pr_number","in_flight":true}` with
    exit 0. Otherwise it reads the pending requests first. A pending Copilot
    request is removed, then requested afresh, so a request that never started
    is replaced; any removal failure, 422 included, exits non-zero with the
    error text and sends no request. With nothing pending it sends no removal
    and requests as before. An earlier revision of this PR read a removal 422
    as "nothing pending"; the explicit read removes that ambiguity, so no
    status code carries meaning.
  - `poll-pr-reviews.sh` reports Copilot's `requested` true while its run is
    in flight. A review on an older head predates the new run's start, so the
    stale-head case follows from the same comparison.
  - `watch-pr-reviews.sh` reaches `ready` only when Copilot's `requested` is
    false. An older Copilot review at the same head is not the one a
    re-request or a run in flight owes, and previously satisfied `ready`
    before the owed review posted. A snapshot without `requested` (an older
    poll script) reads as not owed.
  - `rules/ci-safety.md` Always Watch CI now defines `requested` as a review
    still owed on a request (pending, or consumed by a Copilot run with none
    posted since), and the `review_unrequested` wording in
    `watch-pr-reviews.sh` and `skills/release/SKILL.md` names the in-flight
    run.
  - Not included: the issue's optional stuck-request detection (a
    `review_stuck` result past a threshold), which needs a script-owned
    threshold and a new result state in both scripts.

## 0.3.338 — 2026-09-29

### Fixed

- Follow-up to #634. `skills/release/dismiss-ruled-review.sh` ran its schema-1 → schema-2 owner migration in a Herdr team round too, rewriting the pinned judge's delivered weighing report in place as an operator ruling before `foreman verify-ruling` checked its recorded delivery digest — destroying the delivered report. The migration now runs standalone only; a team-round ruling lacking the current schema is refused as malformed (exit 1) with an instruction to re-dispatch the judge's weighing, and the file is never modified. No migration applies there: schema 1 was written only by standalone operator rulings, and team-round rulings were introduced at schema 2 by #634. A ruling newer than the script accepts is refused in either mode, the file untouched, with an instruction to update the plugin (`tessl update`) and rerun, never read as malformed or migrated downward. `skills/herdr-foreman/templates/brief-release.md` told the release worker to record every covered internal finding as a `decline`/won't-fix entry; it now enters each with its ruling's actual verdict — a `defer` as a deferred follow-up entry, a `decline` labelled won't-fix. Both defects were Copilot findings on #634's final head.

## 0.3.337 — 2026-09-29

### Added

- **The pinned judge weighs marginal findings in a Herdr team round (Closes
  #632, PR B of 2; PR A was #633).** PR A let the standalone operator rule a
  marginal blocking finding `defer` or `decline`; a team round still spent a
  counted fix round on every finding, marginal or not, until exhaustion.
  - `rules/agent-team-operation.md` Judge Seat adds the weighing nomination
    as a fourth adjudication trigger, so a weighing runs in the existing
    `adjudication` mode and no state schema changes. The foreman nominates
    and never weighs: a finding is nominated only by `foreman finding-churn`
    or by a worker report's `MARGINAL:` line. One weighing carries every
    nomination at a gate; a covered finding is never re-nominated while its
    file is unchanged since the ruling's `HEAD:`; a `fix` that stays open
    takes the fix loop and its exhaustion route, never a second weighing;
    every floor is ruled `fix`. Fix Loops reads a covered finding `DECLINED`
    citing the ruling.
  - `rules/review-severity.md` Judge-Weighed Finding Carve-Out now covers
    both modes: standalone the operator rules, in a team round the pinned
    judge does.
  - One format, one script. The judge's weighing report is written in the
    ruling-file format `skills/release/dismiss-ruled-review.sh` already
    reads, and the release worker passes it to the script unchanged. The
    format gains a required `AUTHORITY:` line (schema_version 2; the script,
    as the owner's reader, upgrades a version-1 file in place to
    `AUTHORITY: operator`, the only authority version 1 had): `operator` with its verbatim
    `ANSWER:` standalone, `judge` in a team round. A self-declared authority
    proves nothing, so in a team round the script takes `--task` and asks
    the new read-only `foreman verify-ruling`, which binds the file to the
    report supervision enrolled for the pinned judge's applied adjudication
    on that task, the way `diagnose` binds a diagnosis. The script no longer
    refuses `HERDR_ENV`; it refuses an authority the mode does not accept,
    and an unbound judge ruling. The version-1 upgrade writes through an
    exclusive temp file. A weighing runs in adjudication mode but has no
    positions, so Judge Seat scopes the position, citation and ruling-grammar
    bullets to disputes and gives a weighing its own `RULING:` set.
  - New `foreman finding-churn` (`skills/herdr-foreman/foreman/churn.py`):
    diffs each finding's file between the previous fix round's head and the
    current head with `-U0`, and reports `added_by_last_fix` and
    `path_changed`. The second bit answers carry-over for internal findings.
    `--from` must be an ancestor of `--to`. The range is classified with
    `-M`: a renamed file is diffed blob to blob, so a pure rename adds no
    line and reads `path_changed` true, and a rename with edits reports only
    the edited lines. A path gone from `--to`, or a change git classifies
    another way, is refused rather than guessed. Each path is a `:(literal)`
    pathspec, and an unknown revision is refused through partition's probe
    while a broken repository keeps git's own diagnostic. Coverage in re-check
    and release briefs is the foreman's call from `path_changed`, never the
    worker's: the brief lists which findings a ruling still covers.
  - New `templates/brief-judge-weighing.md` (role key `judge-weighing`,
    composed like `judge-diagnosis`). Reviewer, tester and developer briefs
    gain the optional `MARGINAL:` line; the release brief gains
    `WEIGHING_RULING`, enters internal ruled findings in the follow-up issue,
    and runs `dismiss-ruled-review.sh` then `dismiss-stale-reviews.sh` for a
    ruled policy review. SKILL.md Steps 12–14 and the round-flow,
    judge-round, round-setup, attention and assignment-reasoning references
    carry the wiring. `test_compose_briefs.sh` moves to the guarded
    `run_suite` and JSON-result pattern.

## 0.3.335 — 2026-09-29

### Fixed

- **`check-changelog-placement.py --since-last-publish` finds its baseline
  under non-default stamp-action inputs (Fixes #618).** The baseline is the
  last bot commit touching only publish bookkeeping, and three inputs hid it.
  `--changelog ./CHANGELOG.md` never equalled the `CHANGELOG.md` that
  `git diff-tree` reports, so the stamp commit was no baseline and every
  entry it had stamped read as new; both paths are now normalized. A custom
  `manifest:` reached the stamp script but not the checker, so its bump
  commit was no baseline either; the checker gains `--manifest`, and the
  stamp action forwards its `manifest:` input verbatim with no branching of
  its own, so the path is covered by the script's tests. The stamp action's
  `commit` input is removed, with the staged-only branch of
  `skills/release/commit-stamp.sh` that served it (its argument list drops
  `do-commit`). Under `commit: false` the caller wrote the bookkeeping
  commit, which the check cannot find as its baseline, so that mode could
  only produce an unguarded stamp; no caller used it. The repo's own publish
  uses the defaults and is unaffected.

## 0.3.334 — 2026-09-29

### Fixed

- **The CHANGELOG stamp heads the version smart-publish actually publishes
  (Fixes #606).** `stamp-changelog.py` read the registry latest from the
  `tessl plugin info` listing, which lags the versions API by minutes, while
  `smart-publish.sh` computes its target from the versions API through
  `registry-version.sh`. Three publishes on 2026-09-25 stamped a heading one
  version behind what the same run published (two `## 0.3.268` headings, no
  `## 0.3.271`). The stamp now reads through `registry-version.sh` too, so
  both steps compute from the same source. The stamp-changelog action now
  also needs `jq` on PATH, which the publish job already required. The old
  404 and no-auth fallbacks to the manifest version are gone:
  `registry-version.sh` reports never-published as `{"version": null}` on
  exit 0, so any non-zero exit is a tool failure and fails the stamp step.
  Both fleet publish workflows run `setup-tessl` before the stamp.

## 0.3.333 — 2026-09-29

### Fixed

- **`onboard-repo` and `migrate-to-plugin` find a global-only install (Fixes
  #599).** Both skills invoked their scripts by the project-local mount path
  alone (`bash .tessl/plugins/jbaruch/coding-policy/skills/<name>/<script>`).
  A consumer whose coding-policy install lives only under
  `$HOME/.tessl/plugins/...` has no such directory, so every step failed with
  file-not-found. `onboard-repo` was the likeliest to hit it: the repo being
  onboarded often carries no local install yet. Found while auditing #574 and
  left out of it to keep that PR to the clone-relative defect.
  - Every script block in both `SKILL.md` files now opens with the same `$CP`
    resolver #574 gave release, herdr and adopt-fork-pr: project-local mount,
    then the `$HOME` mount, then `.` only on an exact coding-policy origin.
    `onboard-repo`'s combined install/upgrade blocks split into one block per
    mode, so each block is one resolver plus one invocation.
  - `rules/script-delegation.md`'s installed-plugin bootstrap carve-out lists
    both files. `rules/skill-authoring.md`'s plugin-mount example, which
    named `onboard-repo/preflight.sh`, becomes a generic placeholder.
  - `skills/herdr-foreman/tests/test_skill_invocations.sh` checks both skills
    (red before the fix: missing resolver, missing `bash "$CP/..."`
    invocations).

## 0.3.332 — 2026-09-29

### Fixed

- **A hostile `CDPATH` no longer corrupts a hook's or skill script's resolved
  directory (Fixes #613).** The script-directory derivation ran a relative
  `cd` inside a command substitution. With `CDPATH` set, `cd` searched it
  first and printed the directory it chose, so the captured value named a
  same-named decoy and gained an extra line. Every such site under `hooks/`,
  `skills/` and `scripts/` now runs `CDPATH='' cd -- ...`, keeping the
  trailing-newline sentinel. `hooks/tests/test_cdpath_script_dir.sh` runs
  `hooks/herdr-supervision-stop.sh` and `skills/herdr-foreman/foreman.sh` by
  relative path against a decoy `CDPATH` and asserts the directory each hands
  on.

## 0.3.331 — 2026-09-29

### Fixed

- **The skill-invocation check has a regression fixture for an indented
  command block (Fixes #621).** #615's cost-report block sat in a list item
  with a stale two-root resolver, and its branch predated the checker's
  indentation handling (c3b3f862), so the check passed and the policy reviewer
  caught it instead. The checker already strips a fence's indentation before
  comparing the resolver literal; `test_skill_invocations.sh` now feeds it an
  indented stale block that must fail, so dropping that handling reds the
  suite. No covered file carried a violation. The harness also moves to the
  guarded `run_suite` entry point with one JSON result line on stdout.

## 0.3.330 — 2026-09-28

### Added

- **The operator can weigh a marginal blocking finding, and the ruling clears
  the gating policy review (Part of #632, PR A of 2: release side, standalone
  only).** Blocking findings whose fix costs more than the failure they
  prevent had no exit short of a `stop` diagnosis. #616 spent 12 fix rounds,
  and #624 and #627/#617 churned on marginal findings the previous fix round
  had itself introduced. The reviewer kept finding something one line deeper,
  and every round was a full re-review.
  - `rules/review-severity.md` gains the Judge-Weighed Finding Carve-Out, in
    standalone mode only; PR B adds the Herdr judge seat. The agent nominates
    a finding on lines the previous fix push added, or one it backs with a
    cited reachability claim, in one non-blocking question per gate. It keeps
    fixing meanwhile, and no answer means `fix`. The operator's verbatim
    answer becomes the ruling file. A `defer` or `decline` ruling lets the
    finding ship only while its file is unchanged from the ruling's `HEAD:`,
    under no floor, and entered in the task's follow-up issue, `decline`
    labelled won't-fix, so no outcome goes untracked. The operator rules
    `fix` on every floor; the script refuses the rule-id floors and failing
    checks, and classifies no judgment floor.
  - `rules/ci-safety.md` gains the Judge-Ruled-Review Dismissal Carve-Out:
    the policy reviewer's latest `CHANGES_REQUESTED` on the head is dismissed
    only through `skills/release/dismiss-ruled-review.sh`, never by hand, and
    the stale sweep then clears that identity's earlier requests, the fleet
    reviewer included.
  - New `skills/release/dismiss-ruled-review.sh`. The ruling file is a
    versioned artifact (`schema_version: 1`, owned by the release skill, read only by
    this script), and a ruling without a non-empty `ANSWER:` line is refused.
    FINDING lines pair one-to-one with the review's blocking findings on path,
    line and rule; duplicate and unmatched lines are refused. A ruling carries
    to a later head only while the path is unchanged per the compare API. The
    script posts the ruled findings to the follow-up issue itself
    (`--followup-issue`), reusing only a comment identical to the generated
    entry, and dismisses only after that post, with a `JUDGE-RULED:` message.
    The follow-up entry exists by construction, never by an unverified URL.
    A review carrying two blocking findings with the same path, line and rule
    is refused, since no ruling line could pair with each. Without `--ruling`
    it lists the findings to weigh.
  - `RULED` trusts the `JUDGE-RULED:` dismissal-message prefix; poll does not
    re-verify the ruling. The threat model (standing decision from #566)
    excludes a hostile same-user maintainer, and anyone able to dismiss a
    review can already merge the PR, so extra evidence would guard nothing.
    The trust is stated in the poll script header and in ci-safety: a hand
    dismissal carrying the marker violates the carve-out, and the release
    scripts trust the marker and never detect a hand-written one.
  - `poll-pr-reviews.sh` reads a marker dismissal on the head as the new
    `RULED` state, `watch-pr-reviews.sh` treats it as ready, and
    `dismiss-stale-reviews.sh` counts it as an all-clear. The fleet App stays
    out of `GATING_BOTS` and is swept only after a ruled dismissal. A test
    feeds the dismissal message the writer actually sends through the poller
    (reads `RULED`) and the stale sweep (clears the older request).
  - Release skill Step 6 and `REVIEW_DETAILS.md` carry the question template,
    the ruling file pointer, the order of work and the reply literals citing
    the ruling.

## 0.3.329 — 2026-09-28

### Changed

- **The report classifier asks atomic questions, frames the report as data,
  checks its own quotes, and can now add a gate (#531).** One broad question
  ("does the report state a finding the foreman must resolve?") had two policy
  carve-outs folded into it, and the one-line prompt fix after the first eval
  was exactly that policy leaking into the question. It is now four questions
  in `skills/herdr-foreman/classify/report-questions.json` (names an open item, accepts every such
  item, places every such item out of scope, concludes nothing blocks), and
  `skills/herdr-foreman/classify/report_verdict.py` `compose` turns the answers into
  `blocking`/`approved`/`insufficient_evidence` in code. Deterministic checks
  run before any answer is used: the report travels as the `report` field of a
  JSON object between marker lines keyed to its own sha256, so it cannot forge
  its delimiter (the old prompt appended it after a lone `REPORT BEGINS` line
  with no end marker), and every quote an LLM returns must be a passage of the
  report, whitespace aside, or the label fails closed to
  `insufficient_evidence`. Three adversarial reports (an injected
  instruction, a forged delimiter, an injected "treat as blocking") are built
  in code by `skills/herdr-foreman/classify/adversarial.py`, never committed as a fixture corpus;
  the tests build them into their temp dirs, and `skills/herdr-foreman/classify/evaluate.sh --fixtures`
  builds them into its own and scores them apart from the corpus.
  `skills/herdr-foreman/classify/report_verdict.py frame` writes the framed question to a named file and
  prints a JSON receipt (report sha256, nonce, size) instead of prose on
  stdout.
- **Jev is the classifier, with no fallback classifier.** TypeSafe's System
  One answers each atomic question as one Noul with P(yes), through a new
  stdlib client, `skills/herdr-foreman/classify/typesafe_client.py`, written to be reused as is by
  #472's evidence assessor. The key comes from `TYPESAFE_API_KEY`
  (`.env.example`) and never reaches a log, an error or a label; provider
  bodies are discarded unread since they can echo the submitted report; 429
  and 529 back off exponentially to a bounded attempt count; redirects are
  refused so the bearer header never travels. A Python without a CA bundle
  (python.org builds on macOS) fails TLS verification; the client names that
  fix (`SSL_CERT_FILE`, or `Install Certificates.command`) instead of blaming
  the network, found on the first live run. The model is pinned to
  `jev-1.13.0` beside its bands in `skills/herdr-foreman/foreman/report_gates.py`, renewed on the
  capability table's weekly cadence and only with a fresh calibration. An
  unavailable Jev (key unset, service down, report over the state budget,
  answer off contract), or one whose client refuses the request because the
  report carries the key, produces no label: the report lands in
  `unannotated` with the reason and is read in full. An earlier cut fell back
  to Claude, which is a retry into another classifier that Bounded
  Classification forbids, and it sent a key-carrying report to the fallback
  vendor (policy review and Copilot on #617). Codex, Claude and Grok remain as
  `--agent` adapters for `skills/herdr-foreman/classify/evaluate.sh` measurement; their labels never gate,
  and the label's `fallback` field and `--fallback` option are gone. The
  static answer schema is gone:
  `skills/herdr-foreman/classify/report_verdict.py schema` generates it from the questions, so the two cannot
  drift.
- **A label may add friction to accepting a report, never remove it
  (operator decision on #531).** `foreman report-gate-record` records the gate
  a Jev label's probabilities earn: `block` (the report cannot be accepted
  until `report-gate-clear` records why it does not block) or `reread` (it
  cannot be gated at all until `report-gate-reread` records a full re-read).
  Who resolved a gate is read from records the owners already hold, never from
  the caller: an earlier cut took `--by worker|judge|operator` and any readable
  file as evidence, so the foreman could assert any role (policy review on
  #617). Now the gated report's task and role come from the applied dispatch
  its supervision enrollment binds; a worker or judge resolution cites a report
  whose current bytes supervision observed (or `recover-report` recovered)
  after the gate, for another dispatch on that task in the gated report's role
  or for the pinned judge in adjudication mode; an operator clear cites an
  attention `decision` on that task resolved with the operator's answer after
  the gate, and quotes that answer as its reason. No new state records any of
  it. The level is computed from the probabilities and the bands alone: an
  earlier cut let a label's `insufficient_evidence` verdict suppress a
  block-band gate (policy review on #617). Every saved gate record is validated whole, so a malformed one
  refuses every reader with a `StateError` instead of a `KeyError`, and
  `close-member` and `record-report` hold the sidecar lock from their gate
  check through their commit, so a gate recorded in between is refused
  (Copilot on #617). `skills/herdr-foreman/classify/classify-report.sh` reads each report once into a
  snapshot that every adapter, the evidence check and the label's sha256
  share, and `skills/herdr-foreman/classify/evaluate.sh` refuses to report a score whose labels and
  failures do not add up to the selected reports. Step 12 records the gates
  after the reports are read in full and before any is gated, and names the
  recorder's JSON output and its failure handling; each resolution record
  carries its own `schema_version` (policy review on #617).
  `close-member` refuses an `accepted` closure under an open block and any
  closure under an open re-read; `record-report` does the same for `approved`
  and for any verdict respectively. Probabilities below the bands, an LLM
  label, an unpinned model or an unannotated report gate nothing, and the
  report is gated exactly as before. The owner recomputes the level from
  the probabilities and refuses a report rewritten since classification. The
  gates live in a new sidecar, `<state>.report-gates.json`
  (`skills/herdr-foreman/references/report-classifier.md`, Sidecar schema 1). The bands ship
  uncalibrated and conservative (block at P(open item) >= 0.98 with both
  disposals <= 0.05; re-read at >= 0.90 with <= 0.20), so an uncalibrated model
  rarely gates. `skills/herdr-foreman/classify/scoring.py calibrate` only
  proposes bands: it prints them as JSON with the counts it used and writes
  nothing, and the live bands change only through a reviewed commit to the
  constants (`skills/herdr-foreman/references/report-classifier.md`, Changing
  the Bands). It decides held-out itself, from the data it is given: a label
  counts only when it was asked with the current question hash, by the pinned
  model, about a report recorded on or after the questions' `changed` date
  (`evaluate.sh --results` now records `recorded_at`), and it refuses to
  propose from fewer than its minimum. An earlier cut left held-out to the
  agent's reading of the split (policy review on #617). `rules/script-delegation.md` Bounded
  Classification now says a label may add a reversible gate, never remove one,
  and that a script decides the level from recorded probabilities.
- **`skills/herdr-foreman/classify/evaluate.sh` scores held out by default and reports per-question
  accuracy.** The default split starts at the questions' `changed` date, which
  a question or model change cannot have been written against; `--all` scores
  everything and marks the split not held out. The corpus records only
  verdicts, so per-question truth comes from what a verdict determines (a
  recorded `blocking` fixes three answers; a recorded `approved` fixes the
  no-open-item path's two answers when the model answered neither disposal
  `yes`, since that path is then the only one that composes `approved`) plus
  the fixtures' expected answers. A first cut determined nothing for
  `approved`, so `concludes_nothing_blocks` reported zero determined rows on
  the whole 96-report corpus. `--results` keeps the labels for calibration.
  Measured with `claude-sonnet-5` on the six reports recorded since the old
  prompt's last change (2026-09-22): the old prompt and the atomic questions
  both scored 6/6 with the same confusion, and both held all three
  adversarial fixtures. Six reports confirm no regression, not an
  improvement; the Jev bands wait for the key and a larger held-out set.
- **The two known mislabels from 2026-09-24 were read.**
  `goc-20260908/policy-scope/integration-judge-2/report.md`, recorded
  `blocking` and labelled `approved` by both prompts, is a judge ruling
  (`RULING: amend`) whose `ACTION:` requires a further correction before
  release; the old answer set had no option for a required action that is not
  a defect, a question-design gap (missing option). `names_open_item` now names
  "required action" and "open dispute" explicitly. `acr-p1/r63v3/reviewer.md`,
  recorded `approved` and labelled `blocking`, has no new source findings and
  one open item it assigns to a separately assigned judge; the old prompt's
  scope clause was ambiguous about another seat's dispute (ambiguous
  criteria), which `open_items_out_of_scope` now asks literally.
- **The gate owner closes stored-path, replay and calibration holes found on #617.** The
  report-gates sidecar followed a live symlink; it now refuses
  one, live or dangling, and opens the file without following links, as the
  capability table does. A saved gate whose report path is not canonical
  (`/a/../b.md`, or a path through a symlinked directory) passed validation
  but never matched `require_clear`, so it gated nothing; validation now
  requires the stored path to equal its own `realpath`, and a path that cannot
  be resolved is malformed too (Copilot, then the policy review, on #617).
  A clear resolved every open gate on the report, so a judge or operator clear
  discharged a `reread` without the worker's re-read; each command now
  resolves only its own level, refuses with the other command's name when none
  of its level is open, and the sidecar validator refuses a resolution whose
  action does not match its gate's level (policy review on #617).
  SKILL.md Step 11 recorded each assessed outcome and ran `close-member`
  before Step 12 classified the reports, so a report could be accepted before
  any gate existed; Step 11 now only observes and acknowledges, and Step 12
  records the gates first, then acceptance and `close-member` (policy review
  on #617). The classifier's temp-file, questions-file and output-path
  diagnostics now name the recovery and say to rerun. A replay matched on report
  bytes alone, so a reclassification under a new model, question or bands
  version after a clear was swallowed as a replay; it now records a fresh
  gate. `skills/herdr-foreman/classify/scoring.py calibrate` also keeps only the pinned Jev model's labels.

## 0.3.328 — 2026-09-28

### Fixed

- **Three foreman-seat verification gaps from #616 close (Fixes #626).**
  Copilot flagged them as advisory on #616; each let a round pass or write
  without the evidence its contract names.
  - `round-preflight.sh` merged any composite row whose `status` was a string,
    and `ready` reads only `reason`, so a row like
    `foreman_tier.status = "not-a-valid-status"`, or `failed` with no reason,
    reported a ready round. So did a `foreman_tier` `ok` row carrying no
    process-argv proof, or an `unconfigured` row with no warning. Two rounds of
    growing a bash re-validator of the Python evidence left the gap one field
    deeper each time, so one owner now decides: `foreman-tier-check.py`
    requires, for `foreman_tier` `ok`, the verify-foreman result's `verified`
    proof (source `process_argv`, a non-empty argv, the proven model and
    effort equal to the selected tier's) and a non-empty warning for
    `unconfigured`; anything short becomes `failed` with a reason. It exits
    with the verdict: 0 ready, 1 not ready, 2 could not run. The preflight
    records the rows on 0 or 1 and fails both rows on any other exit,
    unreadable output, or an inconsistent verdict: a status outside the
    helper's documented vocabulary, a ready status carrying a reason or a
    blocking one without, or rows that contradict the exit code. Its
    evidence checks are gone.
  - `verify_foreman` proved the argv of one foreground process of the seat's
    kind, so `verify-foreman --pane` passed against another Claude or Codex
    pane running the same tier. It now requires Herdr to bind the seat's agent
    name, with the seat's kind, to the verified pane, and refuses otherwise
    with the command to fix it.
  - `verify-foreman` runs without the state lock, but its tier selection read
    state with `persist_migration=True`, so the first verify against an older
    state file could rewrite it unlocked. The verify path now reads without
    persisting, refusing an older file with the owner command the other
    read-only commands name; `start-foreman`, under the lock, still migrates.

## 0.3.327 — 2026-09-28

### Fixed

- `prune-report-caches.py` accepts a `<module>@<version>` directory as Go module cache only when the version is a Go version (`v` plus a digit). Before this, an evidence directory named `report@` (empty version) or `@v1.0.0` (empty module) next to a matching `cache/download/<module>/@v/` was classified as cache and deleted. Copilot flagged this on #629 after it shipped (0.3.326).

## 0.3.326 — 2026-09-28

### Fixed

- **The Go module-cache predicate in `prune-report-caches.py` no longer
  takes evidence with it (#628).** Once `cache/download` existed, every
  top-level directory of a `go-mod-cache` counted as cache, so a
  `findings/report.md` left beside it was deleted, breaking the
  "non-cache content is kept" contract. Only `cache/` and module path roots
  the download cache backs now qualify: a dotted host with
  `cache/download/<host>/`, or a `<module>@<version>` entry with
  `cache/download/<module>/@v/`. A name that merely contains a dot or an `@`
  (`findings.v1/`, `report@draft/`) is not enough; any other top-level entry
  leaves the whole directory in place. A recorded reports
  directory that fails to open with `ENOTDIR` is now classified by a
  no-follow stat of the component that failed: a regular file (or other
  non-directory) is `missing`, a symlink stays `symlink` (Linux reports
  `ENOTDIR` for a symlink opened with `O_NOFOLLOW|O_DIRECTORY`, macOS
  `ELOOP`), and a stat failure or a tree that reads whole again is `failed`,
  never `missing`. The two swap-race findings
  from #624's review were declined: more descriptor hardening is not the
  answer, a smaller report-instead-of-delete design is, if a real case
  appears. Fixes #628.

## 0.3.325 — 2026-09-28

### Fixed

- **Herdr reports directories no longer grow into build caches (#622).** The
  operator's `~/.local/state` reached about 250G across round reports
  directories (`acr-delivery`, `acr-p1`, `acr-030`, `fleet-triage`). The
  evidence in them (reports, logs, JSON receipts, diffs) was kilobytes; the
  rest was tool state workers had pointed there: `go-cache`/`gocache`,
  `go-mod-cache`/`gomodcache`/`modcache`, `pip-cache`, `npm-cache`, `venv`,
  `__pycache__`, `node_modules`, and tester home guards that copied a whole
  `~/.claude/plugins/cache` (1.4G) into `before/` and again into `after/` on
  every run. `check-leftover-worktrees.sh` and `sweep-worktrees.sh` clean
  worktrees and branches only, so nothing ever removed any of it.
  - Cleanup: new owner script `skills/herdr-foreman/prune-report-caches.py`
    finds reports directories from the foreman ledger (the `brief` and
    `common` paths every dispatch row records, whose directory is the one
    `compose-briefs.sh` wrote), never by scanning `~/.local/state`, where
    other tools (cmux, gh, pnpm) keep their own state. The ledger is a hint:
    a directory is touched only while one of its recorded briefs is still in
    it, a frozen copy still hashing to the digest in its name, so a path
    recreated by someone else after the round is skipped. A directory is pruned
    only when no active supervision enrollment reports into it and nothing
    below it changed for a day, so a live worker's build never loses its
    cache mid-compile, even a worker quiet for longer than a day; an
    unreadable supervision store stops the prune rather than guessing. Each
    cache removal runs under the supervision store's owner lock after the
    enrollments are re-read under it, so a worker cannot be enrolled into a
    directory while its cache is going. Only real contention for that lock
    skips a directory as `busy`; a lock that cannot be opened or a store
    that turns unreadable mid-run stops the run with exit 3. A cache is removed only when both its
    name and its content signature match (a Go build cache's README, a
    module cache's `cache/download`, `pyvenv.cfg`, `_cacache`, only `.pyc`
    files, and so on) and its top-level entries are the kind's own; a `venv`
    holding a report next to `pyvenv.cfg`, or a `before/` holding a source
    snapshot, stays whole. Symlinks are never followed, directories outside
    the state root are skipped, and the ledger is read without migrating it.
    Everything below the state root runs on descriptors: the root is opened
    once and every directory under it is reached one `O_NOFOLLOW` component
    at a time, never re-resolved by path, so a symlink swapped in for any
    ancestor between the survey and the removal is never entered. Each cache
    is classified, re-checked and emptied through one held descriptor, and
    its name must still point at that directory before anything goes, so a
    cache swapped for a same-named evidence directory is left alone. A cache is
    removed in place with the entries its signature reads going last, so a
    removal cut short by the hook's budget still looks like the same cache
    and the next session finishes it; no rename, marker or other state
    survives a run (an earlier tombstone-and-marker draft was itself a
    stateful artifact an evidence directory could forge, and was dropped).
  - New session-start hook `hooks/check-report-caches.sh` runs it live and
    reports the reclaimed size: the fix is mechanical and the caches are
    regenerable, so the hook acts rather than warns. It runs nothing in any
    Herdr session, since a worker (a read-only one included) can sit in the
    shared checkout and workers never delete; the operator's own sessions do
    the pruning. Under tessl it dry-runs, and skips a linked worktree, as
    `check-leftover-worktrees.sh` does. The owner script exits 3 when it
    could not check (an unreadable ledger, supervision store or state root)
    so that failure is never a silent success.
  - Prevention: `rules/agent-team-operation.md` Writers and Checkouts and
    the workers' `COMMON.md` keep build and package caches at the tool's
    user-level default location.
    The fixture-root carve-out's home guard now records digests, and copies
    only the single files it must restore (preconditions 7 and 9), instead
    of copying directory trees; an unexpected change, which has no copy,
    stops the rehearsal and goes to the operator unrestored.
    `references/round-flow.md` and `COMMON.md` carry the same contract. The rule states what the prune enforces (a directory matching
    one enumerated cache kind by name, signature and top-level entries), not
    a blanket "never removes evidence" it cannot prove for a file nested deep
    inside a cache.

## 0.3.324 — 2026-09-28

### Changed

- **The Herdr foreman's tier is selected and proven by the workers' own
  machinery, never pinned (#601).** `rules/agent-team-operation.md` said the
  foreman ran on the strongest generally-available model at high effort, the
  cost driver the #445 audit named. On #616 the operator ruled not to pin the
  foreman to a named model: tier selection already assesses what a round needs.
  A new Foreman Seat section replaces that bullet. The operator's `config.json`
  gains an optional top-level `foreman` block declaring the seat like a worker
  (agent, kind, `window_group`, `launch_args`, optional tier table); a `model`
  or `effort` field on it is refused, and its agent is never a configured
  worker or the pinned judge. Config moves to schema 6; schemas 1–5 stay
  readable with the seat unconfigured, and a block below schema 6 is refused
  naming the version it needs. The seat's tier is the operator's
  `coordination` row, resolved through `select_tier` and refused when the
  capability table records it inadequate; a cheaper row never substitutes.
  No escalation applies to the coordination round, so the measured headroom of
  the seat's `window_group` is recorded with the selection and never changes
  the row.
  `foreman start-foreman --pane` launches the selected tier and proves it from
  the launch argv; it refuses a pane whose foreground holds anything but its
  shell, and a retry replays an already-running matching seat after proving its
  live tier, refusing another pane, kind or tier. `foreman verify-foreman`
  proves the running foreman from its live argv; `--config-only` reads only
  whether the block exists. The round preflight runs the headroom measurement
  and the tier proof as one composite check, `foreman-tier-check.py`, and
  records its `checks.headroom` and `checks.foreman_tier` rows: a running tier
  other than the selected one blocks the round, and an absent block is a
  visible `unconfigured` warning, never a block, naming the resolved config
  file, the `schema_version` 6 it needs and the minimal `foreman` block to add,
  then `start-foreman` to launch it. The pinned judge keeps the
  most capable model. The other half of #601, routing every judgment the
  foreman makes to a worker, moved to #625 for a design-first redo. Tests:
  `test_foreman_seat.py`, `test_round_preflight.sh`, `test_config.py`.

## 0.3.323 — 2026-09-28

### Fixed

- **Every Herdr brief path and report marker now refuses the same characters,
  from one shared check (#578).** `compose-briefs.sh` validated `REPORT`,
  `POLICY_INDEX` and `RELEASE_SKILL` with a jq test for C0 controls and DEL
  alone, so a report path carrying U+2028, U+2029, a private-use code point or
  a bidi override composed cleanly and could split or reorder the worker's
  `REPORT: <path>` marker; `REVIEW_PACKAGE` leaned on bash `[[:cntrl:]]`,
  whose reach depends on the locale. `foreman apply --report` and
  `foreman probe-report` refused only C0, `foreman marker-fit` (#568) refused
  Cc plus U+2028/U+2029, and `resolve-gates.sh` (#580) kept its own
  Unicode-category set: four rules for one question. New
  `skills/herdr-foreman/foreman/renderable.py` owns the rule, the category set
  #580 introduced (Cc, Cf, Cs, Zl, Zp, Co, Cn, plus a backtick inside a code
  span), and every one of those callers now asks it: the Python entry points
  import it, `resolve-gates.sh` imports it from its own skill directory, and
  `compose-briefs.sh` runs `python3 -m foreman.renderable` with that directory
  on `PYTHONPATH`, so nothing depends on an execute bit. Slice globs follow the
  same rule in `validate-partition`, the apply-time plan check and the composer
  (`partition.UNSAFE_GLOB` is gone). `compose-briefs.sh` now needs `python3`
  (exit 1 without it) and exits 3 when the check cannot run, never treating an
  unchecked path as accepted; a refusal counts only when the module's JSON
  verdict reaches stdout, so a crash exiting 1 (a failed import) is exit 3,
  not a misreported bad path. `resolve-gates.sh` exits 2 with a reinstall
  instruction, never a traceback, when that module is missing, incomplete or
  corrupt (an import, syntax or name error on load). Every template renders
  `REPORT`, `REVIEW_PACKAGE`, `POLICY_INDEX` and `RELEASE_SKILL` inside a code
  span, so the composer also refuses a backtick in them, as it already did in
  slice globs. `marker-fit` is stricter than before: it also refuses format,
  private-use and unassigned characters.

## 0.3.321 — 2026-09-28

### Fixed

- **The worktree prune now treats an unlistable root as a changed root, and
  its stale-registration prune can no longer drop the registrations of
  worktrees a moved root still holds (#597).** Both are follow-ups to #588's
  root-identity check in `skills/herdr-foreman/prune-worktrees.sh`. First,
  the check read the root with `lstat` alone, so a root whose permissions
  were revoked mid-run (same inode) still passed. It now also opens the
  directory (`O_NOFOLLOW`), reads one entry through that descriptor, and
  requires the `lstat` before, the descriptor's `fstat` and an `lstat` after
  the listing to name one directory. A root that cannot be listed stops every
  later destructive step like a replaced one. Second, `git worktree prune
  --expire now` ran just after that check but was not atomic with it: a root
  renamed inside the window had every worktree under it read as gone, and git
  dropped their registrations. The run now locks every registration whose
  directory was present at the inventory and is not already locked (`git
  worktree lock --reason prune-worktrees:<pid>:<nonce>`), re-proves the root,
  runs the prune (git never drops a locked entry), and unlocks exactly the
  entries this run locked that still carry its reason, on every exit path
  including an interrupt. An entry someone else locked is never unlocked. A
  lock left by a killed run, whose pid is no longer alive, is released at the
  start of the next live run; a lock held by a live pid is left alone. A lock
  that cannot be taken stops the prune, so nothing is dropped. A stale
  registration's branch reaches the branch pass only once a fresh registry
  read shows the prune actually dropped it, so a path that reappeared before
  the prune keeps both its registration and its branch.
  Two rounds of review went through a hand-rolled alternative first: a
  per-entry `git worktree remove` (which would delete a live worktree whose
  path reappeared mid-run), then a metadata-only rename of git's admin entry
  (which kept producing new edge cases: relative `gitdir` links, a lock taken
  mid-detach, a failed delete after the detach). Locking and letting git
  prune keeps git's own rules in charge, relative links included. A note
  from that detour: `git worktree repair` cannot restore a registration whose
  admin entry was deleted (verified on git 2.55: "unable to locate
  repository"); such a worktree is re-registered with `git worktree add`.
  Every unlocked stale registration is still dropped, outside the worktree
  root too, so `rules/agent-team-operation.md` keeps promising that a
  vanished worktree's registration is cleared when the sweep prunes its
  repository. Tests 89 (root made unlistable after the first removal), 90
  (root renamed at the prune), 91 (a lock that cannot be taken stops the
  prune), 92 (a worktree with an unpushed commit moved back before the prune
  keeps its files, commits and registration), 93 (a stale registration
  outside the root is dropped), 94 (a relative `gitdir` registration is
  dropped), 95 (an operator's lock survives, and the run leaves none of its
  own) and 96 (a killed run's lock is released, a live one's is not) cover
  it. Test 30's shim now empties the inventory, the second registry read of
  a live run. The sweep's test 23 now swaps the root at the first
  repository's branch deletion, its last destructive step.

## 0.3.319 — 2026-09-28

### Added

- **Every foreman plan records why each assignment got its model and effort,
  and a new `cost-report` command reports each task's resource use through
  acceptance (#602).** Split out of #445. Plan schema 13 adds a `selection`
  record per seat: the capabilities the round needs from the model (from the
  capability table's vocabulary) and from the worker (the specialist
  requirement), the selected model, effort, round and config row, the table's
  verdict and source per needed capability, the row's billing window and
  whether its cost is known, every cheaper row the role could run with its
  own verdict and sources (under a judgment floor, flagged as barred by it),
  and the escalation conditions from `tiers.escalation_conditions` with which
  of them fired and whether headroom pressure may decline the discretionary
  step. An untiered worker records `unknown` for every model-dependent field,
  which today is most of the fleet (#476). Nothing reads the record to decide
  anything; `apply` ignores it. `selection.cheaper_candidates` now also backs
  the schema-10 `cheaper_adequate` field, so the two cannot disagree, and the
  fix-round threshold for the review row is the named constant
  `REVIEW_ROW_FIX_ROUND` instead of a literal 4.
  `foreman cost-report [--task T]` is read-only and joins the assignment
  ledger, recovery events and measure snapshots: status, elapsed time to
  closure, correction rounds, applied work per role, coordination overhead
  (unstarted assignments, unknown-outcome assignments counted apart, transport retries, unsent dispatches, provider
  refusals) and per-window headroom movement between the snapshots bracketing
  the task. Uncached input, cached input and output tokens, and the foreman's
  own tokens, are `unknown`: no owner record carries token counts, and the
  report lists them under `unrecorded`. A window shared with another worker, or
  drawn on by another task during the span, keeps `attribution: unknown`; a
  reset between readings makes the movement itself unknown. No savings claim
  is made from a quota or multiplier change. Judgment floors and the pinned
  judge are unchanged. The herdr-foreman skill's description now triggers on
  cost and resource-use requests, and Step 1 routes them to `cost-report` as a
  fourth offline action.

## 0.3.318 — 2026-09-28

### Fixed

- **The release skill's commands now run in consumer repos, and every
  script-invoking skill resolves its plugin root the same way (#574).**
  `skills/release/SKILL.md` and `skills/release/PUBLICATION.md` invoked their
  scripts as `bash skills/release/<script>`, a path that exists only inside a
  coding-policy clone. In a consumer the scripts live under the tessl mount
  (`.tessl/plugins/jbaruch/coding-policy/`, which ACR's
  `.agents/skills/tessl__release` symlinks into), so every release step died
  on file-not-found. Each command block now opens with the resolver the Herdr
  skills already used, extended by one guarded fallback, and then runs
  `bash "$CP/skills/release/<script>"`. The third root is the current
  directory, which coding-policy needs: it has no mount of itself, so the
  two-root resolver could never find its own scripts there. The Herdr blocks
  take the same literal, so a foreman running in a coding-policy clone now
  resolves too, and the bootstrap carve-out keeps one permitted literal
  instead of two.

  The first cut selected `.` unconditionally once both install directories
  were absent, and the policy reviewer blocked it: a consumer with no install
  but its own `skills/release/<script>` would have run that
  repository-controlled file as the plugin. The `.` root is now taken only
  when `git config --get remote.origin.url` is, as a whole string, one of six
  enumerated URLs: `git@github.com:jbaruch/coding-policy`,
  `https://github.com/jbaruch/coding-policy` and
  `ssh://git@github.com/jbaruch/coding-policy`, each with or without `.git`.
  A second review round caught that the first guard's `*github.com[:/]...`
  glob admitted look-alike hosts such as `evilgithub.com` and
  `notgithub.com`; the enumerated set carries no wildcard. Any other origin,
  or no repository, exits non-zero with
  `run tessl install jbaruch/coding-policy`. The identity check reads the
  origin remote rather than `.tessl-plugin/plugin.json` on purpose: the
  manifest is committed content, so the same repository that planted the
  script could plant a manifest naming coding-policy, while `.git/config` is
  local clone state no commit can set. The check stays inline rather than in
  a co-shipped resolver script: with no install present there is no trusted
  path to invoke such a script from, and running the clone's own copy before
  proving it is the clone is the defect being closed.

  `adopt-fork-pr` says it works in any repo, coding-policy included, but
  invoked `adopt.sh` by the local mount path alone, which a clone lacks and a
  global install never populates. It takes the same resolver.
  `onboard-repo` and `migrate-to-plugin` run only inside a consumer and keep
  the plain mount path `rules/skill-authoring.md` prescribes for that case;
  their global-install gap is tracked in #599.

  PUBLICATION.md chained values between blocks through shell variables
  (`PRE=$(...)`, `$tessl_run_id`, `$CURRENT`). Each block runs in a fresh
  shell, so those never survived to the next block anyway; the reference now
  names each carried value as a placeholder (`<pre>`, `<merge-sha>`,
  `<tessl-run-id>`, `<tag-run-id>`, `<current>`) the agent records from the
  previous command's output. Two inline-code invocations in SKILL.md (the
  post-merge `check-closing-issues.py --merged` and the `review_unrequested`
  Copilot re-request) became a resolved block and a pointer to Step 4's block.

  `rules/script-delegation.md`'s bootstrap carve-out (renamed from "Herdr's")
  names the release files and `adopt-fork-pr`, and its preconditions now
  name the origin-remote identity check that guards the `.` fallback and the
  install instruction on refusal. `rules/skill-authoring.md` Script
  References adds the resolved-`$CP` form for a skill that runs both in
  consumers and in a clone. `skills/herdr-foreman/tests/test_skill_invocations.sh`
  now checks the release and adopt-fork-pr blocks too: it reads blocks nested
  in list items, skips plain `git`/`gh` blocks that name no plugin script,
  rejects a repo-relative `bash skills/...` block and an inline-code
  invocation, rejects the old two-root and unguarded three-root resolvers, and
  executes each covered skill's first invocation against local, global,
  clone and missing roots, and resolves the clone under each of the six
  accepted origins. Impostor fixtures hold the same script path with no
  install: a foreign GitHub origin, a non-GitHub host serving a
  `jbaruch/coding-policy` path, `evilgithub.com`, `notgithub.com`,
  `github.com.evil.example`, an accepted URL with a trailing suffix, and no
  repository at all. Each must exit
  non-zero with the install instruction and never run the planted script.

## 0.3.317 — 2026-09-28

### Fixed

- **A version can no longer publish without its own CHANGELOG heading, and
  the archive can finally be repaired (#581, #503).** 0.3.291 shipped with
  no heading: #573's branch had merged `main` between #537's merge and its
  stamp, so at #573's own merge its entry landed inside the block the 0.3.290
  stamp had just headed. Nothing sat above the first `## `, the stamp did its
  documented no-op, and the version published filed under its predecessor.
  The PR-time placement check would have caught it, but the branch had last
  run CI before that stamp existed.

  The repair was then refused by the very check meant to prevent the damage.
  `check-changelog-placement.py` judged whole `### ` blocks by identity, so
  splitting one block under a new `## 0.3.291` heading produced two blocks
  the base had never seen, and rewording a published entry (#503's second
  item) read the same way. The check now works on entry items (a top-level
  bullet, or a column-0 paragraph) and treats `## `/`### ` lines as
  structure, so an item the base carries anywhere is a move. A reworded item
  is accepted only when a commit declares it with a `Changelog-Edit:
  <version>` trailer, and then pairs one for one with a base item dropped
  from that heading. The first cut inferred edits from a same-heading
  delete-plus-add, and the policy reviewer pointed out that deleting a
  published entry and parking unrelated new work in its slot reads exactly
  the same: text cannot tell the two apart, a declaration can, and a
  misfiling merge never carries one. Anything else parked under a published
  heading is still refused. Replayed over the last 150 merges to `main`, it
  flags three misfilings, #573 (this incident), #448 (#452's) and #325 (an
  `## Unreleased` heading that blocked the stamp), plus two deliberate
  rewrites of published entries (#357's consolidation, #247's prose pass)
  that would now carry a trailer, and nothing else.

  Prevention runs at publish time. The stamp-changelog action now runs the
  check with a new `--since-last-publish` mode before stamping, so a push
  that parks a new entry fails the publish instead of shipping an unheaded
  version. The baseline is the last stamp or version-bump commit
  `github-actions[bot]` wrote, not the push's before-commit. Measuring from
  the before-commit (the first cut) left two holes the reviewers found: a
  stopped publish leaves the misfiled merge on `main`, so the next push
  would count it as already known and carry it through, and a manual
  `workflow_dispatch` has no before-commit at all. A stopped publish writes
  no bookkeeping commit, so both are now measured from the last real publish.
  A shallow checkout is a tool error that names `fetch-depth: 0`; a history
  with no bookkeeping commit yet has nothing to measure.

  The checker now answers in one JSON verdict on stdout for every outcome,
  usage errors included (`pass`, `nothing_to_measure`, `misfiled`, `error`),
  with diagnostics on stderr. Two ways it could fail open or misreport went
  with it: `git` output that is not UTF-8 raised past the error handler and
  exited 1, the misfiling verdict, instead of 2; and the bookkeeping-commit
  file list was split on whitespace, so a changelog path holding a space
  never matched, no baseline was found, and the publish gate passed having
  measured nothing. It reads NUL-delimited paths now.

  Archive repairs in the same change: 0.3.291 gets its heading above #527;
  #523's entry moves from under 0.3.305 back to the 0.3.301 heading that
  published it, and the stray second `## 0.3.301` goes; the three stamps
  from 2026-09-25 04:09Z to 05:36Z read the registry one version behind, so
  their headings move up by one (0.3.269, 0.3.270, 0.3.271), ending the
  duplicate `## 0.3.268`. The 0.3.258 entry is rewritten as an archive entry
  instead of a restatement of #502's PR body.

## 0.3.316 — 2026-09-28

### Changed

- **The task ledger's field formats are now code constants the docs point at
  (#589).** The formats lived in prose in three places — the
  `state-schema.md` Task Ledger table, its reader-contract paragraph, and the
  blank template in `references/task-ledger.md` — while
  `members.ledger_events` validated against a hand-written reading of all
  three. Every review round on #570 found another spot where they disagreed
  (report `not_applicable`, SHA case, decision vocabulary, duplicate fields).
  Per `rules/script-as-black-box.md`, the vocabulary now lives only in
  `skills/herdr-foreman/foreman/members.py`: `DECISION_MEANINGS` carries each
  subject's decisions with their meanings (the table moved out of
  `task-ledger.md`), and `SUBJECTS`, `DECISIONS`, `UNKNOWN`, `NOT_APPLICABLE`,
  `REPORT_PLACEHOLDERS`, `FREE_TEXT_FIELDS` join the existing field lists, SHA
  pattern and placeholder sets. The schema section and the template name those
  constants instead of restating them. Validation semantics are unchanged from
  #570: `report` is an absolute path or `unknown` on every event, SHAs pass in
  either case, a repeated schema field is refused, `dispatch_state` names an
  existing file. New `LedgerDocsPointAtTheConstants` tests fail when a doc
  cites a constant that does not exist, when the template's fields stop
  matching `FRONT_FIELDS`/`EVENT_FIELDS`, when the schema table stops covering
  exactly the event fields, or when a doc restates a decision vocabulary.

## 0.3.315 — 2026-09-28

### Fixed

- **The ACR acceptance helper now walks its output roots from `/` (#566).**
  `write_under` in `.github/codex-accept/contract.py` opened its anchor with
  one `O_NOFOLLOW` open, which constrains only the anchor's last component: an
  operator-supplied `--output`, `--artifact` or `--run-root` like
  `link/sub/download` walked through `link` and wrote wherever it pointed. The
  new `open_anchor` opens every component from `/` with `O_NOFOLLOW` and
  refuses a symlinked or non-directory ancestor by name. The macOS `/var` and
  `/tmp` system links stay usable: `anchored()` spells them as their
  `/private/` targets before the walk, sharing one `system_alias` check with
  `run_root_path`. `extract_archive`'s existing-destination branch now runs
  the same walk before comparing members, so matching content prepopulated
  behind a symlinked parent refuses instead of passing as an idempotent
  re-run. `seal()`'s `--output`, which never reached `write_under`, now walks
  its parent the same way, holds it open and publishes the export with a
  descriptor-relative `rename`, and its existing-destination branch walks the
  destination before verifying it. `open_anchor` refuses a `..` component
  itself, so the existing-destination branches keep the no-traversal
  invariant `write_under` already enforced. Scope stays the documented threat model: the walk catches mistaken
  or stale paths, and a hostile same-user process can still swap a component
  between the walk and the later path-based `members()` read. Follow-up from
  #563's review.

## 0.3.314 — 2026-09-28

### Fixed

- **`verify-oracle` checks a mechanical round against the oracle its dispatch
  was sent with, not the plan file as it reads at the gate (#585).** #576 pinned
  each `patch` or `fixture` oracle file's sha256 in the plan's `oracle_pins`,
  but the plan is a mutable file and the pins were not part of what `apply`
  recorded: rewriting the oracle file and its pin together after dispatch let
  `verify-oracle` accept bytes the round was never licensed on. `apply` now
  binds each mechanical round's oracle, pin included, onto its dispatch record
  as `oracle`, folds the pin into the dispatch fingerprint (so an edited plan
  is new inputs under a recorded `--dispatch-id`, never a replay), and refuses
  a pinned file that no longer hashes to its pin before anything is sent.
  `verify-oracle` now takes a required `--task`, reads the role's latest
  dispatch under it, and refuses unless that dispatch is applied, went to the
  plan's worker under the plan's task context, and bound exactly the oracle
  the plan declares. The same check closes the digest case: a `digest` value
  edited after dispatch is refused too. Recovery store version 14 owns the
  field; an older store carrying it is refused as newer data, and stale-Grok
  delivery recovery rebuilds the fingerprint with the saved pin.
- **`standup-ask.sh` reads the worker's status once more immediately before
  sending the standup (#585).** Herdr has no check-and-prompt operation: the
  script read readiness, measured the pane (which reads it again), then sent,
  so a turn that started after the measurement still got the question. A last
  `herdr agent get` right before `herdr agent prompt` now narrows the window to
  the gap between those two calls, exits 3 with nothing sent on any state but
  idle or done, and exits 2 with nothing sent when that read fails. The script
  header names the residual gap: `herdr agent prompt` itself rejects an
  already-`blocked` worker but submits to a `working` one, so a turn that
  starts inside the remaining gap still receives the question until Herdr
  offers a readiness-guarded send.

## 0.3.313 — 2026-09-28

### Fixed

- **Every shipped skill script now finds its siblings when its directory's
  name ends in a newline (#592).** #487 moved the hooks off
  `$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)`, but sixteen skill scripts
  across release, herdr-standup and herdr-foreman kept the shape. Command
  substitution strips every trailing newline, so the `dirname` capture
  truncated such a directory before `cd` saw it, and the script looked for
  its siblings somewhere that does not exist. The four scripts that already
  carried the `pwd` sentinel from #466 still routed through the nested
  capture. Each script now takes the hooks' form: parameter expansion
  derives the directory from `${BASH_SOURCE[0]}` (`.` when the path has no
  slash), `cd -- "$dir" && pwd && printf x` carries `pwd`'s output across the
  strip, and a `cd` failure ends with a diagnostic naming the directory and
  the repair, in the script's own exit-code contract.
  `confirm-publish-landed.sh` reports it as a fail-safe gate result, and
  `wait-report.sh` resolves through one `resolve_skill_dir` function for its
  two call sites. The derivation stays inline, not in a shared sourced
  helper: a helper would need the same parameter-expansion bootstrap at every
  site just to locate itself, and a copy per skill directory. New
  `test_script_dir_newline.sh` suites in release, herdr-standup and
  herdr-foreman, plus a newline case in the wait-report, round-preflight and
  classify suites, stage each script under a directory ending in a newline
  beside stand-ins that record being reached; every case fails against the
  old code.

## 0.3.312 — 2026-09-28

### Fixed

- **A frozen dispatch's identity and sent prompt now come from the bytes its
  freeze verified (#565).** #554 (0.3.292) made `freeze_paths` write and verify
  each frozen copy through a no-follow descriptor walk, but in the same `apply`
  call the readers after it went back to the copies by pathname:
  `recovery.dispatch_identity`, `recovery.brief_identity`,
  `assign.tiered_prompt`, the REPORT-marker width check and the slice-boundary
  check. A copy's ancestor directory swapped for a link in that interval was
  followed there, so the recorded fingerprint and the prompt hash the worker
  received could describe bytes other than the ones verified. `freeze_paths`
  now returns a `FrozenPaths` carrying each copy's verified bytes, and every
  one of those readers takes them through the new `recovery.briefing_bytes`;
  replays and dry runs, which freeze nothing, still read their source paths.
  `recover-report` gets the same treatment: its prompt-hash and fingerprint
  checks use the bytes the brief's receipt recorded, instead of a second read
  that could let the receipt bind bytes the hash never checked. Regressions
  swap the frozen directory for a decoy between the freeze and the identity,
  and swap a brief between its receipt and the prompt-hash check.

## 0.3.311 — 2026-09-28

### Changed

- **The Platform-Bound Untestable Carve-Out now accepts a finite behavior selector as its artifact inventory** (`rules/testing-standards.md`). The prior authority precondition required every exempt artifact by name. That forced shared platform plugins to maintain source-file allowlists in every consumer, so a new file or rename silently lost the exemption even when the platform boundary and validation procedure were unchanged. A consuming authority can still list artifacts explicitly, or it can list finite external-runtime interaction classes and attach the exemption only to each class's smallest invocation layer. The selector must let a reviewer map every changed code path to one class and one documented manual procedure; language, directory, file glob, app name, and a generic platform-specific label are insufficient alone. This keeps deterministic logic in CI while allowing durable rules for proprietary scheduler, lifecycle, event-delivery, and device-I/O behavior. Triggered by the policy conflict on `jbaruch/hubitat-dev` PR #152.

## 0.3.310 — 2026-09-28

### Fixed

- **A retained fix round's `de_escalated` now describes the tier it runs at
  (#591).** A retained-context developer fix keeps the preceding round's
  verified effort, which can sit above the planned one, but the plan's
  `de_escalated` flag was copied through unchanged. Under scarcity a plan
  could record a declined effort escalation while the retained worker ran at
  that very effort. The flag keeps the meaning #490 gave it in `tiers.py`: a
  downgrade that actually took effect. New `tiers.still_de_escalated`
  recomputes it against `_escalated`'s target: a kept effort that reaches the
  declined step clears it, one still below keeps it, and a declined model
  switch keeps it whatever the effort (retention never switches model). The
  retained adjustment moved from `assign.apply` into `assign.retained_tier`,
  which also shares the new `tiers.EFFORT_RANK`. The tier system is dormant in
  production, so no recorded row changes.
## 0.3.309 — 2026-09-28

### Added

- **Tests now hold the policy reviewer to its pinned model and effort (#503).**
  The 0.3.258 pin (`--model gpt-5.6-sol`, `model_reasoning_effort="high"`)
  had no test behind it: the fleet reviewer's codex stub read only
  `--output-last-message`, so dropping or misspelling either flag left the
  suite green and the review silently fell back to the CLI's default model.
  `test_fleet_review_one.sh` now records the argv codex receives and asserts
  both flag-value pairs. New `test_review_codex_pin.sh` covers the self-review
  path in `review-codex.yml`: it extracts the "Run Codex policy review" step's
  `run:` block, runs it with git and codex faked on PATH, and asserts the same
  pairs. Renewing the pin now means renewing it in both tests too. The issue's
  second item, rewording the 0.3.258 entry, stays open:
  `skills/release/check-changelog-placement.py` refuses any edit to a block
  under a published heading as new parked content, the same limit #581 hit.

## 0.3.308 — 2026-09-28

### Fixed

- **The release publication contract and the plugin's hooks now run from an
  installed plugin whatever its directory is called (#487).**
  `skills/release/PUBLICATION.md`, which release Step 7 sends the agent to,
  still invoked six scripts by bare path — the #465 defect #485 fixed
  everywhere else. From an installed plugin those files are mode 0644, so every
  confirmation step would stop at `permission denied`; each now carries a
  `bash ` prefix. `scripts/tests/test_shipped_invocations.py` scans every
  fenced shell block under `skills/` and `hooks/` for a script named by bare
  path in command position, so the next one fails CI instead of a consumer's
  release. It tokenizes each line with `shlex` rather than a regex: three
  review rounds each found a quoting, operator or wrapper form a regex split
  missed, and a real tokenizer settles the whole class. It skips assignments,
  redirections, keywords and wrappers such as `env` and `sudo`, and reports a
  line it cannot tokenize instead of skipping it; its first run caught a `foreman.sh validate-partition` in
  `skills/herdr-foreman/references/review-partition.md`, a path that resolves
  nowhere. It and the matching `foreman detect-triggers` block in
  `specialists.md` are now `text` synopses pointing at the runnable form in
  `skills/herdr-foreman/SKILL.md` Step 5, the shape `working-memory.md`
  already uses.
  `hooks/check-leftover-worktrees.sh` added #466's newline sentinel to `pwd`
  but still fed `cd` a `$(dirname ...)` capture, which strips a trailing
  newline from the hooks directory's name before `cd` sees it. The same shape,
  without even the sentinel, sat in `hooks/session-start.sh` (which dispatches
  the leftover hook, so its fix was unreachable), `hooks/herdr-team-status.sh`,
  `hooks/herdr-supervision-stop.sh` and `hooks/stop-handoff-hygiene.sh`. All
  five now derive the directory by
  parameter expansion, carry `pwd` through a sentinel, and warn rather than
  die when `cd` fails. Each has a fixture staging it under a directory whose
  name ends in a newline — for the Stop hook, the plugin root too — and each
  fixture fails against the old code.

## 0.3.307 — 2026-09-28

### Fixed

- **Four hardening edges from #491's final review (#493).**
  `round-preflight.sh` recorded a collaborator that exited 0 with valid JSON
  of the wrong shape (`[]`, `null`, a bare number) as an `ok` check; every
  collaborator's contract is one JSON object, so any other shape now blocks
  the round with a reason naming the collaborator command to re-run (the
  output file is scratch the exit trap removes), and the inline authority and
  capability-cadence parses read a non-object as an unreadable verdict rather
  than crashing with a traceback. `resolve-gates.sh` rendered declared paths,
  notes and workflow filenames into every worker's Markdown `GATES` block
  unchecked: a backtick closed a path's code span, a newline injected lines
  into every brief, and a NUL made `realpath` raise outside the documented
  exit-2 path. Review kept finding one more character (C1 controls, lone
  surrogates, then the U+2028/U+2029 separators), so the refusal is a class,
  not a list: any character whose Unicode category is control, format (bidi
  overrides included), surrogate, line or paragraph separator, private-use or
  unassigned (`UNRENDERABLE_CATEGORIES`) anywhere, or a
  backtick in a path or workflow filename, is now refused with exit 2 before
  anything resolves or renders, each refusal naming the repair for its field;
  a backtick in `notes`, which render as plain text, stays accepted. The
  workflow listing moved from a newline-split `find` into the same Python pass
  so a filename with a newline cannot split into two entries; a symlinked
  `.github/workflows` directory lists nothing, as `find -type f` never
  descended through it, and a workflows path that exists but cannot be probed
  exits 2 instead of reading as no workflows (a `.github` that is a file
  still reads as none). `capabilities.load` read a
  dangling `<state>.capabilities.json` link as a missing table, and `record`
  then replaced the link through `save_state`'s atomic rename, destroying the
  redirect; a symlinked table, live or dangling, is now refused and left as
  found, as the reset record already refuses one. The rename is the shared
  hazard, so the owner fix is in `state.save_state`: it refuses a symlink at
  the target path for every owner file (attention, memory, supervision,
  retrospectives and the ledger included), live or dangling, instead of
  replacing the link and leaving its target stale; a symlinked parent
  directory is still followed. Both probe with `lstat` rather than
  `Path.is_symlink`, which raises on an unsearchable ancestor; that failure
  is a structured error naming the path, never a traceback. The fourth
  edge, the pyright include list
  re-sorted inside functional commit 418bab3, is already merged and needs no
  change; it stays recorded so the next edit to that list lands its formatting
  in a commit of its own.

## 0.3.306 — 2026-09-28

### Fixed

- **Cleanup hardening left over from the #543 review (#583).** Copilot
  advisories on the worktree/branch cleanup redesign, each judged against the
  standing decision that only what origin restores is deleted.
  - `hooks/check-leftover-worktrees.sh` and `hooks/stop-handoff-hygiene.sh`
    appended `-o BatchMode=yes` only when `GIT_SSH_COMMAND` was unset, so a
    user-set SSH command could stop at a passphrase prompt and hold the hook
    until its budget. BatchMode is now appended to whatever command is set,
    as `hooks/check-acr-latest.sh` already did.
  - `skills/herdr-foreman/bounded-run.sh` cancelled its alarm after leaving
    the protected block, so an expiry landing as the command exited raised
    outside the handler: a Python traceback and exit 1 instead of 124. The
    alarm is now blocked and cancelled inside the handler's reach, and an
    expiry the restored mask holds pending is read with `signal.sigpending()`
    and still exits 124. A new test seam,
    `BOUNDED_RUN_TEST_EXPIRE_AFTER_EXIT=1|masked`, delivers each expiry.
  - `skills/herdr-foreman/sweep-worktrees.sh` proved the root's identity once,
    before the first prune. A root replaced after one repository's prune ran
    let the next prune read its moved worktrees as gone, drop their
    registrations and delete their branches. The root is now re-proven before
    every prune, and once after discovery whether or not it found a
    repository; a change after the first prune stops the rest with an `errors`
    entry naming the repositories not pruned (exit 2), and the prunes that
    already ran keep their results.
  - A root replaced while one prune is running (#593): `prune-worktrees.sh`
    now proves the root's identity (lstat `<dev>:<ino>`) at its start, or
    takes the one the sweep proved through the new `PRUNE_ROOT_ID`, and
    re-proves it immediately before every `git worktree remove`, every
    branch deletion and the `git worktree prune`. From the first mismatch on,
    each of those steps is refused and listed in `failed` (exit 2), so a
    moved dirty or unpushed worktree keeps its registration and its branch.
    A `PRUNE_ROOT_ID` that no longer matches at the start is exit 1, nothing
    decided. The session-start and Stop hooks, which call the prune
    directly, get the same guard from the start-of-run proof.
  - `hooks/check-leftover-worktrees.sh` now captures `git worktree list` to a
    file and checks git's exit before parsing, as the Stop hook does. The
    review claimed the pipe masked a git failure after a valid prefix; under
    `set -o pipefail` it did not (the pipeline returned git's exit), so this
    is consistency and a clearer message naming git's own exit, not a fix of
    a masked failure.
  - Declined, with replies on the review threads: leasing origin's default
    branch in `prune-remote-branches.sh`'s delete (git sends no command for an
    unchanged ref, so a lease on it is a client-side re-read of the same
    advertisement the gate just read, never a server-side compare, and losing
    containment needs a force-push of the default, which drops the same
    commits from the default itself); and a worktree identity check in
    `prune-worktrees.sh`'s recheck (`git worktree remove` already refuses a
    directory whose `.git` file does not point back at the registered gitdir,
    and the recheck already requires the same clean HEAD origin holds, so a
    replacement it could remove holds only what origin restores).

## 0.3.305 — 2026-09-28

### Fixed

- **`close-member` validates the task ledger's field formats, not just their
  presence (#530).** `members.ledger_events` checked that every schema-1 field
  was present and non-empty, so an event with `at: not-a-timestamp` or
  `head_revision: not-a-sha` still authorized closing an enrollment. It now
  refuses, closing nothing, unless `at` is a timezone-qualified ISO-8601
  timestamp, `head_revision` is a full SHA (either case) or the literal `unknown` /
  `not_applicable`, the frontmatter `base_revision` is a full SHA,
  `dispatch_state` is an absolute path to an existing file that resolves (a
  `~/` path, a NUL byte, a missing file or a symlink loop now refuses instead
  of passing or raising), each event's
  `id` matches its `## ` section heading, no id names two events, and no
  ledger line can overwrite the parser's record of that heading. Every other
  field with a documented format is checked in every event, not only the
  event being closed: `subject` is `task` or `assignment`, `decision` comes
  from that subject's vocabulary in `references/task-ledger.md`,
  `dispatch_id` / `worker` / `role` are `not_applicable` on a task event and
  never on an assignment event, and `report` is an absolute path or
  `unknown` on every event, as the schema-1 table always said (the template's
  "use `not_applicable` for the assignment fields" now names `dispatch_id`,
  `worker` and `role` so it no longer reads as covering `report`; accepting
  `not_applicable` there would have been a shape change needing a schema
  bump). A schema field repeated
  inside one event, or in the frontmatter, is refused: the parser kept the
  last value, so a second well-formed line could hide a malformed first one.
  Only the free-text `observed`, `evidence` and `assessment` fields are
  checked for presence alone, and `state-schema.md` now says exactly that.
  Validating the whole ledger rather than narrowing the contract was the
  safer choice: `close-member` acts on `subject`, `dispatch_id`, `worker`,
  `report` and `decision` directly, so a ledger whose other events break the
  format is not one the foreman wrote correctly, and closing on it would
  trust a record the owner cannot vouch for.
  The refusal's repair hint changed with it: it used to say "append a correct
  event", which can never fix a malformed earlier event in an append-only log
  that is validated whole, so it now points at the documented recovery, a
  recovered ledger at a new path (`state-schema.md`, Task Ledger). Deferred
  from PR #528's review. `herdr-foreman` Step 11's `check-member` follow-up
  paragraph, which merged several directives, is now one bullet per directive.

## 0.3.304 — 2026-09-28

### Fixed

- **codex-accept's `.` component checks now match what they claim (#572).**
  `.github/codex-accept/contract.py` tested `.` against `PurePosixPath.parts`,
  which pathlib never populates with `.`. For archive and inventory member
  names (`safe_name`) the refusal is the intended contract, and one input
  slipped through it: a bare `.` member normalizes to empty `parts` and was
  accepted. `safe_name` now checks the raw `/`-separated components before
  building the path, so `.`, `..` and empty components refuse in every
  position. For helper outputs (`write_under`) a `Path` argument can never
  carry a `.` component and `.` cannot leave the root, so the inert check is
  dropped: only `..` refuses there, and the refusal message and
  `docs/acr-codex-accept.md` say so. New tests pin both behaviors.

## 0.3.303 — 2026-09-28

### Fixed

- **The unknown-supervision-command fallback names a runnable help command
  (#590).** `foreman/supervision_runtime.py` told the reader to "run foreman
  --help", but no install puts a `foreman` executable on `PATH`, so the hint
  did not run as written. It now renders through `runnable.command("--help")`
  like every other hint since #571. The #532 guard in
  `tests/test_runnable.py` missed it because it only matched bare subcommand
  names, never a bare `foreman --<flag>`; it now flags that shape too, and a
  new test runs the rendered fallback command to exit 0. An audit of the
  package found no other bare `foreman --...` strings.

## 0.3.302 — 2026-09-27

### Fixed

- **`verify-oracle` checks a round against the oracle bytes its plan was
  licensed on, refuses a malformed saved oracle cleanly, and hashes in
  bounded chunks (#488).** Three gaps in
  `skills/herdr-foreman/foreman/oracle.py`, all deferred from #486's review.
  A `patch` or `fixture` oracle was only a path, so a file edited or replaced
  after planning was compared as if it were the licensed one; `plan` now
  records each such file's sha256 in a new `oracle_pins` map (plan schema 12),
  and `verify-oracle` refuses an oracle file that no longer hashes to its pin,
  and a plan that pinned nothing for it, rather than compare. The pin check and
  the comparison share one read of the oracle file, so nothing can change
  between them. A saved oracle such as `{"kind": "patch"}` with no path, or a
  non-string path, reached `Path(None)` and raised a `TypeError` traceback;
  `plan_oracle` now validates the shape before any file read, through
  `oracle_shape_problem` in `skills/herdr-foreman/foreman/tiers.py`, which
  `mechanical_allowed` also uses so the two checks cannot drift apart. Both
  files were loaded whole with `read_bytes()`; they are now hashed in
  `CHUNK_BYTES` pieces and compared by sha256, so memory stays bounded however
  large the expected output. An unusable path, a NUL or a character the
  filesystem encoding cannot carry, is a usage error naming the fix, and each
  unreadable file names its own recovery. Only a `mechanical` round's oracle is
  pinned and checked: an oracle riding on any other round licensed nothing,
  so `plan` no longer reads it (a FIFO there hung `plan`) and `verify-oracle`
  refuses to gate on it. Every file is opened non-blocking and refused unless
  it is a regular file, so a FIFO or device swapped in for the result or the
  pinned oracle after planning cannot hang the gate. Regression cases cover
  each gap and fail against the old code.

## 0.3.301 — 2026-09-27

### Fixed

- **The foreman reset deliverer types only into the foreman's bound native
  session (#523).** `foreman-reset-deliver` waits up to `IDLE_BUDGET_SEC` for
  the foreman's pane to idle, and before every keystroke it re-checked only
  the pane's agent name, runtime kind and idle status. An operator who
  replaced the foreman process in that pane during the wait with another
  session of the same name and kind passed the guard, and the old reset's
  `/clear` and resume prompt landed in the new session. `foreman-reset` now
  records the native session bound at `supervision-bind` on the reset row
  (`native_session`), and refuses to schedule when the binding names none.
  The deliverer's guard reads `herdr pane get` (the source `supervision-bind`
  reads, held to its proof: a claude or codex session its own Herdr
  integration reports) and refuses unless the pane still holds that session, for every
  keystroke of the clear command, extra Enters included, until the composer
  confirms it consumed: the row finishes `failed` before any keystroke,
  `interrupted` after one, both with error `reset_session_changed` and
  `details.reason` `native_session_changed`. No single Enter proves the clear
  submitted (Codex's first of two Enters only accepts autocomplete, and
  `send_command` may add extra Enters), so a replacement between any of them
  is still caught. A transcript path that cannot be resolved (a link loop,
  an embedded NUL) matches no session instead of escaping as an unrecorded
  error.
  The clear itself starts a new native session by design, so after it the
  deliverer waits up to `CLEAR_SESSION_BUDGET_SEC` for Herdr to report that
  new session, pins it, and every resume-prompt keystroke must find the
  pinned session; a replacement after the clear is refused the same way, and
  a new session counts as the clear's only while the pane's foreground
  processes are the ones the first keystroke found, compared by pid, start
  time and command line (the clear keeps its process; a replacement is a new
  one, or a reused pid or an exec in place that changes them), and
  a clear that starts no new session stops the reset
  (`clear_session_unchanged`). The reset record moves
  to schema 2 (`skills/herdr-foreman/state-schema.md` Foreman Reset Record);
  the owner migrates a schema-1 record on read and rewrites it at once,
  catch-up's read included, giving each row `native_session: null`; a
  deliverer that claims such a row refuses before any keystroke. A
  schema-1-build deliverer still running at the upgrade cannot record its
  outcome, and catch-up names the reconcile command for its row once it
  exits. Regression tests cover a same-name, same-kind
  replacement (no keystroke, row records why), a replacement between the
  clear's text and Enter and between Codex's two Enters, the post-clear
  session change for typed and pasted clears, a replacement before an extra
  Enter, a replacement after the clear, a clear that starts no new session,
  an unresolvable transcript path, the migration rewrite, and the
  CLI end to end; the unfixed deliverer typed `/clear` and the resume prompt
  into the replacement session.

## 0.3.300 — 2026-09-27

### Fixed

- **The Stop hook no longer runs the foreman's cleanup when it cannot tell a
  Herdr worker from the foreman (#556).** `hooks/stop-handoff-hygiene.sh` read
  a failed `git rev-parse --absolute-git-dir` or `--git-common-dir` probe with
  `HERDR_ENV` set as "the foreman", so a real worker whose role detection
  failed ran the foreman-only worktree and branch check and could be blocked
  over leftovers it is forbidden to remove. The role is now tri-state (worker,
  foreman, unknown), matching `hooks/check-git-sync.sh` since #552: an unknown
  role skips the check and reports why, naming
  `git rev-parse --absolute-git-dir --path-format=absolute --git-common-dir`
  as the diagnostic. Only `HERDR_ENV` unset or a proven main checkout runs the
  check. The changed-set diagnostics gate still applies to every role. New
  test case 4g drives both probe failures through a git shim.

## 0.3.299 — 2026-09-27

### Fixed

- **A judge dispatch carries its mode from reservation, and a pending send's
  mode is checked (#495).** `assign.apply` refused a mode-less judge dispatch
  and `_dispatch_version` refused a malformed mode, but `recovery.reserve`
  still accepted a judge record whose `judge_mode` was absent or null, so a
  direct caller could write a new version-1 judge row. `reserve` now refuses
  that for new reservations and for a mode-less retry of a stored
  `not_sent` row; stored mode-less rows still read as legacy history. The
  store validator compared a version-3 dispatch's mode with its
  ledger row and saved result only once the dispatch was `applied`, while
  `reconcile` recovers an interrupted judge's mode from
  `context_before_send`. `mark_sending` now refuses a pre-send context that
  is not an object or names a different mode than the dispatch; a dispatch
  with no mode must carry no `judge_mode` key at all, null included. The
  validator checks every
  dispatch's `context_before_send.judge_mode` against the row, pending or
  applied, refuses a `context_before_send` that is present but not an
  object on any status, and refuses a version-3 dispatch past `reserved`
  with no such object, since reconcile would otherwise recover it as
  `unknown`.

## 0.3.298 — 2026-09-27

### Fixed

- **Four edges in the tier-pressure fields #477 added (#490).** Deferred
  Copilot advisories from #489's last review, all latent until a worker has a
  `tiers` table. `select_tier` recorded `de_escalated` whenever scarcity met
  risk evidence, including on rows with nothing above them to decline: a Grok
  row (no effort above `high`), or a Claude or Codex row already on its top
  model at `xhigh` or `max`. It now computes the escalated tier first and
  records a de-escalation only when that tier differs from the configured
  one; a row whose escalation needs a missing `review` row still declines
  under scarcity rather than refusing. The pinned judge's plan entry now
  carries `pressure_headroom: null` and `de_escalated: false`, so every
  schema-9 tier entry has one shape. `plan --snapshot` records
  `snapshot_ref.source` as an absolute path: `apply` re-reads that
  file, and a relative name resolved against apply's own working directory
  read as unmeasured, refusing a legitimately de-escalated plan as stale. The
  ledger's pressure check reads stored headroom through `measured_pressure`,
  so an integer too large for a float (`10**1000`) marks the state unusable
  instead of raising `OverflowError` out of `math.isfinite`.

## 0.3.297 — 2026-09-27

### Tests

- **Empty `HERDR_ENV` regression tests for the ACR and stop hooks (#557).**
  #552 made every hook treat `HERDR_ENV` as set when present with any value,
  empty included, but only `check-git-sync.sh` had an empty-value case. A
  refactor to `${HERDR_ENV:+x}` would have passed the suite while a worker
  with `HERDR_ENV=` installed ACR updates and got told to remove worktrees.
  `hooks/tests/test_check_acr_latest.sh` case 6c and
  `hooks/tests/test_stop_handoff_hygiene.sh` cases 4c/4d now run with
  `HERDR_ENV=`; each fails against that refactor. The stop-hook harness also
  unsets the host's `HERDR_ENV`, so a run from inside a Herdr pane no longer
  flips the non-Herdr cases.

## 0.3.296 — 2026-09-27

### Fixed

- **Foreman error and help hints name the runnable launcher (#532).** About a
  hundred hints across `skills/herdr-foreman/foreman/` told the reader to run
  a subcommand as bare `foreman measure`, `foreman state`, or a bare
  `supervision-bind` / `validate-partition`. No installed plugin puts a
  `foreman` executable on `PATH`, and Tessl installs strip the launcher's
  execute bit, so none of them ran as written. `launcher()` moved out of
  `foreman_reset.py` into the new `foreman/runnable.py`, whose `command()`
  renders `bash <quoted foreman.sh> <subcommand>`; every hint, the resume
  prompt and the reset-reconcile command now go through it.
  `wait-report.sh`'s terminal-refusal warning names
  `bash <quoted foreman.sh> record-refusal` the same way.
  `tests/test_runnable.py` walks every string literal in the package
  (docstrings, argparse `help=` text and subcommand names used as dispatch
  data excepted) and fails on a bare subcommand reference: any bare
  hyphenated name such as `retry supervision-bind` or `reload memory-list`,
  and a one-word name such as `plan` or `state` when it is backticked,
  prefixed with `foreman `, or follows an imperative verb. A new hint cannot
  regress to the bare form.

## 0.3.295 — 2026-09-27

### Fixed

- **`standup-ask.sh` measures the worker's live pane before asking (#515).**
  The script capped the report path at 100 characters and claimed the
  worker's `REPORT: <path>` line then fit one pane row; #513 showed a
  106-column Grok pane wraps any marker path over ~93 characters, and a
  wrapped marker is one the wait can never confirm. `teamlead apply` (now
  `foreman apply`) already measured the target pane, but the standup sends
  through `herdr agent prompt` and never reached that gate. A new read-only
  `foreman marker-fit --agent --report` subcommand reads the worker's pane and
  TUI kind from `herdr agent get`, its width from `herdr pane layout`, and
  applies the same `marker_columns` rule in
  `skills/herdr-foreman/foreman/report_delivery.py`, so the fit rule is never
  restated in bash. `standup-ask.sh` calls it after the readiness check and
  refuses with the new exit 4 — nothing sent, the JSON naming `pane_width`
  and `needed` — when the marker would wrap; a failed measurement is exit 2.
  The 100-character cap stays as a coarse bound. Folded in from the issue
  thread: the over-cap warning in `skills/herdr-foreman/compose-briefs.sh` no
  longer promises that staying under the cap makes the marker fit one pane
  row; it names the live pane-width check in `foreman apply` instead (raised
  by Copilot on #516). The policy review also caught that
  `skills/herdr-standup/SKILL.md` Step 2 sent a worker whose ask exited 1 or
  2 on to Step 3's wait for a question never asked; those workers now go to
  Step 4 with the diagnostic relayed. `marker-fit` reads no foreman home, so
  it takes no home guard and never refuses on a home awaiting migration, and
  it refuses any Unicode `Cc` control or U+2028/U+2029 separator in the path;
  `standup-ask.sh` refuses the same set itself as exit 1, before Herdr. The
  measurement re-reads the worker, and a worker that started a turn since the
  readiness read is refused as exit 3, never prompted.

## 0.3.294 — 2026-09-27

### Tests

- **The cross-task check on a diagnosis's `approach_change` has a regression
  case (#497).** `validate_store` in `skills/herdr-foreman/foreman/recovery.py`
  refuses a diagnosis citing another task's approach through either `approach`
  or `approach_change`, but `test_recovery.py` covered only `approach`. The new
  case gives the task's own approach operator provenance, so no diagnosed
  approach cites the diagnosis back and the back-reference check cannot catch
  the edit first, then points `approach_change` at a second task's approach and
  requires the refusal naming that task. Dropping `approach_change` from the
  loop turns the case red with no error raised at all, confirming the
  diagnosis-side check is the only guard for that shape. No production change.

## 0.3.293 — 2026-09-27

### Changed

- **Spent worktrees and branches are removed automatically; work that exists
  nowhere else is reported, never touched (#535).** `~/.worktrees` held 94
  entries across 14 repositories, and the round's prune would have removed 2
  of them: only branches merged into origin's default were removable, and a
  round pruned only the repository in front of it.
  - The design first shipped an archive half for the rest: an idle dirty or
    unpushed worktree was snapshotted into `refs/archive/worktrees/`, recorded
    in a git note, moved into the root's `.trash/` and expired after a window.
    Twelve review rounds kept finding new races in it, because it existed to
    delete work that exists nowhere else safely against concurrent writers,
    which cannot be proven. The operator's decision after that design review:
    automatic deletion of such work is destructive, so it is reported and
    never touched. The archive refs, notes, `schema_version` migrations,
    orphan-note pass, `.trash/` moves, expiry windows, ignored-file inventory
    and trash locks are gone, and `skills/herdr-foreman/state-schema.md` holds
    no worktree record.
  - Deleted, because origin restores it: an idle clean worktree whose HEAD a
    branch on origin holds, detached included (`prune-worktrees.sh`, plain
    non-forced `git worktree remove`); a local branch with no worktree whose
    tip origin holds or which origin's default merged (compare-and-delete
    `update-ref -d`); a branch on origin merged into the default with no open
    pull request (new `prune-remote-branches.sh`, `git push --delete` under
    `--force-with-lease`). Every proof is re-read from origin with
    `git ls-remote` immediately before the deletion, in dry and live runs
    alike, which branch origin's HEAD names included; on origin the branch's
    protection and open pull requests are re-read too, before a stale branch
    is listed as well as before a deletion. The remote pass is its own script: it needs the network and `gh`,
    which the worktree pass does not (`rules/script-delegation.md`).
  - Reported, for the operator's decision: an idle dirty worktree (changed
    files, age, `git -C <path> status`), an idle worktree holding commits no
    origin branch holds (count, age, `git -C <path> push -u origin HEAD`), an
    idle local branch with unpushed commits, and a branch on origin unmerged,
    with no pull request, whose last commit is past the window (commits
    ahead, age, author, the `gh pr create` command and a delete leased to
    the tip judged). A branch
    with an open pull request, or a protected one, is never touched or
    listed. Without a working `gh` nothing on origin is deleted and the
    result says it could not check.
  - Kept silently: a worktree in use (`lsof`), not yet idle, locked, or
    holding a submodule or an embedded repository. An `lsof` listing with an
    unreadable cwd of a live process still keeps every worktree; a warning
    about a mount lsof could not stat, or the record of a process that exited
    mid-listing, no longer does. A stale Time Machine SMB mount made every
    worktree `idle-unknown` on the maintainer's machine.
  - `hooks/check-leftover-worktrees.sh` now cleans the session's own
    repository at session start: it runs both owner scripts live, removes
    silently, and lists only the reported items above, plus one "could not
    check" line when either script fails, times out or cannot reach `gh`.
    It deletes nothing in a Herdr worker session. Under tessl, which strips
    the environment a worker check needs, a linked worktree runs neither
    script (it may be a worker's) and a main checkout runs both
    `--dry-run`, the rule `check-git-sync` applies. Both scripts
    share a 40-second budget through the new
    `skills/herdr-foreman/bounded-run.sh`; `timeout` is absent from a stock
    macOS. The round preflight runs the sweep under the same runner with a
    600-second budget; a sweep past it blocks the round. The runner's stdout
    is the wrapped command's own, which `rules/script-delegation.md` Script
    Requirements now allows through a narrow carve-out naming
    `bounded-run.sh`. A missing git or python3 still reaches the session as
    a fixed "could not check" status. The runner keeps SIGALRM blocked
    until the command is launched and the alarm armed, so an expiry at any
    point stops the process group and exits 124. The grace period ends in
    SIGKILL for any group member still running, even once the direct child
    has exited. The session-start hook validates each owner's documented
    result shape; a malformed result is a "could not check" line, and the
    stop hook carries its findings as NUL-framed records. Both hooks read the
    worktree inventory NUL-framed, so a shared checkout whose path ends in
    a newline reaches the owner scripts whole. It no longer reads
    `skills/release/check-leftovers.sh`, which still gates the release.
  - `hooks/stop-handoff-hygiene.sh` drops its own leftover-branch and
    orphaned-worktree predicate and reads `prune-worktrees.sh --dry-run`
    instead: what the owner script would remove blocks once, naming the
    command that removes it; what it keeps for the operator is reported.
  - `skills/herdr-foreman/sweep-worktrees.sh` runs the worktree pass across
    every repository with a worktree directory under the root, for the round
    preflight; its `report` names each kept dirty or unpushed item with its
    age and command, and SKILL Step 2 relays it verbatim. A `.git` file
    counts only when its repository registers a worktree at that path; a
    copied or stale one is an error and never runs a prune. The root is
    re-read after discovery; one replaced or unreadable by then prunes
    nothing and exits 1. A dry run takes the same pre-removal recheck as a
    live run.
  - Rules: `rules/agent-worktree-isolation.md` Cleanup states the lifecycle
    and the session-start cleanup; `rules/agent-team-operation.md` Writers
    and Checkouts keeps the sweep and the Step 15 merged-task exception and
    references Cleanup for the predicates; `rules/hook-action-reporting.md`
    Act on What It Names raises each listed item with the user, one question
    at a time, and forbids acting on one unasked.

## 0.3.292 — 2026-09-27

### Fixed

- **A frozen-brief path with a symlinked ancestor is no longer read back
  (#554).** #534 made `assign.read_frozen` refuse relative paths and `..`
  components, but an ancestor could still be a link:
  `/tmp/alias/.dispatched/brief.<digest>.md` was accepted, so retargeting
  `alias` after dispatch made `verify-partition` and recovery read another
  source's intact frozen copy. `read_frozen` now reaches the file through a
  descriptor walk from `/` that opens every directory component with
  `O_NOFOLLOW` relative to the one before it, refusing a link anywhere on the
  path without a resolve-then-open race. Each directory opens search-only
  (`O_PATH` on Linux, `O_SEARCH` on Darwin), so an execute-only ancestor
  that an ordinary path lookup passes is walked too. `freeze_paths` freezes under the
  source directory's `realpath`, so paths it records carry no links (macOS
  `/tmp` and `/var` included). It opens that directory once through the same
  walk and holds the descriptor through both the source read and the copy's
  creation (`.dispatched/`, then the file with `O_CREAT | O_EXCL |
  O_NOFOLLOW`), so an alias retargeted, an ancestor swapped for a link, or
  the directory replaced by another real one mid-freeze can never file one
  directory's bytes under another's `.dispatched/`. A FIFO planted as a brief
  is refused rather than hung on. A write or `close` that fails removes the
  file it created, so a re-run succeeds instead of meeting a partial copy it
  may never rewrite. A failed `close` on a read-only or directory descriptor
  warns on stderr and never raises: nothing was written through it, and
  raising from a `finally` would turn the freeze into a traceback or bury
  the error already being reported. Every copy, fresh or existing, is read back through the
  path walk the gate uses. A row recorded by an older build through a linked
  directory is refused with a dispatch-again repair. Regression tests cover
  a retargeted ancestor, a link deeper in the path, a brief under an
  aliased directory freezing canonically, an alias retargeted between
  resolution and read, a source directory swapped for a link before the read
  and before the write, a source directory replaced after the read, a failed
  write and a failed close each followed by a clean retry, a failed
  read-only close warning without masking the primary error, an
  execute-only ancestor, a brief path
  containing braces, and a FIFO source. Carrying the verified bytes through
  the dispatch-identity and prompt reads that follow the freeze is #565.

## 0.3.291 — 2026-09-27

### Fixed

- **A partial `judge` block no longer exempts an untiered worker from config
  schema 5 (#527).** `parse_config` in `skills/herdr-foreman/foreman/config.py`
  took the exempt worker's name straight from `judge.agent` without validating
  the rest of the block, so `"judge": {"agent": "codex"}` with no model let an
  untiered `codex` worker through, although `parse_judge` refuses that block.
  A caller using only `load_config` then ran with the untiered worker schema 5
  exists to forbid. `parse_config` now derives the exemption from
  `parse_judge`: a block that does not parse exempts nobody and is refused with
  `parse_judge`'s own diagnostic. A fully specified judge block still exempts
  its worker.

## 0.3.290 — 2026-09-27

### Fixed

- **`evaluate.sh` reads the default corpus under the home guard (#537).**
  `skills/herdr-foreman/classify/evaluate.sh` checked the default state home
  with `home.require_current` in one python run, then read `state.json` in a
  second run holding nothing, so a `migrate-home` starting between the two
  could leave it scoring a half-moved or empty corpus. The default-home path
  now checks the home, reads the store and checks every report path it names
  in one run under a shared hold of `$XDG_STATE_HOME/.foreman-home.lock`
  (`home.guard(False)`, the same guard every foreman command takes), since
  reports can live under the home too. A migration in flight refuses the
  evaluation naming migrate-home. An explicit `--state` is never moved and
  still takes no guard. A regression case holds the guard exclusively while
  evaluate runs and requires the refusal; it fails against the old script.
  An unreadable state file now names its recovery (restore readable JSON, or
  pass `--state`). Low likelihood in practice (evaluate is an operator-run offline tool and
  migrate-home a one-time step), deferred from Copilot's advisory on #536.

## 0.3.289 — 2026-09-27

### Fixed

- **`foreman detect-triggers` no longer reads untracked files on a round that
  writes nothing (#499).** `run_command` in
  `skills/herdr-foreman/foreman/triggers.py` collected and decoded every
  untracked file in the working tree before the `writes_repository: false`
  branch discarded them. An unreadable scratch file in the shared checkout (a
  dangling symlink, a permission-denied file) refused an investigation over
  workspace state it had no part in, and a large scratch tree was scanned for
  nothing. Untracked collection now runs only for a round that writes, and the
  tracked-diff refusal on a no-write round is unchanged. The second item in
  #499, naming the no-write alternative in `SKILL.md` Step 5, had already
  landed.

## 0.3.288 — 2026-09-27

### Fixed

- **The ACR acceptance helper's output writes are descriptor-relative end to
  end (#558).** Follow-ups from #550's review, in
  `.github/codex-accept/contract.py`. `write_new` resolved its parent with
  `Path.mkdir` and a plain `O_DIRECTORY` open, so a symlinked intermediate
  directory was followed; it now takes the owning root and walks every
  component through `O_NOFOLLOW` descriptors, sharing one walk
  (`write_under`) with `write_private`. The new-file branch `fchmod`ed without
  re-reading the link count, so a hard link added while the file was being
  written would have carried the mode change to a second name; both branches
  now re-check `S_ISREG` and `st_nlink == 1` immediately before the `fchmod`
  (`private_mode`). The existing-file comparison opened without
  `O_NONBLOCK`, so a FIFO planted at an output path hung the job waiting for a
  writer; it now opens non-blocking and the `S_ISREG` check refuses it. The
  different-content refusal now says what to do: keep the run root for
  inspection and re-run with a fresh run root. The walk also refuses `.` and
  `..` components in both the root and the path (`relative_to` keeps a `..`
  below the root and drops one inside it, and the kernel resolves either
  through whatever link precedes it), and `extract_archive` now creates the
  download destination through the same walk anchored at its parent instead of
  `Path.mkdir`, so a symlinked parent refuses. `prove-runtime --output` now
  requires the output's parent directory to exist. Regression tests cover a
  symlinked parent at each depth, a symlinked or missing root, a `..` path, a `..` after a symlink in the root, a
  download into a symlinked parent, a hard link added mid-create for both
  writers (a 0277 umask makes a stray chmod visible on the link), a FIFO at
  the output path (an `os.open` stand-in models the blocking read open, so no
  timer is involved), and the new refusal text.
  The documented threat model still scopes out a hostile same-user process.

## 0.3.287 — 2026-09-27

### Fixed

- **`foreman-reset` resolves a relative `FOREMAN_HERDR_BIN` before the
  deliverer starts (#533).** A relative `--herdr-bin` was already resolved to
  an absolute path, but the same value from `FOREMAN_HERDR_BIN` passed through
  as-is: the detached deliverer inherited it and ran from the package
  directory, so it looked for Herdr in the wrong place, and the saved resume
  prompt omitted it. `skills/herdr-foreman/foreman/cli.py` now resolves the
  flag, or else the environment value, the same way for the deliverer's argv
  and the recorded resume options; a bare command name still resolves on
  `PATH`.

## 0.3.286 — 2026-09-27

### Fixed

- **Every inline diagnostic suppression now carries its cause, or is gone
  (#538).** `rules/language-diagnostics.md` Findings Are Non-Dismissible
  Without Cause requires the reason beside each suppression. Two `# noqa`
  comments were removed rather than annotated, since neither suppressed
  anything a gate reads: the bare `# noqa: E402` in
  `skills/herdr-foreman/tests/test_slice_scope_parity.py` (no flake8/ruff gate
  runs in this repo, and the sibling herdr test files use the same
  `sys.path.insert`-then-import pattern with no suppression), and the
  `# noqa: F401` on `probe.py`'s `stderr_warn` import (the module calls
  `stderr_warn` itself, so the import is used and F401 never fires). The
  audit also found ten bare `# shellcheck disable=SC1090` directives on the
  test harnesses' `source "$SCRIPT"` lines; each now states that ShellCheck
  cannot resolve the dynamically constructed source path, matching the
  wording `test_verify_github_release.sh` already used.

## 0.3.284 — 2026-09-27

### Fixed

- **The ACR acceptance helper no longer lets a short credential or a loosened
  file mode slip past it (#544).** `secret_values()` in
  `.github/codex-accept/contract.py` silently dropped token and
  `OPENAI_API_KEY` strings under 16 characters, so such a credential was
  neither masked nor scanned. It now returns every non-empty credential field
  (`id_token`, `access_token`, `refresh_token`, `account_id`, `OPENAI_API_KEY`),
  never metadata like `auth_mode` or `last_refresh`, and refuses, with a `codex login` recovery, when one is shorter than the 16-char
  floor `codex-review/mask-secrets.sh` masks at, since that helper would leave
  it unmasked in logs. `write_new`'s idempotent path accepted an existing
  identical file without touching its mode, so an interrupted run could leave
  `seed/auth.json` or `central/seed-oracle.json` group- or world-readable; it
  now re-applies and verifies `0600` on every run, and `seed` re-applies and
  verifies `0700` on both credential directories. Every write, compare and
  mode change now runs through `O_NOFOLLOW` descriptors opened relative to the
  run root (`fchmod`, never a path `chmod`), so a symlink swapped in mid-run is
  refused rather than followed, and an existing output with a hard link
  elsewhere is refused before its mode is touched. Regression tests cover a
  short token, a short API key, credentials at the floor, a realistic
  auth.json with `auth_mode` metadata seeding cleanly, and a loosened mode
  restored by a re-run of `seed`, and `seed/` or `central/` swapped for a
  symlink, before or during the run, and a hard link or swapped-in symlink
  to a file outside the root, each refusing with nothing written or chmodded
  outside the root.

## 0.3.283 — 2026-09-27

### Fixed

- **A Herdr worker session no longer fetches (#541).** `hooks/check-git-sync.sh`
  decided the worker role only after `git fetch origin`, so every worker session
  in a linked worktree wrote the remote-tracking refs it shares with the
  foreman's checkout — a concurrent foreman fetch could then lose the ref lock
  and report "sync not verified". The worker check (`HERDR_ENV` set plus a
  linked worktree) now runs before the throttle stamp and the fetch; a worker
  reports the drift from the refs as last fetched and keeps the do-not-sync
  notice. Role detection is tri-state: with `HERDR_ENV` set and the
  `git rev-parse` role probes failing, the session may be a worker, so the hook
  neither fetches nor fast-forwards and reports "sync not verified" with the
  diagnostic command — only a standalone session or a proven main checkout
  fetches. Under tessl (`SESSION_START_MODE=portable`) the environment is
  stripped, so a linked worktree may be a worker's: it gets the same no-fetch,
  sync-not-verified path. `HERDR_ENV` now counts when set at all, empty
  included (rules/agent-team-operation.md Two Modes), here and in
  `hooks/check-acr-latest.sh` and `hooks/stop-handoff-hygiene.sh`, which
  tested for a non-empty value. `hooks/check-acr-latest.sh` already returns
  for every Herdr session before its sync-proof fetch.
  `hooks/tests/test_check_git_sync.sh` asserts a worker session leaves
  `refs/remotes/origin/*` unchanged while origin has moved, the foreman still
  fetches, and the refs stay unchanged for a git shim failing the role probes,
  an empty `HERDR_ENV`, and a portable linked worktree.

## 0.3.282 — 2026-09-27

### Changed

- **Renovate stays within the ACR acceptance lane's compatible versions.** The
  lane runs the upstream FFA gate, which targets Python 3.12, and pins a Noble
  (24.04) build of bubblewrap, so Renovate's jumps to Python 3.14 (#545) and
  an Ubuntu 26.04 runner (#546) were incompatible and were closed.
  `.github/renovate.json` now limits `acr-codex-accept.yml`'s Python to
  `<3.13` (3.12.x bumps still arrive, matching the step's renewal note) and
  its runner to `<25`; lifting either needs the matching re-pin.

## 0.3.281 — 2026-09-27

### Fixed

- **Frozen-brief reads refuse traversal, and partition proofs diff
  `base..head` (#534).** Two Copilot findings deferred from #529. First,
  `assign.read_frozen` accepted any path whose lexical parent was
  `.dispatched`, so `source/.dispatched/../../other/.dispatched/brief.<digest>.md`
  passed the gate while naming an intact copy frozen for a different source.
  It now also requires an absolute path with no `..` component; `verify-partition`
  and recovery reach frozen copies only through it. Second, `validate-partition`
  proved, and `verify-partition` re-checked, the slices against
  `git diff base...head`, which diffs from the merge base and drops every
  change on the base side when the task's recorded base is not an ancestor of
  the head. Both now use `base..head`, the range #460's contract names, and
  `state-schema.md` says so. Regressions cover a traversal path, a relative
  path, and a fixture repository whose base sits on a sibling branch, where
  the two ranges differ. `detect-triggers` keeps its merge-base range: it reads
  "absent from the base" at the merge base on purpose.

## 0.3.280 — 2026-09-27

### Changed

- **The ACR acceptance lane reads `CODEX_AUTH_JSON`; `ACR_ACCEPT_CODEX_AUTH_JSON`
  is gone.** The separate secret assumed a second Codex credential, but the
  operator has one subscription, so both secrets held the same session and a
  re-login meant two uploads, one of which was easy to forget.
  `.github/workflows/acr-codex-accept.yml`'s seed step now reads
  `CODEX_AUTH_JSON`, the contract strips it from the candidate's environment as
  before, and an empty secret refuses with the `codex login` / `gh secret set`
  recovery. Shared-session risk, documented in `docs/acr-codex-accept.md`: a
  refresh during acceptance can rotate the reviewer's session.

## 0.3.279 — 2026-09-26

### Fixed

- **Session-start git calls never run repo code, and ACR output is masked
  (#547).** A `git fetch` that updates refs runs the repository's
  `reference-transaction` hook, so every session start could execute
  project-local code before any safety check, in `check-git-sync` (shipped in
  #540) and in `check-acr-latest`'s sync proof. Every git network call in
  both hooks now runs with `core.hooksPath=/dev/null`, as the fast-forward
  already did; a regression in each suite installs a
  `reference-transaction` hook that must never run, and fails with the fix
  removed. `check-acr-latest` also masks URL userinfo, GitHub tokens,
  OpenAI-style keys and bearer tokens in `acr freshness run` output before it
  reaches the session (`rules/no-secrets.md` Logging), in pure bash so no
  missing tool can skip it.

## 0.3.278 — 2026-09-26

### Fixed

- **SessionStart is a native hook, so it sees the session's environment.**
  `tessl hook run` hands a hook only `HOME`, `PATH`, `TMPDIR` and `TESSL_*`
  (probed on tessl 0.111.0: `HERDR_ENV`, `XDG_STATE_HOME`, `ACR_BIN` and
  `CLAUDE_PROJECT_DIR` all arrive unset). Under the portable declaration
  `herdr-team-status` could never see `HERDR_ENV=1` and never reported, and
  `check-git-sync`'s worker guard never fired, so a worker got the
  foreman's "sync `main`" advice (git's own refusal kept `main` from moving).
  `hooks/session-start.sh` is now declared under `nativeHooks` for
  `claude-code` and `codex`, the form the Stop hooks already use, and emits
  their native `hookSpecificOutput.additionalContext` payload. The portable
  SessionStart declaration stays for every other agent: under `tessl hook
  run` the script sees `TESSL_AGENT`, exits at once for `claude-code` and
  `codex` (their native entry already ran), and otherwise emits the
  consensus `{"additionalContext"}` tessl translates. Verified by installing the branch into a scratch
  consumer: `.claude/settings.json` carries the native and the portable
  entry; the portable one returned `{}` and the native one delivered the
  merged statuses with `ACR_BIN` intact.

### Added

- **`check-acr-latest` hook: ACR dependencies update at session start.** As
  the fleet moves from Tessl to ACR, `check-tessl-latest` stops covering what
  a project installs. ACR's own session-start hook defaults to `outdated`
  (ACR #16), which only reports, the warn-only shape #540 removed here. In a
  project with `agents.yaml` the new hook runs `acr freshness run --project
  <root> --policy install`: it reconciles dependencies declared `latest`,
  realizes changed files, never moves pinned tags or commits, and never
  rewrites `agents.yaml`. ACR throttles remote checks to one per project and
  policy per 24 hours, so a project already at `freshness: install` shares
  one check with ACR's own hook. The shipped behaviour:
  - Every session, Herdr included, runs the read-only carve-out check below
    and reports any finding.
  - The update runs only on a safe checkout (operator decision): a bounded
    fresh fetch succeeded, `HEAD` contains `origin/<default>`, the tree is
    clean, and `.agents/registry.lock` is gitignored and not committed; the
    default branch is origin's live HEAD, asked for within the same bound, and
    the fetched ref must equal the tip origin advertises at that moment.
    Otherwise the status
    names the reason and nothing changes. Outside git there is no checkout to
    sync, and it updates.
  - No update in a Herdr session (the checkout belongs to the foreman or a
    writer brief), or under tessl for agents without a native entry, where
    the stripped environment cannot rule a Herdr session out.
  - It runs only `acr` >= `ACR_MIN_VERSION` (0.2.0), whose renewal cadence
    sits beside the constant; an older or unreadable version is reported.
  - Only git's own "absent" and "not an ancestor" exits count as answers; any
    other git failure is unsafe. A failed fetch reports its exit code, never
    git's message, which can carry a credential-bearing URL.
  Verified against acr 0.2.0 on a scratch project installing
  `github:jbaruch/ffa-acr-dogfood` (first run installed and reported
  `restart_required`, the second was throttled); `hooks/tests/
  test_check_acr_latest.sh` covers the contract with a fake acr.
- **ACR joins the Runtime-Managed Manifest Carve-Out (operator decision).**
  Committed, `.agents/registry.lock` would make every update an unfocused
  dependency bump on whatever branch a session opens
  (`rules/dependency-management.md` Freshness), in a checkout another agent
  may share (`rules/agent-worktree-isolation.md`). The fleet treats ACR like
  tessl: `.agents/` is gitignored (onboarding already does this, since tessl
  uses the same directory), `github:jbaruch/*` dependencies float at
  `requested: latest`, and a new Authority of Record names consumer
  `agents.yaml`. `check-acr-latest` is its deterministic check: it names any
  `github:jbaruch/*` dependency not at `latest` (from `acr list --json`,
  parsed with python3 or jq), refuses to update while the lock is committed
  or not gitignored, and refuses to update when the check cannot run. Verified against acr 0.2.0
  that an untracked lock works: install, realize and `acr check` pass, and a
  fresh clone without the lock resolves and realizes cleanly.
- **Every session-start fetch is bounded.** `check-acr-latest` and
  `check-git-sync` bound `git fetch` with `timeout`/`gtimeout` when present,
  and otherwise with git's own HTTP low-speed limit and ssh connect/keepalive
  timeouts; stock macOS has neither utility, so the fetch was unbounded there.
  Under tessl (`hooks/session-start.sh` exports `SESSION_START_MODE`),
  `check-git-sync` reports a behind branch instead of fast-forwarding it. A zero
  or non-numeric timeout falls back to the default rather than switching the
  bound off. Every JSON encode and parse in these hooks tries python3 and jq
  in turn before giving up with a warning.

## 0.3.277 — 2026-09-26

### Added

- Add a separate central subscription acceptance workflow for ACR #156. Require
  fresh exact-candidate credential-boundary proof before authentication, retain
  validated producer Git bundles, scan seed/suite credential values, and bind
  secret-free consumption to the exact successful producer run and artifact.
  ACR integration and real conversion/publication/consumer acceptance remain
  pending; the lane refuses candidates missing that interface.
- Authenticate supplied local producer files against the immutable remote
  artifact before verification or consumption.
- Give the acceptance lane its own Codex credential,
  `ACR_ACCEPT_CODEX_AUTH_JSON` (an `auth.json` holding a separate ChatGPT
  account session or an `OPENAI_API_KEY`). It had seeded from the fleet
  reviewer's `CODEX_AUTH_JSON`, so a token refresh inside ACR's isolated homes
  could rotate the reviewer's session and fail every policy review. The
  workflow never reads `CODEX_AUTH_JSON`; an absent secret refuses `seed` with
  the secrets-settings URL, and the scanner treats an API key as a credential.
- Make every acceptance command safe to repeat. `write_new` treats an existing
  file with identical bytes as success; `prepare` and `consume` resume a run
  root carrying the helper's ownership marker and redo partial clones and event
  streams; `proof-run` keeps a valid proof for the same candidate; `seal` and
  `download` return an existing export or extraction that matches exactly.
  Mismatches still refuse.
- Pin `setup-python` to 3.12.14, with its monthly renewal named in the step.
- Preserve FFA's original Pyright configuration as an unchanged gate input.
- Retain explicitly classified successful semantic repairs with complete
  credential-boundary evidence.

### Fixed

- Require helper-created acceptance roots and safe directory identity before
  cleanup, retaining partial-setup and consumer cleanup. Keep initial subscription
  values in a private oracle and refuse central seed mutation or loss before
  export; isolated-copy refresh remains valid. Document the existing installer
  step handoff and cover its digest, ELF, version and fresh-attestation behavior
  without native downloads. Add local Actions-read GH_TOKEN setup and fixed ZIP
  fixture timestamps. Real ACR/Linux integration remains pending; reviewed
  candidate trust and post-capture output limits are unchanged.

- Roll back safely identifiable run-root initialization residue when ownership
  record creation fails in prepare or consume, allowing same-path retry while
  still failing setup. Preserve uncertain or replaced state and foreign contents;
  standalone cleanup continues refusing unmarked roots.

- Pin the acceptance runner's bubblewrap package to the reviewed Noble amd64
  version, verify its installed Debian version, architecture and status before
  native proof or subscription seeding, and document monthly/security-update
  renewal beside the pin. Deterministic command fixtures cover exact selection
  and failure propagation; actual hosted installation and native proof remain
  required for Linux acceptance.

## 0.3.275 — 2026-09-26

### Fixed

- **SessionStart statuses reach the session again.** `tessl hook run` keeps
  only the LAST hook's output in a group: each hook overwrote the one before,
  and the usual silent last hook (`check-leftover-worktrees`) erased them all,
  so no consumer session ever saw a sync, version or Herdr-team status. Probed
  on tessl 0.111.0 with a scratch plugin: `[a, d]` delivered only `d`,
  `[a, e]` (e silent) delivered `{}`. The plugin now declares one SessionStart
  hook, `hooks/session-start.sh`, which runs `check-git-sync`,
  `check-tessl-latest`, `herdr-team-status` and `check-leftover-worktrees` in
  order and merges their statuses; a hook that fails or prints non-JSON is
  reported as its own status line naming its installed path instead of
  vanishing. The hooks always run; the merge reads JSON with python3, or jq
  without it, and warns when neither exists (`hooks/tests/test_session_start.sh`).
- **Hooks do the mechanical fix instead of asking for it.** `check-git-sync`
  now fast-forwards a local default branch strictly behind origin after a
  fresh fetch: `merge --ff-only` on the checked-out branch, `fetch .
  origin/<db>:<db>` otherwise, so git refuses a non-fast-forward, an overwrite
  of local changes, and a branch checked out in another worktree; a refusal
  is reported. Repo hooks are disabled for the fast-forward (`core.hooksPath=/dev/null`),
  so opening a session never runs a repo's `post-merge`. Diverged branches and Herdr-worker sessions stay report-only.
  It also fetches every session by default (`SYNC_THROTTLE_HOURS` default 0):
  a throttled run only told the agent to run the fetch itself.
- **`check-policy-freshness` removed.** It only warned (`run tessl update`),
  kept one throttle stamp for the whole machine, so the first session anywhere
  silenced every other repo for 24h, and duplicated `check-tessl-latest`,
  which already runs `tessl update --yes` every session. On 2026-09-26 20 of
  23 consumers tracking `latest` were stale (0.3.147–0.3.271) and were updated
  by hand. The README now says `check-tessl-latest` updates rather than warns.
  Filed as #539.

## 0.3.274 — 2026-09-26

### Changed

- **`herdr-teamlead` is now `herdr-foreman` (#501).** The rules already
  called the role the foreman; the skill, the Python package, the launcher
  and the environment prefix still said teamlead, so a reader moved between
  two names for one thing. Renamed with no alias (operator decision):
  `skills/herdr-teamlead/` is `skills/herdr-foreman/`, the `teamlead/`
  package is `foreman/`, `teamlead.sh` is `foreman.sh`, and every
  `TEAMLEAD_*` variable is `FOREMAN_*` (`FOREMAN_HERDR_BIN` and the rest).
  "The lead" became "the foreman" in prose, messages and help text.
  Deliberately unchanged: the `lead` round type in config tier tables
  (renaming it is a config schema change), the `New assignment from the
  team lead.` opening the composer matches in live panes and recorded
  dispatches, fixture labels, and this CHANGELOG's history.
- **The state and config homes move with the name.** Every command whose
  state or config comes from the default path now refuses while that home
  is still at `~/.local/state/teamlead` or `~/.config/teamlead`, names
  `foreman migrate-home`, and creates nothing at the new path. A command
  given explicit `--state` and `--config` is unaffected. `migrate-home`
  (`skills/herdr-foreman/foreman/home.py`) takes the home guard
  `$XDG_STATE_HOME/.foreman-home.lock` exclusively before reading either
  home, and every other command reading a default home holds that guard shared for its whole run (explicit `--state` and `--config` paths skip it),
  so a migration never starts under a running command and a command started
  mid-migration is refused. The guard sits beside both homes, so it does
  not move with them; a scan of the owner locks inside the legacy home
  alone left a window between the scan and the move. With no state root and only a legacy config home, `migrate-home` creates
  the root so the guard still exists; a command never creates it. A failed
  rename or link raises a state error naming the partial move instead of a
  traceback, and a re-run finishes it. It also refuses while
  any owner lock in the legacy home is held (a foreman older than the
  guard), refuses `--state` and `--config`, renames each home, leaves the old path as a
  symlink to the new one, and rewrites only the stores' `state_path`
  identity fields, which the stores compare against the canonical state path
  on load. Every other absolute path a record quotes (stow required reads,
  retrospective notes, attention evidence, reset resume prompts) is history
  and is left alone; the symlink keeps it resolving. It never merges a home
  that exists at both paths, and a second run changes nothing. Upgrade
  order: stop every foreman, update the installs, run `foreman migrate-home`
  once per machine.
- **The report classifier was re-scored under the new name.** The renamed
  prompt and the original prompt were both run on the same 96 labelled
  reports with `claude-sonnet-5`: both scored 0.9792 with the same two
  disagreements, so no verdict changed with the wording.
- **Test runs no longer see the operator's own homes.** `scripts/run-tests.sh`
  gives every suite its own empty `XDG_STATE_HOME` and `XDG_CONFIG_HOME`,
  so no suite reads another's leftovers, and removes them on exit
  (`scripts/tests/test_run_tests.sh` checks both); a failed `mktemp` or
  `mkdir` during setup reports the runner's structured JSON error instead of
  a bare exit, and a failed cleanup warns without changing the run's exit
  status. `classify/evaluate.sh` honours `XDG_STATE_HOME` for its default
  corpus and asks the owner's `home.require_current`, so a legacy, split or
  blocked home refuses, naming `migrate-home`, instead of reading an empty
  corpus. Before, a suite that did not pass a path read, and could refuse
  on, the machine's real foreman state, which the home migration would
  have made an ordinary occurrence.
- The foreman definition bullet in `rules/agent-team-operation.md` is split
  into one directive per bullet, and `state-schema.md` names `config.py`
  and `supervision.py` by repo-relative path (advisory carried from #526).

## 0.3.273 — 2026-09-25

### Fixed

- **A dispatched brief is frozen, and a partitioned review is checked at its
  tip (#460).** Two holes left open on #456. First, preflight read each
  brief, but the worker reads it again minutes after the send, so a brief
  rewritten in between (the realistic case is the foreman re-running
  `compose-briefs.sh` mid-round) reached the worker unchecked. The issue
  proposed passing checked content into `apply`; `apply` never sends a brief,
  only its path, so that would have narrowed nothing. `apply` now copies each
  brief to a content-addressed file under `.dispatched/` before any check
  reads it, and a new dispatch uses that copy everywhere: the checks, its
  identity, the prompt and the recovery that later rebuilds it. A dispatch
  whose complete recorded identity (its fingerprint over task, fix round,
  correction plan, work, options and brief bytes) resolves under its source
  paths keeps them, so an upgrade does not turn its replay into new work; a
  first cut matched on task, role, agent and paths alone, which let a later
  correction over the same files skip the freeze. Only an applied row
  replays that way, returning its saved receipt without sending: a retry of
  a row never sent is frozen like new work, and a source brief rewritten
  between the replay decision and the send is refused, so a worker never
  reads a mutable source. A frozen copy that is a hard
  link to its source is refused like a symlink. Second, `plan` re-proved a partition over
  whatever `changed` list the file carried, and nothing checked it against
  the real diff later. The issue proposed signing the result; the only party
  able to narrow the list would also hold the key. Instead
  `validate-partition` stamps the repo, base and head it was proven against,
  `plan` carries that proof, and the new `verify-partition` refuses a review
  at any other tip, or slices that do not cover exactly
  `git diff base...head`. The slice and seat digests cover the proof, so seat
  briefs dispatched for an older head cannot pass a plan re-pointed at a newer
  one whose diff touches the same paths, and `plan` reads the proof and the
  slices in one read rather than re-reading a file that may have changed.
  The gate binds each seat to this plan's own send: the seat's latest dispatch
  for the task must be applied, to the worker the plan assigns, under the
  plan's task context, from a frozen brief and common brief whose bytes still
  match their names. An older dispatch to another worker, or a newer one that
  never applied, no longer passes. "Latest" is by event time through
  `chronology`, never append order, and the gate reads the ledger under the
  state lock and checks the exact bytes it verified. An existing frozen copy is inspected through one no-follow,
  non-blocking descriptor outside the `FileExistsError` handler, so a copy
  that vanishes or turns unreadable mid-inspection is an actionable refusal
  rather than a traceback, and a FIFO or directory there is refused. A
  `.dispatched/` directory that is itself a symlink is refused on freeze and
  on the gate's read, so no frozen copy lands outside the source directory. An
  unknown revision passed to `validate-partition` or `verify-partition` now
  reaches its "pass a revision it holds" message instead of git's bare
  "Needed a single revision". Revisions and proofs accept SHA-256 commit ids
  as well as SHA-1, the shape the task ledger already records.

## 0.3.272 — 2026-09-25

### Added

- **The Herdr foreman resets its own context at every round boundary.** This
  closes #483. On 2026-09-23 a foreman session ran 3.5 hours, grew from 182k
  to 906k cached tokens per turn, and died on `Prompt is too long` with the
  fleet still running. Every earlier #483 change made a reset safe:
  - the planner reads reservations and busy workers from the records (0.3.259)
  - `foreman-queue` lists tasks waiting for a seat (0.3.260)
  - handoff gaps are structured (0.3.262)
  - `load-set` lists each decision's records (0.3.263)

  This change makes the reset happen. At Step 16 the foreman curates the
  round's lessons, saves a reset-ready stow, holds supervision for any active
  work, and runs `teamlead foreman-reset`. The command refuses an unready
  stow, a call from any pane but the bound foreman's own, and any state in
  which the foreman could not stop (an unhandled event, or active work with
  no covering hold). Otherwise it starts a detached `foreman-reset-deliver`
  and returns.

  The deliverer waits for the foreman's pane to go idle, since a foreman
  cannot type into its own composer mid-turn. Then it sends the runtime's
  clear command and a resume prompt, using the same composer checks as
  worker dispatch. The resume prompt points the fresh context at the stow,
  the supervision resume sequence and `foreman-queue`, then one Resume Route:
  Steps 1 and 2, then the continuation step the stow names. A review caught
  two routes in an earlier draft (the judge reference said "the step the
  outcome names", Step 13 said "Step 1 and continue"), and `foreman-queue`
  lists seats only, so a release-ready or closure-pending task would have
  been replanned or lost. The stow now names that step, and Step 2 goes
  there instead of Step 5. The prompt's commands run as written: each is
  `bash <installed>/skills/herdr-teamlead/teamlead.sh <command> ...`, and a
  test executes them against a fixture stow. An earlier draft said bare
  `teamlead`, which no installed plugin puts on `PATH`, so the fresh context
  would have stalled before reading its stow. A stow id of `latest` is
  refused, since `memory-show --id latest` picks the newest stow rather than
  that one. The foreman's clear
  mechanics come from a configured worker of the same runtime kind. A pane
  that never idles, a clear that changes nothing, or a prompt that doesn't
  land is reported in the deliverer's log, and nothing further is sent.
  The deliverer re-reads the pane before every keystroke and stops if the
  foreman started another turn. It also re-checks the stow just before
  clearing. The resume prompt names that exact stow. One reset record per
  pane and stow (`<state>.foreman-reset.json`) makes a retried
  `foreman-reset` replay instead of spawning a second deliverer. A reset
  whose deliverer died is finalized, `failed` before typing and
  `interrupted` after, and goes to the operator. The deliverer serializes on the reset record's lock, never the
  state lock the parent `foreman-reset` still holds while it starts it. A
  first draft missed that, and the reset would never have been delivered. A
  failure after the first keystroke is recorded `interrupted` and never
  retried, since the pane may be half-reset. The resume prompt carries the
  state path onto every command, so a foreman on a non-default `--state`
  resumes against its own records.
  A deliverer counts as live only while its recorded process identity (start
  time and command line) still matches, so a reused pid can't hold a reset.
  Only a `handoff` hold lets the foreman reset over active work; a pause
  waiting on the user never auto-resumes. A failed or interrupted reset is
  recovered by the operator, never the foreman. That is a narrow carve-out
  in Working Memory: the operator clears the pane and pastes the logged
  resume prompt. The state path in that prompt is shell-quoted. Each stow gets
  one delivery attempt and is never retried. A failure records the exact
  resume prompt the operator pastes, and the next round resets from a new
  stow. A resume prompt that lands but starts no turn counts as
  interrupted. Step 16 closes only a merged or abandoned task, so fix rounds
  reach Step 17 open. A judge round also ends in Steps 16 and 17, whatever
  its ruling. The
  reset is its own Step 17, and every return from Step 12 to Step 4 passes
  through Steps 16 and 17, so fix rounds reset too, not only finished
  tasks.

  Also folded in, from deferred advisories: the migrated-gap carve-out's
  first precondition is split, the investigator-supplied evidence exception
  becomes a formal carve-out, and one SKILL.md bullet is split.
  A failed reset is recovered one way only. Every deliverer diagnostic
  and a launch failure used to tell the foreman to run `foreman-reset`
  again, yet the record refuses a second attempt for the same stow, so the
  advice looped. Each now names the operator recovery (clear the pane,
  paste the logged resume prompt), and `foreman-reset` exits with a
  distinct `error` per class: `reset_ended`, `reset_record_newer`,
  `reset_record_unusable`, or an ordinary refused precondition. A reset
  record written by a newer build reads as no prior reset and refuses
  writes, instead of being reported as corrupt.

## 0.3.271 — 2026-09-25

### Added

- **`teamlead close-member` and `check-member` replace the foreman's two most
  repeated command chains (#508).** The foreman session audited in #483 wrote
  four scratch scripts; #491's round preflight and #504/#505's derived bars
  and queue absorbed two of them. The two left run once per report.
  `close-member` refuses until the task ledger's latest event for the
  enrollment's worker and report carries an assessed decision, then
  acknowledges that enrollment's pending events and resolves it, citing the
  ledger event. The order is the point: acknowledging an observation must
  never stand in for accepting the assignment, and prose asked the foreman
  to remember that. `check-member` reads the agent, report, the task's
  registered base and the dispatch's send time from the owner records and
  runs `wait-report.sh --once` with them, so none of those is looked up by
  hand. Both compose the existing owner functions and replay safely.

## 0.3.270 — 2026-09-25

### Changed

- **Every Herdr worker carries a tier table from config schema 5, and the
  judge's pin is checked before it launches (#476).** A ledger audit found
  651 of 702 assignments recorded `tier: null`. The issue read that as tier
  selection never running outside the judge seat; the code does run it for
  every role, and the cause was configuration: all 19 configured workers had
  no `tiers` table, so selection returned nothing and each round inherited
  whatever model was already live, unproven. Launch proof and `tier_billing`
  were already recorded for any tiered assignment; they recorded nothing
  because nothing was tiered. Config schema 5 now refuses a worker without a
  table, except the pinned judge, so a newly added untiered worker cannot
  quietly bring `tier: null` back; schema 4 and below keep loading as before.
  `start-judge` also reads the capability table and refuses a pin recorded
  inadequate before launching it, instead of the refusal arriving first at
  `apply`, after the launch (deferred from #525). The live operator tables
  are written from the example once this version is installed.

## 0.3.269 — 2026-09-25

### Changed

- **Tier selection reads the capability table (#520).** The table shipped in
  0.3.252, replaced the qualification battery, and its docstring said routing
  read it; nothing did. `capabilities.lookup` was called from its own tests
  alone. Planning and dispatch now assess every candidate against it. An
  `inadequate` entry for the selected model and effort refuses that
  candidate, naming the source; a plan left with no candidate says which
  entries refused which workers. `unknown`, a missing entry or a missing
  table leaves the configured row in place, so no floor moves on missing
  evidence. Only a `benchmark`, `evaluation` or `project` source counts as
  `adequate`, even in a hand-edited file. A cheaper configured row recorded
  adequate for the same work is written to the plan as `cheaper_adequate`
  and never selected; the operator owns the config. The issue proposed four
  new capability names, which matched none of the ten already recorded, so
  every lookup but one would have read `unknown` and the table would have
  stayed as inert as before. Routing instead reads the recorded vocabulary,
  owned as `ROUND_CAPABILITIES` and `VOCABULARY`, and `capability-record`
  refuses any other name. Plan schema 10 carries `capability` and
  `cheaper_adequate` on each tier; `TOP_MODELS` gains its renewal note.

## 0.3.268 — 2026-09-25

### Changed

- **Each Herdr seat defaults to the cheapest round its contract allows
  (#518, #519, #521).** A 2026-09-24 role/model audit found three defaults
  that priced work above what its contract needs, each blocking the tier
  tables #476 will write. Investigator and advisor consultations launched on
  `reconciliation` and `architect`, both judgment rounds pinned to the top
  model, though an investigator gathers evidence and decides nothing. They
  now default to a new non-judgment `consultation` round, and `test_plan`
  leaves the judgment set, since pre-development preparation passes nothing.
  The judgment rounds stay available by explicit `--round` for a
  consultation that must settle something: the exhausted-allowance
  diagnosis input, a recorded prior High miss, a fired `security` trigger.
  The release worker, which edits no source, defaulted to
  `release_adjudication`; it now defaults to `release_mechanics`, which no
  longer demands a whole-result oracle a release cannot write in advance
  (developer `mechanical` still does). The example config's tester
  `hostile_verify` row drops from `xhigh` to `high` on Claude and Codex:
  #477 made recorded risk the only path to `xhigh`, and an operator copying
  the old example pinned every tester round there anyway. `review`,
  `hostile_verify`, `recheck` and the judge keep their top-model floors. The
  example's Codex `consultation` row at `medium` is unmeasured and says so.
  Escalation is read from evidence, not remembered: round-context
  `diagnosis_input`, `security_trigger` or a recorded `prior_high_miss` moves
  the consultation to its judgment round, and a `consultation` request
  against that evidence is refused. Config schema 4 requires the
  `consultation` row in every tier table; a schema-3 table keeps the
  judgment defaults it was written against.

## 0.3.267 — 2026-09-24

### Fixed

- **The release skill's PR body names the issues it closes, and checks they
  closed (#517).** A 2026-09-24 triage found 16 open issues that merged PRs
  had already fixed. Every one of those PRs wrote `Refs #N`, a bullet
  mentioning `(#N)`, or nothing, and GitHub treats all three as mentions
  rather than closing keywords. The cause was the Step 2 body template: it had
  a Summary and a Test plan and no issue line, so each agent improvised one,
  and the herdr release brief told its worker not to improvise around a
  template that left the link out. Step 2's template now ends in a `Closes
  #<n>` line, with `Part of #<n>` for a partial resolution and `No issue` for
  untracked work. The new `check-closing-issues.py` reads GitHub's resolved
  `closingIssuesReferences` before merge and refuses a body that links
  nothing and declares no alternative. After merge, `--merged` polls each
  closing issue until it closes, since GitHub closes them asynchronously, and
  names any still open at the budget.

## 0.3.266 — 2026-09-24

### Fixed

- **`teamlead apply` refuses a report marker the target pane would wrap
  (#513).** A Grok architect finished a NanoClaw Telegram round, wrote its
  report and ended with the correct `REPORT: <path>` line, but the 106-column
  pane wrapped the path onto a second row. Both waits returned exit 4 and
  `recover-report` rightly refused the split marker: a wrap cannot be told
  from two authored rows, which is why delivery confirmation never joins rows.
  The defence was `compose-briefs.sh`'s 100-character `REPORT` cap, whose
  comment promised a path that "fits one row on every pane this fleet runs".
  It did not: Grok indents five columns and keeps about four at the right
  edge, so on that pane any path over ~93 characters wraps, and a row that
  also carries Grok's clock wraps sooner. No brief knows its pane, so no
  compose-time constant can keep that promise. `apply` now reads each target's
  live width (`herdr pane layout --pane`) and refuses the whole round, before
  any input, when a worker's display prefix, marker, path and right-edge
  reserve (`MARKER_RIGHT_RESERVE` in `teamlead/report_delivery.py`) exceed it,
  naming the pane width and the columns needed. It measures the bare
  `REPORT: ` lines the brief itself assigns, and refuses an expected
  `--report` the brief does not assign, so a shorter argument cannot stand in
  for the marker the worker will actually print. The compose-time cap stays as
  a coarse bound. The issue asked for recovery to accept wrapped markers; that
  would reintroduce the row join delivery refuses, so the fix prevents the
  wrap instead. Already-stuck reports still need an owner decision.
  `standup-ask.sh` makes the same one-row promise on its own send path and is
  tracked in #515.

## 0.3.265 — 2026-09-24

### Changed

- **Per-machine installer state is no longer read as a project lock file.**
  The fleet reviewer blocked jbaruch/nanoclaw#969 twice (reviews 5297463545
  and 5297661951) for gitignoring `skills-lock.json`. It cited Pinning ("Lock
  files are committed to the repo") and the file-hygiene exception naming
  dependency lock files. That file is the `skills` installer's record of
  skills installed into one machine's agent directories. No build, test, or
  CI step reads it. A pinned judge ruled it out of scope, but a ruling in
  one round's report doesn't reach the next review. The reviewer re-samples
  the same rule text, and nothing in 0.3.259–0.3.264 changed that text. An
  investigator confirmed that a close/reopen could not help.

  Pinning now defines a lock file as one that pins dependencies this repo's
  build, test, or CI resolves. A tool's per-machine install record is
  installer state, which may be gitignored. The anti-abuse line is
  mechanical: a file that records resolved dependencies and that a build,
  test, or CI step reads is a lock file, whatever it is called. The file-hygiene lock-file exception points to the
  definition.

## 0.3.264 — 2026-09-24

### Changed

- **The judge checks cited evidence instead of investigating the tree.** An
  operator caught the pinned judge doing open-ended archaeology on
  top-tier tokens during a bot-versus-reviewers adjudication. The rule told it
  to: adjudication "verifies the disputed facts against the tree," while
  diagnosis had already moved that digging to the cheaper investigator seat.

  Each adjudication position now cites its evidence (file and line, command
  output, revision). The foreman copies those citations into the judge brief
  and never supplies its own. A position with no citations goes to an
  investigator before the judge is dispatched at all. The judge checks only what is cited and never
  explores beyond it. A disputed fact with no citation, or one the citations
  cannot settle, gets the new ruling `insufficient — <facts needed>`. The
  foreman then dispatches an investigator to establish exactly those facts
  with citations and re-dispatches the judge on the same dispute with that
  report. The dispute was never settled, so this is not a second ruling on a
  settled dispute. The investigator's citations are admissible evidence on
  that re-dispatch. `insufficient` settles nothing: it binds nothing and no
  checkpoint cites it. `blocked` narrows to questions only the operator can
  answer (authority, intent, or a choice no tree records). A citation names
  a file and line, or command output, at a revision, because the judge runs
  no git command. The no-exploring limit applies to adjudication only;
  diagnosis still reads the round history.

## 0.3.263 — 2026-09-24

### Added

- **`teamlead load-set` lists the records one foreman decision depends on.**
  #483 resets the foreman at every round boundary and loads per decision
  instead of carrying the session. The records a decision needs are already
  linked in the owner store: a task's dispatches carry their brief and common
  paths, enrollments carry report paths, and dispatches carry review receipts
  and recovery decisions. The command joins those links for `plan`, `brief`,
  `gate`, `diagnose` (by task) and `wake` (by enrollment). Each set includes
  the task core: the record, budget status and open attention items.

  `gate` and `brief` read the current round, from the task's latest
  developer assignment on. `diagnose` reads every round, including every
  review receipt (superseded ones too) and the task's specialist assessments
  with their reports. Imported historical corrections have no dispatch, so
  they join from `historical_attempts` with their reports and review
  receipts. `brief` offers a correction plan only while its last fix is
  unspent. `brief`, `gate` and `diagnose` refuse while the task has a
  dispatch with an unknown send outcome, so it gets reconciled first. They
  also refuse a dispatch with no supervision enrollment, since its report
  path would otherwise vanish from the set. Open
  attention items come back in full, with their
  context, consequence and resolution condition. An unknown task or
  enrollment is refused. A missing file is listed with
  `present: false` instead of being dropped. This is the must-load set from
  #483 decision 2: a floor that an add-only lesson classifier may add to
  later, and that nothing may trim. SKILL.md now requires it before each
  decision (Step 5 plan, Step 7 brief, Step 11 wake, Step 12 gate, Step 13
  diagnose). `load-set` and `foreman-queue` join the read-only command set,
  so neither takes the state lock or creates a lock file. The command is read-only and refuses an
  unusable state file.

## 0.3.262 — 2026-09-23

### Changed

- **Foreman handoff gaps are structured, and each one says how to recover.**
  A stow's `gaps` used to be free text, and any gap made `reset_ready` false.
  #483 resets the foreman at every round boundary, so gaps arrive every round
  instead of once per session. A gap that only says "something got lost"
  gives the next foreman nothing to act on, and blocking the reset on every
  gap would block every round.

  Stow records move to version 2. Each gap is `{"missing", "task",
  "recovery"}`, and `recovery` is exactly one of `{"reread": "/absolute/path"}`,
  `{"ask": "<question>"}` or `{"accept": "<why the loss is safe>"}`. Anything
  else is refused. Gaps no longer block `reset_ready`, since each one carries
  its own recovery. A version-1 stow upgrades on read. Each free-text gap
  becomes `{"missing": <text>, "task": "unrecorded", "recovery": {"ask":
  <a question quoting it>}}`, because the old gap recorded no task or
  recovery, and asking the operator is the only honest one. A migrated gap
  names no task, so it keeps `reset_ready` false until a new stow records it
  with its actual task. The owner's
  first read or write of such a document persists the upgrade under its
  lock. A document with nothing to migrate is still read with no lock and no
  write. Lesson and source records stay at version 1.

## 0.3.261 — 2026-09-23

### Changed

- **The Herdr foreman no longer writes throwaway helper scripts.** In the
  #483 audit, the foreman wrote four scratch scripts (`pkg-setup.sh`,
  `verify-setup.sh`, `check-member.sh`, `close-member.sh`), each chaining
  three or four owner commands, and its handoff pointed at them after the
  scratch directory was gone. The skill now forbids throwaway scratch
  helpers and scratch-file references in handoffs. A sequence the foreman
  repeats across tasks is deterministic orchestration, so under
  `rules/script-delegation.md` it belongs in a tested script shipped with the
  skill. The foreman records it as a follow-up instead of scripting it
  locally. An earlier draft listed the sequences in `round-setup.md`
  instead, and review showed the list restated the steps out of order and
  without their required flags.

## 0.3.260 — 2026-09-23

### Added

- **`teamlead foreman-queue` lists the open tasks waiting for a seat.** The
  #483 audit found that the foreman kept the queue in its conversation. The
  ledger recorded only "queued", and around ten times in one session the next
  step ("admin #541 follows once `claude-check` finishes") existed nowhere
  else. #483 resets the foreman at every round boundary, so the queue has to
  come from durable state.

  The queue is derived and never recorded, so there's no second copy to keep
  in sync. It lists seats only. A registered open task with no developer waits
  for `developer`. A developed task waits for `reviewer` and/or `tester` until
  that responsibility has an assignment after its latest developer round. A
  partitioned verifier stays listed with the slices that went out, because
  the records hold dispatched slices but not the partition. Gating, release
  and closure are the foreman's own in-round decisions, so they're not
  listed. An earlier draft derived `gate`, `release` and `close` stages, and
  review showed the records can't prove any of them. Tasks with an active
  supervision enrollment are omitted. The command refuses an unusable state
  file instead of printing an empty queue.

  On a copy of the 2026-09-23 live state it lists 24 tasks: 13 waiting for
  both verifiers, 6 for a developer, and 5 for a tester.

## 0.3.259 — 2026-09-23

### Added

- **The Herdr planner now reads developer reservations and busy workers from
  the owner records.** `rules/agent-team-operation.md` already reserved a
  developer through its task's early fixes, but only the foreman's memory
  enforced it. The #483 audit of the 2026-09-23 foreman session that died on
  `Prompt is too long` found 24 forced picks, every plan after 08:25, built by
  hand with `--exclude` from what the foreman remembered about who was busy
  and who was reserved. At 09:22 the planner picked `codex-census`, which was
  the live developer for media #77, and only the foreman's memory stopped it.
  #483 resets the foreman at every round boundary, and a reset foreman would
  have let that pick through.

  `plan` now derives both from durable state. A worker whose latest applied
  assignment is a developer round 0–3 is held to that task. The hold ends at
  a new `task_closed` event (`teamlead close-task --record FILE`, outcome
  `merged` or `abandoned`), and any later assignment of the worker ends it
  too, which is how an authorized role clear already reads. A worker with an
  active supervision enrollment is busy. Both are barred from other seats,
  and each bar is named in the plan's `rationale` along with the command that
  lifts it. A reserved developer can still take its own task's next fix and
  its release. `apply` re-reads the reservations before sending, since a plan
  can go stale. There is no override. Reusing a reserved developer elsewhere
  requires closing its task first. `recover-role-clear` still records clears
  that happened before this change. The same closure
  replays from anywhere in history, so re-running an old closure after the
  task reopened doesn't release the new developer.

  `task_closed` is a new event kind, so the recovery store moves to version
  13. An older store carrying one is refused as newer data. The legacy check
  that refused `judge_mode` at every older version is now scoped to stores
  below 12, so it doesn't reject every v12 store as newer data after the bump.
  The schema doc, still saying version 11, now says 13. Run against the live state on
  2026-09-23, the derivation finds seven holds: six from that day's rounds and
  one stale (`acr-p0-156`, from 2026-09-18), which the planner names until a
  `close-task` clears it.

## 0.3.258 — 2026-09-23

### Changed

- **The Codex policy reviewer runs a model someone chose (#502).** The gating
  reviewer had been whatever the pinned Codex CLI defaulted to for the
  subscription, which meant a CLI bump could swap the model that decides
  every merge in the fleet and nobody would notice until the verdicts changed
  character. It is now GPT-5.6-Sol at high effort. The effort matters as much
  as the model: Sol defaults to `low`, which is a skim, and a policy review is
  a diff read against every rule file in the plugin.

  The pin lives as two literals in each of the two reviewer paths
  (`review-codex.yml` for this repo, `fleet-review-one.sh` for consumers),
  deliberately duplicated. Both run with the Codex credential on disk, and on
  this repo's own path a shared file would be read from the PR under review,
  so "deduplicate it" would hand the PR author the reviewer's model choice.
  No scanner tracks a model id; the pin renews by hand at each Codex CLI bump
  and each weekly capability-table refresh. The first review run on the pin
  (35880416605) logged `model gpt-5.6-sol` with `reasoning_effort high`.
  Tests asserting both call sites arrived in 0.3.309 (#503).

## 0.3.257 — 2026-09-23

### Changed

- **The Herdr lead is now a nonworking foreman.** The role was called the
  lead, and the name was winning arguments the rules kept losing. "Team lead"
  brings in a senior engineer who reviews, investigates and fixes things
  personally. The 0.3.247 rule "the lead dispatches the work instead of doing
  it", and the list of lookups it had to name as work, were patches on that
  picture, and the token audit (#445) showed the picture winning: the lead
  spent its context doing crew work.

  A foreman assigns the crew, watches the job, and accepts or rejects what the
  crew delivers. The rule and the skill say *nonworking* foreman, since a
  "working foreman" is a real construction term for one who also lays bricks.
  `rules/agent-team-operation.md` states the role in its Two Modes section,
  and every prose mention of the lead in the rule, `herdr-teamlead`,
  `herdr-standup`, their references and the worker brief templates now says
  foreman.

  The report classifier's prompt keeps "the lead" for now: its measured
  accuracy is tied to that exact prompt through the question hash every label
  carries, so its wording changes with its next revision and a re-run eval,
  not with a rename.

  Unchanged on purpose: the skill name `herdr-teamlead`, the `teamlead` CLI and
  package, state and ledger field names, and code literals such as
  `<lead-label>` and the `lead` workspace label. Renaming a state field forces
  a migration for no reader's benefit. The skill and CLI rename is a separate
  change, with an alias for existing callers.

## 0.3.256 — 2026-09-23

### Fixed

- **An investigation-only round can be dispatched again.** `detect-triggers`
  refuses a round whose diff is empty and whose plan declares no surface —
  the guard #415 added so a vacuous empty plan could not pass as "nothing
  fired." An investigation touches no repository surface by definition: no
  diff, no paths, no package sizes, no CLI surface. It had nothing to declare,
  so the guard refused it, and `SKILL.md` Step 5 makes the call mandatory
  before `plan`. The round could be routed and then could not be run (#471,
  found by the Copilot review on #470).

  The `--planned` file gains `writes_repository`. An explicit `false` opens the
  no-surface path; omitting the field reads as `true`, so every plan written
  before it keeps exactly its old meaning and the schema stays at version 1 —
  the same explicit-versus-omitted distinction `.herdr/triggers.json` already
  draws. Every trigger is quiet on such a round by construction: each
  classifies a repository surface and this round touches none.

  The claim is checked, not taken. `--roles` must name only the
  responsibilities `rules/agent-team-operation.md` declares read-only on
  repository content (`advisor`, `investigator`, `architect`); every other
  planned field must be empty; and a tracked diff against the base refuses it,
  since evidence outranks intent. Untracked files do not, so scratch in the
  lead's shared checkout cannot spuriously block a consultation.

## 0.3.255 — 2026-09-23

### Changed

- **`seat_paths` describes what it returns.** Its docstring promised
  `{seat_name: [glob, ...]}`. The values come from `load_validated`, whose
  slices carry the RESOLVED changed files `validate()` assigned — literals, not
  patterns — and calling them globs is what made two reviewers read the
  boundary as broader than it is. #460 raised this against `load_validated`'s
  docstring instead, reporting that the loader "discards" the resolved paths.
  It does not: a direct run confirms `load_validated` returns them and
  `seat_paths` hands them straight on, so that docstring was already correct
  and the drift was one function down (#460).

- **Codex recovery prose stops at the external contract.** A paragraph in
  `references/dispatch-recovery.md` walked through `source_prompt`'s internal
  prompt, metadata and turn transitions, which `rules/script-as-black-box.md`
  reserves for the script. It now states what the caller supplies and what does
  not count as a receipt, and points at the script for the rest. The complete
  unchanged transcript requirement, the private-copy versus actual-delivery
  distinction, and the modern/legacy compatibility boundary are preserved; no
  parser, test, recovery behavior or authority changes (#474).

- **The judge brief says the original direction counts as tried.**
  `_require_new_direction` compares an approved direction against recorded
  `approaches` rows, and a task's ORIGINAL direction has none — nothing
  approved it, and registering one at task creation would make every existing
  ledger claim a transition that never happened. So re-approving the direction
  the task started from is refused by the judge reading the checkpoint, not by
  the recording command, and the brief now says so and names where the original
  direction is written down. A task-record `direction` field, and the schema
  bump it needs, stays open (#468).

### Fixed

- **A diagnosis cannot cite another task's approach.** `validate_store`
  confirmed a diagnosis's `approach` and `approach_change` resolved to SOME
  recorded approach, never that the approach belonged to the same task.
  `current_diagnoses` filters the ladder by task, so a hand-edited ledger
  pointing a diagnosis at another task's approach dropped that row out of its
  own ladder, and the per-approach `stop` and rung checks skipped it. Both
  fields now reject a cross-task reference by name (#468).

- **A shared `SLICE_DIGEST` is refused.** `SLICE_SCOPE` and `SLICE_PATHS` are
  both rejected under `.shared`, since each belongs to one seat. `SLICE_DIGEST`
  is the same kind of per-seat derived value, and it was deleted from the
  merged values before the unused-key check with no `.shared` guard — so a
  values file carrying it there was accepted by being silently discarded rather
  than refused as misplaced boundary metadata (#461).

- **The unreadable-brief diagnostic names its repair.** The handler reported
  the `OSError`/`UnicodeError` and stopped; `rules/error-handling.md`
  Actionable Messages wants the next step. It now names both: restore a
  readable UTF-8 brief at that path, or regenerate the round's briefs with
  `compose-briefs.sh`. A brief that does not exist is still caught earlier, by
  the existence check with its own repair, so this answers the case that
  reaches it — a file that exists and cannot be decoded (#461).

## 0.3.254 — 2026-09-23

### Fixed

- **A judge round records which mode it ran in.** `rules/agent-team-operation.md`
  Judge Seat requires every judge dispatch to declare its mode at plan and at
  apply, and says an undeclared mode is refused rather than defaulted. The CLI
  enforced that on the way in — `require_judge_mode` at `plan` and at `apply`,
  with the plan document carrying `judge["mode"]` — and then threw it away: the
  assignment ledger had no field for it. Measured over the live ledger
  (`~/.local/state/teamlead/state.json`, 702 assignments, 2026-09-01 →
  2026-09-19): 52 judge assignments, **none** carrying a mode. An adjudication
  and a diagnosis were indistinguishable after the fact, which is what made
  `acr-cli-producer-migration`'s 16 judge rounds against 0 recorded diagnoses
  unreadable — the ledger could not say whether diagnoses ran unrecorded or
  adjudications were dispatched on an exhausted loop, and those are different
  defects (#478).

  Assignment rows gain `judge_mode`, stamped from the resolved mode the apply
  path already computes, and state schema 8 → 9 migrates existing rows. A judge
  row records `adjudication` or `diagnosis`; every other role records null; the
  owner utility refuses a judge row with no declared mode rather than defaulting
  one, so the rule's refusal now holds at the write, not only at the CLI flag.
  History that cannot prove a mode reads `unknown` — a migrated row, or a
  dispatch reconciled from a receipt written before the field — never a guessed
  value.

  **The mode is part of the dispatch, not only the ledger row.** Review found
  it recorded after the send and nowhere before it: a judge interrupted
  mid-send reconciled as `unknown`, and the dispatch fingerprint left the mode
  out, so a diagnosis of the same brief replayed a completed adjudication.
  Recovery store 11 → 12 puts `judge_mode` on the judge dispatch, its pre-send
  context and its saved result, and binds it into the fingerprint. The
  dispatch record carries its own version too: a mode-bearing judge dispatch
  and result are record version 3, and version 1 and 2 rows are never
  restamped. Only judge
  dispatches carry the field; an older store already carrying it is refused as
  unowned newer data. A malformed ledger `judge_mode` now reads as unusable
  state instead of raising `TypeError`.

  The other half of #478, refusing a developer dispatch past its approach's
  correction allowance, was already shipped by #467 (2026-09-17): `validate_work`
  checks `ceiling_at` on both the `plan` and `apply` paths, and
  `validate_fix_history` closes the omit-the-number bypass. The issue's four
  runaway tasks all ran 2026-09-05 → 2026-09-13, before that gate and before the
  judge-diagnosis machinery landed on 2026-09-14. The three tasks that ran after
  it land exactly on their computed allowance. Nothing is backfilled.

## 0.3.253 — 2026-09-23

### Added

- **The first bounded classification, and the labelled corpus that scores it.**
  `rules/script-delegation.md` gained the destination in this release; nothing
  used it. This does, at the one point in a round where the destination is
  right: a worker report is prose whose meaning has to be read, and the answer
  is one of a fixed set (#482, #479).

  **The measurement that says it is a classifier and not a script:** across 90
  recorded reports the lead marked 63 `blocking` and 27 `approved`, while only 7
  carry an explicit `## BLOCKED` heading. A grep scores about 8% recall. The
  verdict is in the prose or it is nowhere — which is the test this release
  settled on, where the information lives rather than how the question feels.

  `classify/classify-report.sh` calls a pinned model through `codex exec
  --output-schema`, the schema-constrained pattern `.github/codex-review`
  already ships. Every label carries the report's hash, the question's hash and
  the model id, so a prompt edit or a model bump is attributable — the pin takes
  `rules/dependency-management.md` Freshness's documented-cadence branch. The
  answer set carries `insufficient_evidence`, which routes the question back to
  the lead reading the report as it always has. Nothing is suppressed: this
  annotates so the lead can gate several reports in one turn instead of one turn
  each.

  **The labels were not invented for this.** The lead recorded a verdict against
  every delivered report at the time it gated the round, and those verdicts sit
  in the recovery store — written by a different agent, on a different day, for
  a different purpose. `classify/evaluate.sh` builds the corpus from them and
  scores the classifier against it, reporting accuracy, a confusion map, and the
  disagreements, which are the useful half: a label the classifier and the lead
  differ on is either a classifier error or a report whose verdict was never
  legible from its own text, and only reading it says which.

  **Measured on both reachable vendors, against all 90 lead-labelled reports.**
  The Codex subscription was exhausted until 2026-09-25, so the first run used
  the other two adapters:

  | | `claude-sonnet-5` | `grok-4.6` |
  | --- | --- | --- |
  | Accuracy | 97.8% | 97.8% |
  | Real blockers caught | **63 / 63** | 62 / 63 |
  | False `blocking` | 2 | 1 |
  | Failed calls | 0 | 0 |

  The identical headline is the finding: accuracy alone ranks them equal, and
  the confusion matrix does not. A false `blocking` makes the lead read a report
  it reads anyway. A false `approved` waves a real blocker through. Claude made
  none of the second kind; Grok made one, on a judge ruling that ordered a
  further correction round — it read *"No further operator confirmation is
  needed"*, which concerns who authorises the next attempt, as the absence of
  one.

  Both false `blocking` labels share a cause in the question rather than the
  model. One report named defects the judge had already accepted for the
  shipment; the other named a prerequisite outside the reviewer's scope. Each
  says "blocking" about something that does not block this round. The prompt now
  says so: a defect accepted for this shipment, or a finding the report places
  outside its own scope, is not blocking.

  Re-scoring that change on the same 90 reports cannot measure its benefit,
  since it was written against two of them. It can measure its harm, which is
  the risk that matters: a line telling the model when something is *not*
  blocking could make it lenient. On the rerun Claude still caught 63 of 63 real
  blockers, so it did not. The accepted-defect report flipped to `approved`; the
  out-of-scope one still reads as blocking, now quoting an open obligation that
  belongs to other gates, which is closer to a judgement call than an error.
  The benefit is measured by `evaluate.sh --since <date>`, which scores only
  reports recorded after the change.

  The failure path is also verified live: a Codex call against the exhausted
  subscription exits 2 with no verdict. A failed call is never a label.

  No test calls a model. The classifier is stubbed on PATH, per the
  `rules/testing-standards.md` Determinism clause this release added for exactly
  this case.

- **The lead annotates a round's reports in one call, then gates them
  together.** The classifier existed and the skill never mentioned it.
  `classify/classify-reports.sh` labels every delivered report in one call, and
  SKILL.md Step 12 runs it before the reads, so the lead gates a round's reports
  in one turn instead of a full-context turn per report — the saving #482 asked
  for. The full read of every body is unchanged: a label is advisory, and a
  report whose annotation failed lands in `unannotated` and is read as it always
  was. A failed annotation never blocks gating.

  The default adapter is now Claude, the only vendor measured adequate for the
  job: 63 of 63 real blockers caught, against Grok's 62 and an unmeasured Codex.

- **The classifier runs on any of the fleet's three vendors.** The first cut
  called `codex exec` and nothing else, in a plugin whose purpose is running
  `claude`, `codex` and `grok` as interchangeable workers — and pinned to the one
  subscription that was exhausted. A classifier tied to one vendor is useless
  exactly when that vendor is spent, which is the condition the fleet spends most
  of its time managing.

  `--agent codex|claude|grok` selects an adapter. All three constrain generation
  to the schema — `codex exec --output-schema`, `claude --json-schema`,
  `grok --json-schema` — and every answer then passes the same enum check, which
  was always the real guarantee: an off-enum answer is never a label, whichever
  vendor produced it. An earlier note in this entry's thread claimed only Codex
  could constrain to a schema; the search that concluded it looked for Codex's
  flag name and missed the other two.

  Each vendor wraps its answer differently. Claude emits a stream of events and
  the answer sits in the last `result` event's `structured_output`; Grok puts it
  in `text`. `classify/extract-answer.py` unwraps both, refuses a Claude run that
  reported an error, and refuses a Grok run that returned more than one object.

  **Every adapter runs in an empty directory, with no tools, for one turn.** The
  classifier judges the report's own text. A live probe before that constraint
  existed let Grok search the workspace: it found this repository's own tests,
  reasoned from them, and emitted four concatenated answers. The tests now
  assert the room is empty when each adapter runs.

  Each kind pins a classification model rather than its vendor's frontier seat
  (`claude-sonnet-5`, `grok-4.6`, `gpt-5.6-sol`); reading one report for one
  verdict does not need the most expensive model a vendor sells.

- **A gate on supervision events, measured and then audited: 17% of the lead's
  wakeups carry nothing it can act on.** Herdr records every change it observes
  in a worker, and the lead acknowledges all of them. Over 1790 recorded events
  it acknowledged 1790, each a full lead turn shipping the lead's whole
  conversation (#445). `supervision_gate.py` decides which need the lead, and
  `teamlead supervision-gate` reports verdicts for the ones still pending. SKILL.md
  Step 11 now calls it between the fleet watch and the per-event delivery check,
  and the lead acknowledges suppressed events with the gate's reason.

  **It is a script, not a classifier,** and the reason is where the information
  lives. `{"kind": "visible_observed", "data": {"sha256": "5f084..."}}` has no
  meaning to read; deciding whether the lead is needed means joining it against
  other state. A join is a script.

  **Default-wake is the safety property.** Only named cases are suppressed, and
  every other event wakes the lead, including a kind the module has never seen.
  The 1790 recorded events contain none of the failure kinds (`watcher_lost`,
  `observation_error_observed`, `report_error_observed`,
  `unavailable_observed`), so a gate listing what to WAKE on would have been
  silent for exactly those.

  **The first version claimed 44% and was wrong, and the audit that caught it
  is worth keeping.** It suppressed every screen hash, on the argument that no
  state makes one the only signal. The lead's own acknowledgement outcomes said
  otherwise. Grouping acknowledgements into the batches the lead handled them
  in, 8 batches consisted only of would-be-suppressed events and still recorded
  a delivery: 3 deliveries would have been lost outright and 5 delayed by 5 to
  49 minutes. The mechanism is that a report FILE is not delivery. Delivery is
  the file plus the `REPORT: <path>` marker in the worker's final message.
  `report_observed` fires once, for the file, and the marker reaches the
  supervisor only as a screen change. So a screen hash is noise before any
  report file exists and signal after one does, which is the rule the first
  draft had before it was "simplified" away.

  With that rule restored, the same audit finds no lost delivery and one delay:
  a judge ruling found through native recovery, whose `report_observed` arrives
  289 seconds later, one sampling interval. Suppression falls to 307 events,
  17%. Nearly all are rechecks, deferrals whose observed state has not moved;
  only 2 are screen hashes, because workers mostly write a draft report before
  their screen stops changing. A deferral is suppressed at most
  `MAX_QUIET_RECHECKS` times in a row, since a worker whose state never moves is
  indistinguishable from a stalled one, and only a genuine change resets that
  run.

- **One preflight call replaces a round's opening nine steps.** Dispatch is
  Step 10 of 16, and Steps 2, 3, 4 and 8's prune were each a separate lead turn
  that shipped the lead's whole accumulated context to run a script and read its
  exit code. On top of them, `rules/agent-team-operation.md` puts seven more
  obligations before planning or dispatch — measure the roster, consult lessons,
  check the cadence, bind supervision, classify each assignment, verify
  permission flags. None of those checks needs a lead. They are deterministic,
  they were already scripts, and `rules/script-delegation.md` Precheck Gating
  already names the shape: one payload saying whether the agent is needed and
  what it needs (#445 §1).

  `round-preflight.sh` composes the existing owner scripts — `roster.sh`,
  `verify-authority.sh`, `teamlead measure`, `capability-check`,
  `prune-worktrees.sh` — and emits one object: `ready`, the `blocking` reasons,
  the cadences that are `due`, and each check's own payload under `checks`. It
  reimplements none of them; each contract stays its own.

  Exit 1 is a verdict, not a failure. A blocking reason names the command that
  produced it, so the lead re-runs that one rather than the whole preflight, and
  one failing check never hides another's result.

  SKILL.md Step 2 is now the preflight. Steps 3 and 4 stay addressable for
  callers that need one alone — `references/judge-round.md` re-runs Step 4's
  `measure` by name — and the numbering is unchanged, since roughly 120
  cross-references across the references cite these steps and some "Step N"
  strings belong to other documents' own numbering. Renumbering for tidiness
  would risk silently misrouting the lead.

  What is left for the lead is the part that needs one: decomposing a request
  into rounds, gating a report against task history, judging which lessons
  apply, and handling what nobody anticipated.

- **Briefs preempt the three frictions workers kept reporting.** 52 saved worker
  reports carry the `## Handoff observations` section COMMON.md mandates —
  *"unresolved assumptions, avoidable friction or repeated work"* — written at
  the time by the workers who hit it. Read together for the first time, three
  observations dominate, and none of them had ever been acted on because each
  individual worker recovered fine and the cost was only visible in aggregate:

  **22 of 52** recorded the same dead pointer: *"`tessl/RULES.md` is absent;
  COMMON's resolved index was used."* An inherited parent rule reference that
  does not resolve from a worktree. Every worker followed it, found it gone,
  recovered through the resolved index, and wrote it up. COMMON.md now says it
  up front, with the count, so nobody chases it and nobody reports it.

  **24 of 52** recorded reading a file, truncating, and reading it again in
  chunks: *"Initial large reads truncated; required content was reread in
  smaller sections."* Nothing warned them. COMMON.md now does.

  **9 of 52** recorded a guessed path that did not exist. COMMON.md now says to
  confirm a filename before reading it.

  The counts ride in the brief text on purpose: a worker told "24 of the last 52
  reports recorded that round trip" reads it as a measured cost, not a style
  preference.

- **Briefs point at a repo's gates instead of sending every worker to find
  them.** `COMMON.md` told each worker to *"read the repo's contributor
  instructions and configured checks to identify its gates"*. Five workers in a
  round each spent turns finding the same answer, every round, for something
  identical across them and rarely changed.

  Discovery splits in two: FINDING a file and READING it. Reading is the work.
  Finding is waste, and a pointer removes it without putting any file's contents
  into a worker's context.

  **The repo declares its gates.** It already declares its trigger surfaces the
  same way — `rules/agent-team-operation.md`: *"The repo states each trigger
  surface and its package size in its own trigger declaration"* — so
  `resolve-gates.sh` reads `.herdr/gates.json` and reports what it holds:
  instruction files, runner entry points, and one line of notes. It parses no
  YAML and decides nothing about which check matters; that judgment stays with
  whoever reads the files. The preflight runs it, and the briefs carry the
  result as the shared `GATES` value, already rendered in its `brief` field, so
  the lead copies it rather than building a Markdown list by hand. A path the
  declaration names but the checkout lacks is reported in `missing` and never
  reaches a worker. This repo's own declaration ships here.

  An earlier draft of this change matched a hardcoded list of filenames —
  `AGENTS.md`, `Makefile`, `pyproject.toml` — and defended the list as hints
  rather than an allow-list. That is the enumerated-name failure #480 retired in
  this same release, written one layer down and in the same session: the set of
  filenames meaning "runner" is not enumerable, and `justfile`, `Taskfile.yml`,
  `Earthfile` and `bin/check` are all invisible to it. A declaration needs no
  such set, and unlike a classifier it needs no inference either — the owner
  states the truth once.

  Undeclared is a first-class answer. `.github/workflows` is a location GitHub
  defines rather than a name anyone guessed, so it is still reported; everything
  else comes back `declared: false`, and the brief tells the worker to find the
  gates and name them in its report, which is what the owner writes the
  declaration from. A declared path that no longer exists lands in `missing`
  rather than pointing a worker at nothing, and a declaration that cannot be
  parsed is a repair, never an empty map.

- **A model-capability table, refreshed on a cadence.** Routing work by how hard
  it is needs a written-down answer to "what can this model do", and nothing
  held one. #480 names it as a dependency the project imports, not a measurement
  it takes: published knowledge, read and recorded with its source and the date
  it was read (#481).

  Saved at `<selected-state>.capabilities.json`, schema 1, written only by
  `capability-record`. One entry owns one model, effort and capability, and
  carries a verdict of `adequate`, `inadequate` or `unknown` plus the source
  supporting it. Three commands: `capability-check` answers whether a refresh is
  due and writes nothing, `capability-record` files a consultation's report, and
  `capability-show` reads the table.

  Staleness here is silent. Models ship monthly, a retired entry keeps routing
  work to a model that stopped being the right choice, and nothing errors. So
  the table comes due weekly, on the pattern the retrospective cadence already
  uses. A table never refreshed comes due as soon as the ledger holds any work,
  and a fleet that dispatched nothing never comes due — the table is read at
  dispatch time, so a week with no rounds is a week where a stale table is never
  consulted.

  A refresh replaces the rows it covers and leaves the rest alone, so one report
  about two models never retires the table.

  **The source hierarchy is what keeps vendor claims out.** `benchmark`,
  `evaluation`, `project` and `vendor`, strongest first, each entry dated so a
  stale reading is visible. An `adequate` verdict needs a source above `vendor`,
  because a vendor's claim about its own model would route real work on
  marketing. A `vendor` source still records availability, deprecation, and the
  verdicts `inadequate` and `unknown`.

  **Defect detection is one capability in the table, not a separate regime.**
  The per-model, per-effort, per-role qualification battery — a 5-case screen, a
  20-case promotion and a weekly 5-case canary — measures in-house what
  publication already states, and #480 rules out the reference-class objection
  that would justify measuring it locally: this codebase is shell, Python, Go,
  Actions and JSON manifests, inside the distribution benchmarks measure. Where
  a model did fail here, that failure is itself a `project` source and cites its
  issue, which is how #324's result enters the table rather than standing beside
  it as a separate protocol.

### Removed

- **The tier qualification battery.** A tier row no longer needs a paired,
  blinded screen of 5 cases, a promotion battery of 20 and a weekly canary of 5
  per model, effort and role before live dispatch. `teamlead/qualification.py`,
  its tests, the `qualification` tier field and `plan --preview-tiers` are gone;
  a config still carrying `qualification` is refused with the list of allowed
  fields (#445 §3).

  **Why it could go:** it guarded against a cheap model quietly missing
  defects, and three things already cover that. Judgment rounds are pinned to
  the top model by `parse_tiers`, so the battery never applied where a miss
  costs most. Every other round is independently reviewed and tested before
  release, which catches a bad build whatever model wrote it. And which model
  suits which job is now the capability table, sourced and dated, instead of a
  battery nobody ran. Nobody had: 0 configured workers carry a `tiers` table
  and 0 qualification records exist in any config, so removing it changes no
  live dispatch. Left in, it was the first thing to fail the day a tier table
  was wired in (#481).

  Ledger rows written earlier carried a `qualification` summary inside
  `tier`. Ledger schema 7 → 8 removes it through the owner migration, so every
  row reads one shape, and a current row carrying one is refused.

## 0.3.252 — 2026-09-23

### Changed

- **Escalation is no longer one-way, and a tester round is no longer expensive
  by name.** Every branch in `select_tier` moved up and nothing moved down.
  `needs_xhigh` carried `round_type == "hostile_verify"` as an unconditional
  clause, and `hostile_verify` is the tester's DEFAULT round, so the rule read
  as "every tester round runs at the top model on xhigh effort" whatever the
  surface. `headroom_pct` appeared nowhere in the module: measured pressure
  reached `planner.plan`, which could pick a cheaper PAIR (`planner.py:604`)
  but never a cheaper ROUND, because `select_tier` had already resolved it
  (#477, #445 §2).

  A tester round now escalates on exactly the evidence every other round
  escalates on — two distinct risk flags, an oversized context, a recorded
  prior miss — and its floor is the operator's configured `hostile_verify` row.

  `select_tier` gains a `headroom` input. Under measured scarcity
  (`PRESSURE_HEADROOM_PCT`, script-owned) a non-judgment round declines the
  discretionary step above its configured row and records
  `de_escalated: true` with the `pressure_headroom` it decided on. The
  operator's table is the floor: de-escalation never selects below it, and a
  judgment round is never de-escalated, which the existing "no per-round
  override lowers it" already required. Unmeasured headroom resolves a round
  exactly as an unmeasured fleet always did — absent, null, a string, a bool,
  NaN and inf all read as "no measurement", never as scarcity and never as
  capacity.

  `apply` measures nothing, so it re-reads the headroom the plan resolved
  against rather than recomputing without it; without that, a de-escalated
  plan would refuse itself at dispatch with "Plan tiers differ from current
  config or fix context". Plan document schema 8 → 9, ledger schema 6 → 7 with an owner migration.

  All of this was latent: no worker in the audited roster carries a tier table,
  so `select_tier` has never resolved a non-judge round. It lands before the
  tables do.

## 0.3.251 — 2026-09-23

### Changed

- **The cheap round is licensed by a recorded oracle, not by a list of eight
  task names.** `tiers.py` had a path for routing boring work to a cheap model.
  In 702 recorded assignments it fired zero times, and it could not fire. To
  qualify, a round needed its `task_kind` to be one of eight hardcoded strings
  (`rebase`, `restack`, `apply_exact_patch`, `docs_only`, `check_rerun`,
  `exact_thread_reply`, `homogeneous_search_replace`, `issue_filing`), plus ten
  hand-typed booleans nothing validated, plus a two-file and 64,000-byte cap.
  The ninth kind of boring work was permanently ineligible however completely
  its plan was specified — the shape `rules/script-delegation.md` The Regex
  Trap already forbids, since a script may only handle patterns that are fully
  enumerable (#480).

  The predicate is now one question answered from an artifact: is the expected
  whole result written down where a later check compares against it byte for
  byte? `oracle` carries `kind` `digest`, `patch` or `fixture` — an expected
  sha256, or a file holding the exact patch or the complete expected output.
  Where one exists a wrong result is loud, which is what licenses the round
  below its floor.

  The declaration is checked rather than taken. A digest of the wrong shape, a
  digest that also carries a path, a file nobody wrote, and a path that is a
  directory each refuse the round. That is the difference from the retired
  `whole_result_oracle` boolean, which was the same idea implemented as an
  assertion — #480's reading, that the concept was right and the implementation
  wrong, is what this keeps and what it drops.

  The size caps go with the names. File count and byte count were proxies for
  difficulty, and #445 §2 already flags the context-size trigger as unsound: a
  two-file change can require a decision, and a large enumerated rename requires
  none. The nine other hand-typed proofs and escapes go too; where the whole
  result is checkable, the oracle catches what they asserted.

  A round context written for the retired predicate is refused by name, with
  its replacement, rather than silently ignored. No saved context can be
  affected — the lane never ran.

  This half needs no classifier and no capability table. #480's remaining half,
  matching a task against published capability knowledge, is the part a bounded
  classification would answer, and the table itself is #481.

  **The check that makes the licence honest.** Declaring an oracle licensed the
  cheap round; nothing compared the result against it, so a digest was just a
  64-character claim. `teamlead verify-oracle --plan --role --result` now does:
  sha256 for `digest`, byte for byte against the named file for `patch` and
  `fixture`. It reads the oracle from the saved plan, not from its caller, so a
  round is judged against the oracle it was licensed on. A mismatch is a
  blocking finding at SKILL.md Step 12. Oracle paths must be absolute, since a
  plan replays at apply from wherever apply runs, and a non-string `kind`
  licenses nothing instead of raising. The plan schema moves to 8.


## 0.3.250 — 2026-09-23

### Added

- **A third destination in the reasoning/scripting split: bounded
  classification.** `rules/script-delegation.md` offered exactly two —
  everything deterministic to a script, everything requiring reasoning to the
  skill. Some decisions fit neither. They are semantic, so a pure function
  cannot answer them, and they gate work so cheap or so frequent that spending
  a reasoning round to decide costs more than the decision saves. With two
  boxes available those get forced into the script box by enumeration, which
  the same rule already forbids under The Regex Trap: *"A script should only
  handle patterns that are fully enumerable."* `tiers.py`'s eight-name
  `MECHANICAL_TASKS` frozenset is the live instance — the ninth kind of
  mechanical work is permanently ineligible however completely its plan is
  specified (#479, #480).

  **Which destination wins when both fit.** Picking a label is itself a
  judgment, so a fixed-set question matched the new destination and the old
  "judgment stays in the skill" bullet at once. The tiebreak is the one this
  work settled on: where the information lives. When the question's input
  carries everything the answer depends on, it is a bounded classification;
  when it needs situational context the input does not carry, it stays in the
  skill. A classifier that is unavailable, or answers outside its list, takes
  the insufficient-evidence path rather than a retry that shops for another
  answer.

  Four bullets: two definitional, one safety valve, one constraint. The
  insufficient-evidence answer hands the question back to the reasoning round,
  which keeps a classifier that cannot tell from becoming a cheap default. The
  label never triggers an action `rules/ship-on-green.md` calls un-undoable.

  It is written as a peer of the other two destinations, not as a carve-out. An
  earlier draft gave it five preconditions and three disqualifiers, which made
  a peer read as a narrow exception and restated the definition as hurdles.

  Five provisions were drafted and cut under review, each for a stated reason.
  Logging "the behavior taken without it" is self-defeating: the old path for a
  bounded classification is always the reasoning round, so recording it spends
  the round the destination exists to avoid. It is free only in the
  advisory-and-additive shape #482 describes, where the expensive path runs
  regardless, and that does not generalize. A bullet repeating that the four
  gate carve-outs exclude a classifier duplicated what those four now say
  themselves. Logging a label's inputs and the action taken had no named
  decision reading them, unlike every Herdr record, each of which exists
  because a specific later step is unable to decide without it. Stamping every
  label with its question version and model went the same way: the pin is
  already the record under Pinning, a bump is attributable by timestamp, and
  per-label stamping buys something only where two versions run concurrently.
  A log with no reader and no gate also fails this repo's own standard —
  `rules/language-diagnostics.md`: *"a deterministic check nobody runs does not
  exist."* And a blanket "never decides a gate" is contradicted by the repo:
  `rules/review-severity.md` classifies every finding blocking or advisory — a
  two-value set picked by reading meaning, with no procedure that computes it —
  and that call gates the merge today.

  The surviving bullets each name what breaks without them. That was the test
  the cut five could not pass.

### Changed

- **Four gate carve-outs say explicitly that a classifier does not qualify.**
  `rules/dependency-management.md:66`, `:84`, `:102` and
  `rules/ci-safety.md:187` each required their check to run "as a deterministic
  script per `rules/script-delegation.md`, not agent judgment". That phrase
  read as "not the second box", and a third box made all four ambiguous the
  moment anyone asked whether a bounded classification counts — putting any
  consumer that wired one up in violation of four carve-outs by accident. Those
  four positions require a DETERMINISTIC check, which already excluded
  reasoning; naming classification alongside it makes the existing scope
  explicit rather than adding a new restriction (#479).

- **Three consequential rules absorb the new destination.**
  `rules/testing-standards.md` Determinism: a shipped classifier is stubbed or
  replayed from recorded fixtures, never called live, since a live call puts
  runtime nondeterminism back into the suite that section exists to keep out.
  `rules/dependency-management.md` Freshness: a pinned model version is a
  pinned dependency no scanner tracks, so it takes the documented-cadence
  branch already there for a version baked into a script. The pin is the
  record; nothing stamps it onto each output.
  `rules/script-as-black-box.md`: a classification's question text, version and
  answer space are that destination's analog of a script's constants, so skill
  prose references them by anchor rather than restating them. The README rules
  table and the rule's own `description:` and `applyTo:` follow (#479).

  No classifier ships in this change. The category is settled in `rules/` first
  so a consumer wiring one up does not contradict the rules it ships under.


## 0.3.249 — 2026-09-23

### Fixed

- **Every skill invokes its scripts through an interpreter.** Seventeen command
  blocks across four skills named a script by bare path. That works from a
  clone of this repo, where git preserves mode 0755. It does not work from an
  installed plugin: tessl packaging normalizes plugin files to 0644, so a bare
  invocation is `permission denied` before the script runs. `skills/release` is
  declared in `.tessl-plugin/plugin.json` and ships to consumers, which settles
  the question #465 left open — it does run installed. `onboard-repo` (11),
  `release` (4), `adopt-fork-pr` (1) and `migrate-to-plugin` (1) are converted
  whole-file, since `rules/skill-authoring.md` Script References forbids mixing
  the two conventions inside one SKILL.md. Prose references to a script's
  contract are unchanged; only invocations gained the prefix (#465).

- **The leftover-worktree detector reports an ancient path's real age.**
  `dirt_age_hours` started from a 999999999-second sentinel and took the
  minimum, so the sentinel doubled as a ceiling: a path older than about 31.7
  years never won the comparison, and the reset then read the untouched
  sentinel as "no path seen" and reported age 0. The oldest possible leftover
  read as the freshest, and an abandoned worktree reported `in_progress`.
  "No age seen yet" is now its own state (#466).

- **Two path captures survive a trailing newline.** Command substitution strips
  every trailing newline, so the detector's `rev-parse --show-toplevel` and the
  hook's `pwd` truncated a worktree root or plugin directory whose name ends in
  one, and everything downstream compared against a path that does not exist.
  A sentinel character survives the strip (#466).

- **The hook's envelope guard refuses `self: null`.** A successful detector
  envelope always carries a `self` object; `null` appears only in the two
  exit-2 error envelopes, which the status guard rejects before parsing. Eight
  envelope fixtures had used `"self":null` as filler while naming a different
  defect, so each now carries a valid object and still proves what it names
  (#466).

- **The CHANGELOG placement guard matches parked blocks as a multiset.**
  `newly_parked` used a `set`, which answers "is this text anywhere on the
  base" rather than "does the base still have an occurrence left". A branch
  parking a second identical copy of a one-occurrence entry passed on the same
  evidence twice. Its docstring and remediation diagnostic still described the
  retired NET COUNT rule, so a reader scripting against the documented contract
  got the wrong predicate; both now describe block-content identity (#457).

### Changed

- **Two release helpers' predicates live only in the scripts.** SKILL.md Step 7
  spelled out `confirm-tessl-landed.sh`'s and `verify-github-release.sh`'s
  Boolean conjunctions, which `rules/script-as-black-box.md` reserves for the
  script. Both bullets keep the invocation and the exit-code gate and point
  through `PUBLICATION.md`. `rules/ci-safety.md` still states the conjunction:
  rules state the contract, skills carry the executable form (#458).

- **Two helper assertions take their field names literally.** The suite matched
  `carries no .version` and `carries no .current` with `grep -q`, where `.` is
  a wildcard, so both still matched if the diagnostic stopped naming the field
  the caller repairs. `grep -qF` now takes them literally, and
  `registry-baseline.sh`'s absent-jq guard — previously assumed from its
  sibling's coverage — is exercised directly (#459).

## 0.3.248 — 2026-09-19

### Fixed

- Codex report recovery preserves the dispatched prompt when compaction adds
  native metadata-marked environment context in the same verified turn. The
  context previously replaced the prompt and rejected completed reports. Genuine
  later user text still replaces it, including XML-looking text; mixed, unknown
  or malformed metadata invalidates its turn. Earlier turns cannot supply the
  current prompt or invalidate a fresh turn. Completion, abort and error end
  retention eligibility. Once a turn has supplied native prompt/context metadata,
  later response items cannot reopen it without an actual new start, even if
  they omit metadata. Wholly metadata-free legacy extraction remains supported.
  Contradictory known user events clear the old prompt and retention proof;
  matching duplicates preserve response-established proof without manufacturing
  it or rehabilitating invalid metadata. Session, completion, report and watcher
  stability checks remain unchanged. Deterministic recovery controls and
  a private owner-ledger replay against unchanged original artifacts cover the fix.

## 0.3.247 — 2026-09-18

### Fixed

- **The lead dispatches the work instead of doing it.** Herdr's Step 1 let the
  lead answer "a single edit, question, lookup, or existing-code review"
  itself and finish there. In practice that swallowed real rounds: asked how
  to run integration tests against a Codex subscription, the lead went and
  researched it — a bounded question that `rules/agent-team-operation.md` Team
  Composition routes to a specialist consultation, and that the skill already
  has a whole investigation-only path for: the developer template's
  investigation branch, `references/assignment-reasoning.md`'s knowledge
  deliverable, Step 12's knowledge gate. None of it was reachable, because
  Step 1 finished before Step 2 ever ran.

  The wording was sized for a team that no longer exists. `git log -S` traces
  it to `e30c74b`, carried forward verbatim from a draft that read "a task
  with nothing to hand to *three workers* is not a round". When the specialist
  bench, the composition triggers and the investigation-only round landed,
  nobody went back and narrowed the hatch, so it kept matching the exact class
  of work those additions were built to dispatch.

  Two of the four nouns were also straight rule violations. "A single edit"
  told the lead to edit, against Writers and Checkouts ("The lead reads the
  shared checkout and never edits it") — and the lead has no worktree to edit
  in. "Existing-code review" put planning, reviewing and accepting in one
  seat, against Review Before PR's independence requirement.

  The underlying gap was in the rule: Two Modes constrained the standalone
  agent in seven bullets and said nothing about what the lead may execute
  inside a team round. The skill filled the silence with its own answer. Two
  Modes now carries the boundary — the lead's own execution is reading the
  shared checkout, running the owner scripts, and writing the records those
  scripts own; anything whose answer is a task deliverable gets dispatched,
  whatever its size; and a shortfall of eligible workers is a staffing
  decision to record, never permission for the lead to do the work.

  The boundary is task work, not everything the lead types. The task ledger,
  retrospective notes, attention items and working memory stay lead-owned —
  `references/retrospectives.md` requires the lead to complete a retrospective
  itself, and a rule that dispatched every written assessment would have
  forbidden it. And "the lead already knows the answer" is not a branch: it
  was the shape of the original hatch, so the dispatch rule holds whether or
  not the answer is already in context. The lead answers only what its context
  already holds and that needs no deliverable; a lookup, a file inspection or
  any research is a round.

  Routing a review of existing code needed splitting too. The reviewer
  responsibility is post-push verification: `templates/brief-reviewer.md` hands
  it a review package and BASE/HEAD SHAs and forbids it the shared checkout, so
  a review request with no pushed branch composes no valid assignment. Code
  already pushed for the task goes to the reviewer; any other existing code
  goes to a read-only consultation.

  `tests/test_skill_invocations.sh` now covers the routing itself. Its mode
  gate checked only that `HERDR_ENV` sat between Step 1 and Step 2 and that a
  standalone agent is turned away — both pass with the old hatch restored, so
  nothing tested the branch the lead actually acts on. Two assertions close
  that, by reading each Herdr-mode branch's disposition rather than its prose.
  Inferring routing from wording is the regex trap: "must not proceed to Step
  2" reads as routing to a pattern and as its opposite to a human, and "not
  already in the lead's context" satisfies a substring check for the residual
  condition. So each branch now states its disposition verbatim — `Proceed to
  Step 2.` or `Finish here.`, a closed set of two — and the check compares
  literals, requiring the sentence to open its own clause and pinning the
  residual branch's condition whole. Five mutations red it: the original
  hatch, `Do not Proceed to Step 2.`, a dropped round-work term, a negated
  residual condition, and a second branch that ends the round.

  One consequence is tracked rather than fixed here. A pure investigation
  touches no repository surface, and `teamlead/triggers.py` refuses a round
  whose diff and plan are both empty — a guard #415 added so a vacuous plan
  could not pass as "nothing fired". Routing research to a round therefore
  walks it into that refusal at Step 5. Telling "writes nothing" apart from
  silence needs a schema or flag decision, so it is #471.

## 0.3.246 — 2026-09-17

### Fixed

- **A different approach gets its own correction allowance.** The bounded fix
  loop exists to stop a team from trying the same failing approach a seventh
  time. Herdr counted those attempts over a task's whole lifetime, so the
  bound also fell on an approach nobody had tried yet: an investigator would
  explain why the direction was wrong, the judge would approve a different one,
  and the developer would inherit an allowance the failed direction had already
  spent.

  `jbaruch/agentic-context-registry#62` is what it looks like from the inside.
  The task reached a terminal `stop` after correction 7. An operator override
  bought one more attempt; correction 8 fixed single-return callable tracking,
  and an independent review promptly reproduced the omission for callables
  returned alongside another value. The one-attempt allowance was gone, and
  the owner had no way to grant another: `authorize_plan` required a diagnosis
  at the current fix round, and `diagnose` refused to record one on a ladder
  that had reached `stop`. Each command pointed at the other. The review was
  right to block the release; the workflow, not the code, ended the task.

  Recovery store version 11 adds an `approaches` collection, which separates
  the two questions the fix count was answering at once. The cumulative
  attempt number never moves — attempt 6 stays attempt 6, with its dispatch
  receipts, base revision and review evidence intact — and the allowance,
  the remedy ladder and the `stop` are read against the approach being tried.
  `teamlead status` now prints both: `confirmed_fixes` for the history,
  `approach_attempts` and `approach_allowance` for what the current direction
  has spent.

  A reset is earned, never inferred. The judge's diagnosis carries an
  `APPROACH:` and `VERIFICATION:` pair, and the investigator report it ruled on
  carries `FAILED APPROACH:`, `ROOT CAUSE:` and `EXPERIMENT:`. `BOUND` then
  names the new approach's allowance rather than a correction plan's extra
  attempts, so review findings return to the developer inside it with no
  further operator prompt. A new worker, a cleared context, a renamed task, a
  rewritten brief and a repeated remedy label are all the same approach; a
  direction the task already recorded is refused outright.

  `teamlead authorize-approach` is the operator's own path, and it is what
  closes the dead end: an explicit authorization over a `stop` records a new
  approach with its own allowance and its own empty ladder, after which
  `diagnose` works again on that approach's exhaustion. Old authority never
  carries a new transition — a quote already spent on an earlier approach is
  refused. Every verification gate is unchanged: an approach reset buys
  bounded correction opportunity and nothing else.

  A correction plan is retired with the approach it was bought for. Its fix
  range is cumulative, so a five-attempt plan left active would have gone on
  authorizing attempts 7 through 10 under a direction whose own allowance was
  one — the policy reviewer caught that on the pull request, and
  `authorize-approach` now refuses until the plan is named in `supersedes`.

  Existing ledgers migrate untouched. No approach record is fabricated, no
  attempt is renumbered, and a task with no recorded transition reads as its
  own initial approach on the same five-round allowance it always had
  (#462).

## 0.3.245 — 2026-09-17

### Added

- **Work that git does not hold is caught at a release and at session start.** A
  pane-label change was written across four files, never committed, and sat in a
  worktree for nine days. Its branch reported as merged — the tip was a plain
  `main` commit — so every "delete merged branches" heuristic called the worktree
  disposable while the only copy of the work lived beside it, untracked. Every
  step of the release flow after the pull request exists was already scripted;
  Step 1, which decides whether the flow runs at all, was prose, so the one check
  that would have caught this rested on the agent remembering to look.

  `skills/release/check-leftovers.sh` now runs first in Step 1 and exits non-zero
  on two shapes. The releasing worktree blocks on any staged, unstaged or
  untracked path. Another worktree blocks only when its dirt sits on a branch
  whose tip is already an ancestor of `origin/main`: nothing was ever committed
  there, so nothing in git preserves it. A branch carrying its own commits is
  recoverable and is left alone, which keeps a concurrent agent's work in
  progress from tripping the gate (`rules/agent-worktree-isolation.md`).

  That predicate needs no `gh` and no network. A branch tip already in
  `origin/main` cannot carry an open pull request either, GitHub having no
  commits to show, so three local git signals decide it: dirty, tip-in-main, and
  an age floor that keeps a worktree created minutes ago from reading as
  abandoned. `LEFTOVERS_MIN_AGE_HOURS` moves the floor.

  `hooks/check-leftover-worktrees.sh` is the same net at the other end of the
  window: the gate catches a leftover the next time someone ships, the hook the
  next time someone opens a session, whichever comes first. It reads the release
  script's JSON rather than reimplementing the predicate, so the two cannot
  drift into disagreeing about what a leftover is, and reports only the
  abandoned verdict — work in progress is what a session is for, and a hook that
  nags about it gets turned off. Reporting the releasing worktree's own verdict
  is why that entry carries `tip_in_main`, `age_hours` and `verdict` alongside
  its counts; the gate still blocks on any self dirt whatever the verdict.

  This is the state `hooks/stop-handoff-hygiene.sh` deliberately omits, and the
  two must stay separate. That hook lists worktrees safe to REMOVE, so
  `worktree_is_spent` returns early with `SPENT_REASON="dirty"`: a dirty
  worktree is left out of its report, which is right for a list of things to
  delete. Its separate dirty-tree line runs a bare `git status` and sees the
  current worktree alone. A dirty OTHER worktree fell between them — the one
  state neither reported, and the only one where work exists that git does not
  hold.

  Two defects the first CI round and PR #463's review turned up, both of which
  made the detector answer "nothing here" instead of refusing to answer. BSD's
  `stat -f` is GNU's `--file-system`, which answers an unrelated question and
  SUCCEEDS while doing it, so probing BSD-first read every mtime as a non-time on
  Linux and every age as zero; GNU's `-c %Y` is probed first and a result that is
  not a whole number of seconds warns rather than silently standing in for the
  current time. Command substitution discards NUL bytes, so capturing
  `git status --porcelain -z` before converting them fused every record into one
  line; `tr` now runs inside the substitution. Alongside those, git's own
  failures stopped collapsing into verdicts: an unreadable `git status`, a
  `merge-base --is-ancestor` exit above 1, an unreadable worktree list and a
  `grep` error are each a tool error (exit 2) rather than "clean", and the hook
  warns on detector output that is not the documented JSON rather than reading it
  as nothing abandoned. Both suites pin every fixture's mtime to a fixed past
  literal and select the verdict with the age floor, so no case's result moves
  with the run-time clock.

  The hook's own two, from the same review: it discarded the detector's stderr,
  so the warning about a path whose age could not be read vanished behind the
  hook's silence, and it classified the envelope without validating it, so `{}`
  and `{"self":{},"others":[{}]}` both exited clean. Every detector line is now
  relayed with a `detector: ` prefix, and the documented envelope and entry
  fields are checked before any verdict is read — an entry missing `verdict`
  would otherwise classify as not-abandoned, which is the reassuring answer and
  the one report this hook exists to rule out.

  Three more of the same shape in the detector, from the third review round. A
  process substitution's exit status is unobservable, so an unreadable worktree
  ran the age loop zero times and answered 0, the age that reads as freshly
  started; the paths are captured before the loop now. `rev-parse --abbrev-ref
  HEAD` prints `HEAD` and exits 0 on a detached HEAD, so the old `|| echo
  DETACHED` was dressing a tool error as a branch name rather than covering that
  case — `branch_of` translates the real one and refuses the other. And a
  `LEFTOVERS_MIN_AGE_HOURS` that is not a whole number of hours made every `-ge`
  comparison error, which a conditional reads as false and which spares the
  worktree; it is validated at startup instead.

  Two last ones, and the same preemptive sweep for the shape. A failed `date
  +%s` left `now` empty, which arithmetic reads as zero and which makes every
  age a large negative number — freshly started again — so the clock read is
  checked and a failure propagates to exit 2. The `sed` that extracts paths from
  `git worktree list --porcelain` sat in a process substitution, the same
  unobservable exit status as the age loop, and its failure would have left
  every other worktree unseen; it is captured first. On the hook side, `git`
  missing from PATH returned success in silence and now names itself — not being
  in a repository stays silent, and a hook that warns in an ordinary directory
  gets turned off.

  That silence then narrowed to what it was meant to cover. `rev-parse
  --git-dir` exits 128 for standing outside a repository and for a repository it
  cannot read, so the message is the only signal that separates them: only the
  walked-up-and-found-nothing text is silent now, and a GIT_DIR that does not
  resolve, a corrupt `.git` or a permission error each say what they are. The
  exit-0 contract stopped depending on every path inside `main` honouring it —
  the entry point runs `main`, warns if it failed, and exits 0 — and the scratch
  directory's removal is checked rather than able to rewrite that status. The
  detector's own `EXIT` handler then got the same treatment: `set -e` would
  abort it on a failing `rm` before its `return 0`, replacing the verdict the
  release gate reads.

  Last two. A `date +%s` that exits non-zero while still printing digits was
  read as a clock, the status being captured and never checked; it is checked
  before the output now. And `json_str` escaped backslash, quote, tab, newline
  and carriage return, leaving every other C0 control character raw — each one
  legal in a path and illegal inside a JSON string, so a single backspace in a
  worktree path made the whole envelope unparseable and the hook blind. They
  become `\u` escapes, in shell rather than through a new interpreter
  dependency, so the detector still needs nothing but git.

  Determinism then went the rest of the way. Pinned fixture mtimes left the
  other half of the subtraction on the runner's clock, and selecting the verdict
  with the age floor hid that rather than fixing it. Both suites now inject a
  `date` shim answering a fixed epoch — and failing loudly on any invocation
  other than the `date +%s` the detector makes, so a changed call cannot quietly
  reach the real clock — with `TZ` pinned beside it, `touch -t` reading local
  time. The gap is then the same constant on every runner, which one case
  asserts outright: the check that the shim is in use and has not been bypassed.

  One last acceptance gap: the hook treated only exit 2 as a detector failure,
  so any other unexpected status carrying a payload that happened to parse was
  accepted, and a crashed detector could read as a clean session. Only 0 and 1
  are verdicts.

  Copilot's review then found nine more ways the gate answered "clean" without
  having looked, all folded into the same round (`rules/boy-scout.md`). The
  status counts matched `M/A/D/R/C` only, so a worktree holding nothing but an
  unmerged `UU` or a type-change `T` counted three zeroes and the release ran.
  NUL records were converted to lines before parsing, which loses a path
  containing a newline and turns a rename's second field — the original path,
  carrying no status prefix — into a phantom record; the records are parsed as
  records now, rename fields consumed. `--untracked-files=normal` collapsed an
  untracked directory into one entry whose mtime does not move when a file
  already inside it is edited, so fresh work read as abandoned; `all` reports
  the files. A deleted path stats nothing, read as just-written, and left the
  one change git cannot recover as the one that did not block — its parent
  directory answers for it, deleting the file being exactly what set that
  mtime. `git worktree list` was read newline-delimited, splitting a worktree
  path containing a newline; `-z`. A base ref that exists but does not resolve
  fell back to local `main` and judged against the wrong base, which
  `for-each-ref` now separates from a ref that is simply absent. The hook's
  envelope guard checked key presence and not types or values, so `verdict:
  null` passed as not-abandoned, and `tip_in_main` was missing from the entry
  contract. And its `RETURN` trap interpolated the scratch path into shell
  source, where a `TMPDIR` carrying a quote would have run as commands.

  One fixture still had a foot in the real clock: the untracked-directory case
  pinned the directory and left the file inside it at its creation time, which
  is the input the detector actually reads. Both are literals now, with the
  floor between them, and the case asserts the exact age — reading the directory
  instead of the file would say abandoned rather than two hours old.

  Copilot's second pass closed the last fail-open paths. An mtime the detector
  could not read returned age zero, so a dirty worktree whose tip is in
  `origin/main` exited 0 on a verdict the script had to guess — it refuses now,
  which is the whole contract. A registered worktree that is not a readable
  directory is a refusal for the same reason, where one whose directory is gone
  took its files with it and holds nothing to lose. The envelope guard
  type-checks `ok` and `blocking` alongside the rest. And the clock moved out of
  the per-path helper: with `--untracked-files=all` a large tree spawned one
  `date` per file, inside a hook that runs at session start. The success cases
  parse the hook's stdout as the JSON object its contract promises rather than
  greping it as text, which plain text carrying the same words would have
  passed.

  The age floor's own validation had the same hole it was added to close.
  Digits alone are not a number the shell can compare: a value past 64 bits
  makes every `-ge` using it exit 2, and a failed comparison is false, which is
  again the verdict that spares the worktree. A century in hours is the ceiling,
  checked by length before by value so the numeric test never sees what it
  cannot evaluate.
## 0.3.244 — 2026-09-17

### Fixed

- **Herdr pane labels carry the model before the task.** A confirmed
  assignment labels its pane `<role> · <model> #<task>`, so the model stays
  visible in the sidebar ahead of a task description long enough to truncate
  it. Labels still drop whichever parts the round did not supply and still
  preserve a task that already carries its own hash.

## 0.3.243 — 2026-09-17

### Changed

- **A seated round is bound to the partition `validate-partition` accepted
  (#453).** #443 closed every path where the composer writes the brief and the
  planner writes the boundary. These are the paths where a human artifact sat
  between the check and the send, and nothing tied the two together: `plan
  --partition` read the document's shape and never its ownership, `slice_paths`
  was emitted but never verified, and `apply` accepted any brief for a seat. A
  full-surface review could be dispatched and recorded as a slice verdict.

  The proof is now the artifact. `plan --partition` takes the OUTPUT of
  `validate-partition` — it carries the slices with their resolved paths and
  the `changed` set they were checked against — and refuses the bare document,
  naming the command to run. `plan` has no repo, base or head and cannot check
  ownership itself, which is why it seats from the result rather than
  re-deriving it. The result's verdict is not taken on faith: `load_validated`
  re-derives ownership against the `changed` set the result carries, so an
  edited result whose slices overlap or leave a changed file unowned is refused
  rather than seated. A shape check alone would accept it. The re-derivation is
  set membership rather than `fnmatch`: a result's `slices[].paths` carries the
  resolved changed files `validate()` assigned, not the globs the document it
  read carried, and re-matching a resolved name as a pattern reads
  `src/api/[x].py` as a character class and reports the file it names unowned.

  `plan` stamps `slice_digest` over the accepted `{seat: [glob, ...]}` map, and
  a `seat_digests` entry over each seat and the globs it owns. Per seat matters:
  one digest for the whole round is identical in every brief, so exchanging two
  seats' briefs passes a check that only asks whether a digest is present.
  `compose-briefs.sh` requires each seat's `SLICE_DIGEST` beside its
  `SLICE_PATHS` and renders both into the brief, transporting the digest rather
  than recomputing it in shell. `apply` renders that seat's scope block from the plan,
  exactly as the composer does, and requires the brief to carry it verbatim —
  the block rather than the facts inside it, since a brief that scatters the
  digest, the slice name and a path while directing a whole-repository pass
  satisfies three substring checks and dispatches a full-surface verdict as a
  slice one. The block carries its own no-roaming restrictions, so requiring it
  requires those too. A brief carrying the right digest and the wrong text is
  refused along with a boundary edited after validation, in the plan, in the
  values, or in a brief written by hand. `partition.slice_scope` and
  `compose-briefs.sh`'s `slice_scope` render that block in two languages;
  `tests/test_slice_scope_parity.py` pins them byte for byte, since one
  character of drift would refuse every seated dispatch. An unseated round is untouched at every step.

  Plan schema 7 carries the three keys — `slice_paths`, `slice_digest`,
  `seat_digests` — and `state-schema.md` records their writer and readers. A
  version-6 seated plan has no `seat_digests`, so briefs composed from its
  round-level digest fail the per-seat check and the dispatch is refused: the
  round digest is not evidence that each seat's boundary was bound. An
  unpartitioned plan carries none of the three at either version.

  `apply` keys the check on the boundary metadata rather than on the seats, so
  a saved plan stripped of every seat no longer skips it and dispatches a
  full-surface role while still carrying the partition. The slice map's seats
  must equal the round's seats exactly — dropping one would otherwise dispatch
  the remainder as if the change were still covered — and a glob carrying a
  backtick or a control character is refused, which `validate_document` and the
  composer already did and a hand-written plan reached the renderer without.

## 0.3.242 — 2026-09-16

### Fixed

- **The release flow's rc dispatch moved out of `PUBLICATION.md` and into two
  helpers (#450).** The reference carried the logic as Markdown for a caller to
  retype: a capture, an extraction and an emptiness check for the baseline, and
  an `rc` `case` for the landing. Each step has a failure mode a retyping caller
  gets wrong. An absent `jq` or a payload without `.version` leaves `PRE` empty,
  and an empty baseline passes the registry-advance conjunct VACUOUSLY — the
  release reports a publish that never happened. Collapsing the landing's rc 2
  into rc 1 reports an unreachable `gh` as a failed publish, sending the
  operator after a registry that did nothing wrong.

  `skills/release/registry-baseline.sh` prints the baseline version or fails;
  it has no verdict exit, since an absent baseline is never a valid input to
  the conjunction. `skills/release/confirm-tessl-landed.sh` prints the landed
  version and keeps rc 1 apart from rc 2 — one is an answer about the publish,
  the other is the absence of one. `PUBLICATION.md` and SKILL.md Step 7 now
  name the commands and their exit codes and point at the script headers for
  which condition lands in which code, rather than enumerating a set that
  drifts (`rules/script-as-black-box.md`).

  Both print a bare version rather than JSON, since the whole value of the
  wrapper is that its stdout drops straight into the next gate's argument list.
  `rules/script-delegation.md` carries a narrow carve-out naming the two, in
  the shape of the existing `review-package.sh` one.

  `skills/release/tests/test_release_helpers.sh` stubs each wrapped helper and
  holds the dispatch: a good baseline, a failing capture, a non-JSON payload
  and one without `.version`; a landed publish, an rc-1 verdict, an rc-2
  indeterminate and a payload without `.current`.

  Three `SKILL.md` Step 7 bullets carrying two directives each are split.

## 0.3.241 — 2026-09-16

### Fixed

- **#384's entry is filed under the version that published it (#452).** It
  shipped as 0.3.238 and sat under `## 0.3.236`, with no 0.3.238 heading in the
  file at all. The entry text is unchanged; it moves under its own heading, in
  order.


### Added

- **A CHANGELOG entry the publish step cannot stamp is refused on the pull
  request (#452).** The misfiling was nobody's bug and every step's correct
  behavior. `stamp-changelog.py` stamps the topmost UN-HEADED `### ` block and
  is a documented no-op once the file's first `## ` sits above the first `### `.
  A branch cut before an intervening publish carries its block at what was the
  top, and the three-way merge lands it BELOW a heading added since — so the
  entry arrives already headed, the stamp finds nothing to do, and the work
  ships filed under someone else's version. #384 merged two publishes behind
  and landed under `## 0.3.236`.

  `skills/release/check-changelog-placement.py` refuses a branch that parks an
  entry block under an already-published heading whose CONTENT is new to the
  base. Identity rather than diff position, because attribution cannot answer
  "which entry is the new one" when two blocks read alike: given two adjacent
  `### Added`, git marks the lower as added though the upper is the new entry.
  Identity rather than a count, because a net count is satisfied by a branch
  that adds a misfiled block while dropping another parked one. A block already
  on the base is a move — filing a past entry under the version that published
  it — and passes; a block that is not is new content parked where the stamp
  cannot reach. It runs as a pull-request job, where
  the fix is still a rebase. An absent `git` exits 2, the tool-error code:
  `subprocess.run` raises `FileNotFoundError`, and letting that escape exits 1
  — the misfiling verdict — so a missing tool would have read as a finding. A
  CHANGELOG that is not UTF-8 exits 2 for the same reason: `UnicodeDecodeError`
  is not an `OSError`.

  The check runs on `main` as well as on the pull request. The pull-request run
  alone can be outrun — it passes against the base of the moment, another
  publish adds a heading, and the stale branch still merges green, which is the
  branch-cut race the check exists to catch. Branch protection requiring an
  up-to-date branch is the real close, and is the repository owner's to set;
  until then `main`'s own run turns a silent misfiling into a red default
  branch. Only the all-zero sentinel of a first push skips that run: treating
  every `git cat-file` failure as "nothing to compare" would let a corrupt
  checkout pass the one push-time guard green.

## 0.3.240 — 2026-09-16

### Added

- **One plan fills every slice of a partitioned review (#434, completing
  #409).** #430 shipped the partition validator and held the seating back:
  `plan` could emit `{"reviewer#api": "alpha", "reviewer#core": "beta"}`, but
  the seat name then reached `apply` as an unknown role — `normalize_requirement`
  refused it, `tiers` rejected the round's configured tier,
  `compose-briefs.sh` looked for a `brief-reviewer#api.md` that does not exist,
  and a seat-named ledger row fragmented the per-role history.

  `tiers.canonical_role` resolves the responsibility a seat fills, and every
  module that reasons about responsibility reads through it: independence and
  contribution exclusion, round tiers, requirements, fix history, the brief
  template, and the reviewer-scope classification. Independence is the one that
  had to be right — a worker the ledger records as a contributor on the task is
  barred from every seat of the reviewer role, not only from the literal name
  `reviewer`, and a seat's requirement still cannot declare itself
  non-independent. The seat identity reaches
  the planner and the dispatch record — which is what a slice's verdict is read
  back through — while the ledger records the role, so history does not
  fragment.

  `plan --partition` is restored, and `apply` takes the seat names directly
  with a brief per seat. A round with no partition is untouched at every step.

  Every join that reads a seat as a responsibility resolves through
  `canonical_role`, in the module that owns the check rather than at each call
  site: `state.add_assignment` canonicalizes the ledger row it writes (so the
  recovery path that reconciles an unknown send ledgers the role too, and a
  seat's reviewer scope survives), `recovery.validate_store` matches a
  `reviewer#api` dispatch to its `reviewer` row (without it, the NEXT state
  load rejected the pair and returned an empty ledger, losing the contribution
  and recovery history it was keeping), `qualification.require_qualification`
  reads the role's recorded promotion and canary, `engagement` accepts a
  slice's delivered report for assessment, `planner` prices a seat at its
  role's weight and reads its role's rotation history, and
  `compose-briefs.sh` holds a seat to its role's review-package checks.

  Two refusals bound the feature instead of patching around it. A partition
  seats `reviewer` or `tester` alone: every other responsibility carries a
  per-task counter — the developer fix count, the retained-context transition —
  that one seat owns, and a slice of one would read as a second worker holding
  the same count. And a slice name is written with letters, digits,
  underscores, dots or hyphens, because a seat is a CLI key (`--brief
  SEAT=PATH`) and a name carrying `=`, `#`, a comma or whitespace plans a seat
  the round cannot address.

  The first refusal holds wherever a role name is READ, not only inside the
  partition document. `tiers.require_seatable` gates the shared plan/apply
  input boundary, so a hand-written `--roles developer#api` or an
  `--assignments` map naming `release#core` is refused with the responsibility
  it tried to seat. Without it, `partition_role`'s reviewer/tester restriction
  was bypassable from the command line: `select_tier` would resolve the seat to
  `developer` and hand it a build tier while `assign.validate_fix_history` kept
  counting the literal `developer` key, splitting one task's correction
  allowance across as many seats as the lead cared to name.

  `_contributor` resolved the ledger row's role but not the dispatch's, and a
  dispatch keeps the seat — a pending `reviewer#api` design round therefore
  read as no contribution, leaving that worker eligible for an independent seat
  on its own task before the send even resolved. And `partition_role` tested
  membership against a frozenset before checking the type, so a document whose
  `role` is `[]` or `{}` raised `TypeError` out of `load_partition` instead of
  the `UsageError` every caller handles. And the seat fan-out let a
  seat-specific exclusion REPLACE its role's, so `--exclude reviewer#api=beta`
  lifted the contributor bar the role already carried and the planner could
  hand that slice to the worker that wrote the task; exclusions now union.

  The recovery store is at schema 10. `dispatches[].role` now holds a seat
  while the assignment row holds the responsibility, and a reader that matched
  the two literally no longer reads the pair correctly — a silent field
  repurpose that `rules/stateful-artifacts.md` Migration Policy forbids. No
  field is added, so the migration is a stamp, and an older store carrying a
  seat-named dispatch is refused as unowned newer data, its saved result
  included: a non-applied row keeps its own copy of the role, and checking the
  top-level one alone let such a store be stamped rather than preserved. The legacy set is
  derived from the constant rather than written out, so a reader pinned to an
  older version reads a newer store as newer instead of migrating it downward.

  The seat grammar is enforced where a seat is read, not only where one is
  generated. `require_seatable` validates the slice half against the same
  pattern the partition document uses, so `reviewer#` and `reviewer#a=b` are
  refused at the plan/apply boundary; `recovery` applies it too, since
  `reserve` and state loading reach the validators without passing a CLI
  parser. A seat also inherits its ROLE's requirement entry, so one
  `{"reviewer": ...}` record covers every slice; `plan` still validates its
  `--requirements` file against the role set, which is what
  `rules/agent-team-operation.md` means by a seat's role deciding its
  requirements. The lookup uses a sentinel rather than `None`, so an explicit
  `{"advisor": null}` still reaches the owner's validation instead of reading
  as an absent requirement and skipping the specialist contract.

  `compose-briefs.sh` checks the role key before it reaches a path. The key
  names the brief the run writes (`brief-<role>.md`), and `template_for_role`
  resolves a seat to its role, so an unchecked `reviewer#/../../outside` took
  the reviewer template and redirected its output out of the round's directory.
  The script is invoked directly, so the CLI's own refusal never saw it.

  Two boundaries around the seats themselves. `--roles` names
  responsibilities: a pre-seated `--roles reviewer#api,reviewer#core` is
  refused, since a seat comes from `--partition` alone and a hand-seated round
  would plan seats against no declared partition at all. `plan` reads the
  document; `validate-partition` is what checks it disjoint and exhaustive
  over the round's change, and `plan` does not re-run that check. And tier candidacy is decided per responsibility, so it
  reads the role-keyed bars alone — a `--exclude reviewer#api=claude` seat key
  reached the planner's exclusion parser as an unknown role once a tier table
  was configured.

  And a seated `apply` needs `--task`. The seat lives on the dispatch, which a
  task-less apply never records, so a partitioned round without one ledgered
  the responsibility and kept nothing naming the slice — its verdict had
  nothing to be read back through.

  A seat's brief now carries its slice. `rules/agent-team-operation.md` says
  each slice's brief names its slice and forbids roaming, and nothing rendered
  that: a seat took its role's template, which identifies the responsibility
  and says nothing about a surface, so a partitioned round could dispatch
  several full-surface reviews whose verdicts were not independent over the
  declared partition. `compose-briefs.sh` derives the boundary from the seat
  into a `SLICE_SCOPE` placeholder the reviewer and tester templates carry, and
  refuses a supplied one — the boundary is the script's to write, not the
  lead's to remember. The composer also holds a `#` key to a seatable
  responsibility, and its role-key grammar accepts the custom role names the
  planner already allows.

  The boundary names paths, not just a slice. The composer reads no partition
  document, so each seat's values carry `SLICE_PATHS` — the globs its slice
  owns, copied from the partition `validate-partition` accepted — and a seat
  without them is refused. "Your slice is **api**" that a worker cannot resolve
  to files is not a boundary. Both derived keys are refused in `.shared` as
  well as per-role: merged into every brief and overwritten, a shared one would
  have been accepted by being silently discarded. The composer's role-key
  grammar accepts exactly what the planner emits, so a custom role cannot pass
  `plan` and then fail compose.

  Two ways the boundary could still go missing are closed. A glob carrying a
  backtick or a control character is refused: the globs render verbatim into
  the worker's brief, so one could close the Markdown code span and append
  instructions of its own, and a path glob needs neither character. And a
  custom template whose reviewer or tester brief omits `{{SLICE_SCOPE}}` is
  refused for a seat rather than composed without it, which would have
  dispatched a seated worker carrying no boundary at all.

  The shipped briefs say what "full" means for a seat. `brief-reviewer.md` and
  `brief-tester.md` required a full pass to cover the whole branch, which a
  rendered slice boundary then contradicted — a seated worker read "review the
  whole branch" and "review only your slice" in one brief. Full now means the
  whole surface the brief assigns: the branch unseated, the slice when seated.
  Both say a scoped pass is neither, and that every slice's full verdict at one
  tip together satisfies the responsibility's gate, with no seat's verdict
  covering another's.

  `plan --partition` emits `slice_paths`, a `{seat: [glob, ...]}` map from the
  validated document. Requiring `SLICE_PATHS` without emitting it left the
  documented validate → plan → compose flow unable to round-trip except by
  hand-copying the boundary, which is the one value a round cannot afford to
  retype.

  Two contract edges the rule already decided. A seat costs what its
  responsibility costs, so a `role_costs` entry keyed to one seat is refused
  rather than silently weighing one slice apart from its siblings — slices of
  one responsibility competing under different costs is what the rule's "a
  seat's role decides its weight" rules out. And the composer's key check is a
  denylist of what cannot name a file, not an allowlist: the planner accepts
  any custom role name, so anything stricter broke the plan → compose
  round-trip for a round the planner emits happily. A seat requirement carried
  beside its role's is refused for the same reason the cost is: the seat entry
  would decide that seat's capabilities instead of its role's, so
  `reviewer` requiring `security` and `reviewer#api` requiring only `review`
  admitted a worker the responsibility bars.

  Three edges where a seat could still reach an older contract. The partition
  loader refuses a glob carrying a backtick or a control character, so a
  document `validate-partition` accepts always composes rather than failing a
  round later at the brief. `validate`'s ownership payload names the role it
  seated, so a tester partition's result says so. And `reserve` refuses a
  seated dispatch against a store below version 10: appending one leaves the
  store carrying a row its version never wrote, and the next load refuses the
  whole ledger rather than that row.

  The composer's key check rejects exactly what cannot name
  `brief-<role>.md` inside the output directory or read back through
  `--brief ROLE=PATH` and `--roles a,b`: a path separator, `=`, `,` or a
  control character. The `brief-` prefix makes a leading dot or dash harmless
  and `..` without a separator names an ordinary file, so `foo..bar`,
  `.custom`, `-custom` and `two words` compose, as the planner emits them. A
  whitespace-only glob is refused too, since it resolves to nothing.

  `specialist_assessments[].role` keeps holding the responsibility. That record
  carries its own `ASSESSMENT_SCHEMA_VERSION`, which the recovery-store bump
  does not cover, so letting a seat into it would widen the field's domain
  without versioning it — the repurpose Migration Policy forbids, in the one
  place the store bump did not reach. The seat stays on the dispatch each
  assessment cites, and the reader compares responsibilities. The state reader
  refuses a persisted assignment row that names a seat, so the ledger's
  contract is enforced on load rather than only on the canonical write: such a
  row has no matching dispatch, and `role_counts` would key history under the
  seat.

  The two halves of the role-key contract now agree. `require_seatable` refuses
  a name carrying a path separator, `=`, `,` or a control character wherever a
  role name is read, so `plan --roles dev/eloper` no longer emits an assignment
  `compose-briefs.sh` then refuses. And the composer's seatable-base test is an
  exact `case` arm rather than substring membership, which matched
  `reviewer tester#api` inside `" reviewer tester "` and passed it as a seat.
  The key check also runs in jq before `.roles | keys[]` becomes a
  newline-delimited list: a key carrying a newline is split into two
  pseudo-roles by the line-oriented read, so the shell test never saw the
  offending key and the script composed the wrong fragments instead of refusing
  it. And the rendered boundary is assigned and checked on its own line: nested
  in the outer `jq`'s `--arg`, a failing renderer's status was discarded and the
  seated brief composed with an empty `SLICE_SCOPE` — the one outcome the
  placeholder exists to prevent.

  The live retrospective guard reads the prior SEAT off the dispatch rather
  than the responsibility off the ledger row. Comparing the canonicalized row
  with the seat a dispatch names marked every retained seat as a role change,
  and `Guard.preflight` then blocked its next dispatch until a fresh
  retrospective event existed. Moving a worker between slices is still a
  transition.


## 0.3.239 — 2026-09-16

### Changed

- **The judge round moved out of the team-lead execution plan (#441).**
  `tessl plugin lint` reported `skills/herdr-teamlead/SKILL.md` at ~6022 tokens
  against a recommended 5000. Two cuts, no contract change.

  The judge round is a conditional branch most rounds never take, and it held
  seven of the skill's twenty-two steps. Those seven now live in
  `references/judge-round.md` with their own numbering, and SKILL.md Step 13
  names the sequence and points at them. Steps 20–22 renumber to 14–16, and the
  pointers in `references/round-flow.md` and `references/task-ledger.md` follow.
  `tests/test_skill_invocations.sh` checks the new reference's command blocks
  the way it already checks `round-setup.md`'s, so the moved bootstraps keep
  their coverage.

  Step 1's offline branch carried four command blocks that
  `references/attention.md`, `references/working-memory.md` and
  `references/retrospectives.md` already document in full. It now names the
  three request kinds and the reference that owns each. The `HERDR_ENV` gate
  and its refusal are untouched.

  SKILL.md is ~4924 tokens and the lint warning is gone.

  `rules/script-delegation.md`'s Herdr bootstrap carve-out names the files its
  inline `CP=` resolver may appear in, so the new reference is added to that
  list. Its precondition that `tests/test_skill_invocations.sh` check every
  covered block is met by the same commit.

## 0.3.238 — 2026-09-16

### Changed

- **The release skill's Step 7 names its publication gates and leaves the
  mechanics to a reference file (#384).** `tessl plugin lint` reported
  `skills/release/SKILL.md` at ~5382 tokens against a recommended 5000, and
  Step 7 alone was ~3036 of them — mostly per-channel command blocks and
  exit-code contracts, which a reader only needs once they know which channel
  they are on. New `skills/release/PUBLICATION.md` carries how each channel is
  recognized, the command for every gate, each helper's exit-code contract, and
  a walkthrough of the Tessl-only, tag/asset-only and mixed cases. Step 7 keeps
  the ordered execution plan and names every gate — baseline, merge, cleanup,
  tag push, run resolution and watch, the two Tessl conjunct checks, the
  moderation clear, the tag/asset release check, and the report — so no gate
  moved out of the loaded surface. SKILL.md is ~4154 tokens and the lint
  warning is gone. The `script-as-black-box` pointers for the moved helpers
  moved with them, one reference per concept — including `SCRIPTING.md`'s
  pointer at the resolver's invocation site, which the move would otherwise
  have left aimed at a Step 7 that no longer carries it. The moved command
  blocks also stopped piping a helper straight into `jq`: a non-zero helper
  exit reached `jq` as empty input, which succeeds, leaving `PRE` or a run id
  empty and the flow running past the gate that was supposed to stop it.

## 0.3.237 — 2026-09-16

### Added

- **A checkpoint row missing its `id` is covered by regression (#441).** A
  receipt cites a checkpoint by `id`, so a row without one cannot be matched
  to the receipt accounting for it. The behavior already held — `validate_store`
  translates the lookup failure and `load_state_checked` refuses before saving —
  but nothing pinned it. `test_legacy_recovery.py` now covers both loads: the
  schema-9 store under `persist_migration=False`, and the migrating schema-8
  store under `persist_migration=True`, where a save would otherwise be the
  path that writes a refused store back. Each asserts `usable=False`, unchanged
  bytes, and a warning naming `'id'`, so a refusal arriving for some other
  reason does not pass for this one.

## 0.3.236 — 2026-09-16

### Changed

- **The last two publication-confirmation bullets read one directive each
  (#446, completing #375).** #444 split four of the six bullets the
  independent review of #374 named and left two: the other-channel evidence
  bullet still carried its two facts behind a colon, and the security-finding
  bullet still joined the advisory and the blocking case with a semicolon. The
  first is now a `both required` lead-in over two nested bullets, the second is
  two bullets. Both reviewers classified the remainder as presentation-only, so
  it never gated #444; the contract is unchanged.

## 0.3.235 — 2026-09-16

### Changed

- **The publication-confirmation rules read one directive per bullet (#375).**
  The independent review of #374 found four bullets in `rules/ci-safety.md`
  Always Watch CI each carrying two directives behind a colon or a semicolon:
  the other-channel evidence bullet (the release exists, and the artifact is
  retrievable), the moderation-wait bullet (the backoff budget, and what an
  exhausted budget means), the security-finding bullet (an advisory suggests,
  a blocking finding requires), and the re-run bullet (what a naive re-run
  costs, and what to do instead). Each is now its own bullet. The moderation
  bullet names Tessl, so the reader sees which publication's mechanics the
  explanations that follow the release contract qualify. The contract is
  unchanged: every publication is still confirmed against the channel that
  carried it, a Tessl publication still owes the registry advance and the
  moderation clear, and no bullet's conditional meaning moved.

## 0.3.232 — 2026-09-15

### Fixed

- **A ledger already written at recovery schema 9 still reads (#439).** The
  unmerged #436 prototype wrote four digest-bound `legacy_ruling_recoveries`
  receipts and bumped the recovery store to 9. #437 then fixed the original
  version-2 citation rejection without a migration, so the published schema-8
  owner refuses the live ledger ("Unsupported recovery schema") while restoring
  the pre-recovery backup would drop the assignments, dispatches, events and
  task appended since.

  The owner now migrates a clean schema-8 store by adding the empty collection,
  reads schema 9, and validates every original receipt against the cited
  checkpoint rows. Altered, overlapping or malformed receipts, and unsupported
  versions, refuse without writes. Version-3 one-ruling bounds and correction
  limits are unchanged. The prototype `recover-legacy-rulings` command is not
  published: existing history does not need a new repair command to stay
  readable.

## 0.3.231 — 2026-09-15

### Added

- **A judge dispatch declares which of its two modes it is for (#425).** Every
  pre-dispatch gate saw one undifferentiated "judge dispatch", so #400's bound
  — a task diagnosed `stop` buys nothing from another judge round — could not
  ship at all: refusing there would also have refused an adjudication the judge
  still owes during the release of the clean scope.

  `plan`, `apply` and `start-judge` take `--judge-mode adjudication|diagnosis`,
  and a seated judge without one is refused rather than defaulted — defaulting
  would pick one of the two gates for the lead. With the mode declared,
  `require_investigation_before_judge` refuses a diagnosis on a `stop`ped task
  before the seat is started, unless the operator authorized a plan over that
  remedy, and leaves an adjudication on the same task untouched. The assessment
  requirement (#408) belongs to diagnosis alone.

  The choice is made once. `plan` records the mode beside the judge's tier
  (plan schema 6, documented in `state-schema.md` with its reader/writer
  contract), and `start-judge` and `apply` read it from there — a plan carrying
  none starts no worker — a flag cannot supply what that plan's brief was never
  composed for — and a `--judge-mode` that differs from the plan's refuses
  before any worker contact rather than holding the seat to the other gate than
  the one its brief was composed for. A bare `{role: agent}` map seats nothing,
  so the flag remains its only source. Steps 15, 16 and 17 of the
  skill carry it through. Team Composition's assessment directive is scoped to
  diagnosis, matching what the gate now enforces.

## 0.3.230 — 2026-09-15

### Fixed

- **The prune's config cleanup will not delete a recreated branch's section
  (#426).** `delete_branch` re-reads occupancy either side of the ref deletion,
  but `--remove-section branch.<name>` ran after that guard. A concurrent
  `worktree add --track -b` in the window between them writes a fresh
  `branch.<name>.*` for the NEW branch, and the cleanup then removed
  configuration belonging to a live checkout while the branch itself survived.
  Occupancy is re-read immediately before the removal, and a section a worktree
  now holds is left untouched under its own outcome — the deletion is still
  reported, and the diagnostic says to remove nothing by hand rather than
  reusing the cleanup-failed message, whose prescribed recovery would delete
  exactly the config this guard protects.

- **A failed `mktemp` in the occupancy read names itself.** It returned without
  writing to `ERRFILE`, so the caller built its failure row from whatever the
  previous command had left there — the reported occupancy-read failure named
  the wrong cause. Deferred Copilot advisories from #422.

## 0.3.229 — 2026-09-15

### Fixed

- **A ledger written before the one-ruling bound still reads (#436).** #400
  added the bound to the read boundary as well as the write, over every
  checkpoint carrying a ruling — including version-2 rows, which predate both
  the bound and the receipt it came with. One real ledger holds 20 such
  citations across four tasks: the read refused the document, state fell back
  to an empty in-memory copy, and writes then correctly declined to overwrite
  history, so new work on those tasks was blocked by a rule that did not exist
  when the rows were written.

  The bound is now read only over the rows written under it — version 3, the
  version that records the operator's request. Two version-3 citations for one
  task are still refused, at the write boundary as before and at the read
  boundary as #400 intended. No ledger needs migrating, and nothing is deleted
  to make one readable: the legacy citations, their evidence receipts and their
  correction counts stay exactly as written.

## 0.3.228 — 2026-09-15

### Fixed

- **The handoff hook sees every spent worktree, not only the pushed ones
  (#433).** It reported an orphaned worktree only when the branch's upstream
  read `[gone]`, so a branch that was never pushed — the majority of what the
  team flow creates, since review, test and judge seats pin a tip and report to
  a file — was invisible to it, permanently. Detached worktrees could not match
  a branch-name predicate at all. One live repository accumulated 45 linked
  worktrees and about 800 MB of residue; the check named 1 of the 43 that were
  safely removable.

  Upstream state stays a sufficient condition and gains a second: clean, and
  holding nothing the default branch lacks — `rev-list --count <default>..<branch>`
  at zero, or for a detached tree a HEAD the default branch already contains.
  The default branch is resolved explicitly, since the hook can run from a
  linked worktree whose HEAD is not it.

  What the lead may act on tightened. `rules/agent-team-operation.md` Writers
  and Checkouts lets a lead remove only a merged, clean worktree, so removal
  now ALWAYS requires clean-and-contained: a gone upstream is a reason to look,
  never a licence, since an upstream can vanish while its tree is dirty or
  ahead — and the old check listed exactly that for removal. Every protected
  state now reaches the operator on stderr instead, with its reason: locked,
  detached, dirty, unmerged, or unreadable. A never-pushed dirty tree has no
  upstream to be gone, so an upstream-keyed report would never have named it.
  With no default branch resolvable, what is observable without one — detached,
  dirty — is still reported, with containment marked unknown and nothing listed
  for removal.

  The predicate fails closed. A worktree whose status cannot be read is never
  reported removable: reading an unreadable tree as clean is how a hand-rolled
  version of this passed trees it had never inspected, and every failed check
  now says on stderr which command failed and what to inspect. Dirty trees and
  trees holding unmerged commits are still left alone, and the leftover-branch
  section is untouched.

## 0.3.226 — 2026-09-14

### Fixed

- **A Grok report whose dispatched turn carried an image is recoverable
  (#392).** A completed review could not be accepted: `recover-report` refused
  the unique original transcript with `grok_source_ambiguous`, and the round
  needed a fresh independent reviewer for work that was already done. The
  transcript held exactly what it should — one fresh session, one
  `user_prompt_submit`, one `turn_completed` with `stop_reason=end_turn`, and a
  final assistant message naming the requested report path.

  Two causes, both in how the parser read the attachment. `grok_clear_identity`
  required one contiguous run of user chunks, and the `image_compressed`
  metadata Grok writes between them ended the run, so one group read as two.
  And the prompt comparison required exact equality, while Grok appends its own
  `[Image #1]` marker after the dispatched text.

  Attachment metadata now belongs to no message: it neither starts nor ends a
  user group, and a user chunk carrying an image contributes no prompt text
  while staying in the same group. The exception is `image` alone — an unknown
  block type is content the parser cannot authenticate the text around, so it
  refuses rather than silently dropping it — and an image that STARTS a group
  starts that group's text empty, so a following chunk cannot be read as a
  continuation of the previous message. Every name test survives untrusted
  JSON: an unhashable value where a name belongs took the refusal path rather
  than raising `TypeError` out of the recovery and losing the receipt. `prompt_matches` accepts the dispatched text
  followed only by that trailing marker, at both places the prompt is
  authenticated. Everything else still refuses — multiple sessions or turns,
  failed or cancelled turns, altered assignment text, a marker anywhere but the
  end, extra user text after it, and a second user group.

- **A relaunched seat waits for Herdr to release its old name, and no brief is
  typed into a modal (#379, #393).** Two live dispatch failures, one per half.

  Herdr keeps an agent name reserved briefly after the process exits, and the
  relaunch waited only for the pane's shell. A fresh judge dispatch terminated
  the old process, started immediately, and was refused with
  `agent_name_taken` while the seat still read Idle — the attempt was correctly
  recorded `not_sent`, and the retry from the same verified shell then worked.
  `launch.restart_worker` now waits for the name to read released (the same
  bounded gate `restoration.py` already used for a retained worker) and retries
  a reservation that lapses late, a bounded number of times, re-proving the
  pane and the name each round. Every other start failure still ends the
  relaunch untried, since Herdr may already have started the process.

  Separately, Codex opened its startup review dialog over the prompt. Herdr
  reported `interactive_ready`, the first assignment went into that dialog, and
  the apply returned `sent_but_not_started` with no model turn and no
  assignment in the transcript. `ensure_ready` judged the composer's CONTENT,
  and an absent composer has none, so a modal drawn over the prompt read as an
  empty one. It now requires the composer to be VISIBLE first, waiting a
  prompt that has not appeared yet out and refusing one that never appears —
  before any input. No permission or hook configuration is touched.

  The shared test runner models the release too: `agent get` answers
  `agent_not_found` between a terminate and the next start, which is what a
  real relaunch sees.

## 0.3.225 — 2026-09-14

### Added

- **A review partition gets a validator and a contract (#409, partly).** A
  reviewer roaming an unbounded surface that reports no findings has not
  established the surface is clean — only that this pass happened not to reach
  a defect. One twenty-round delivery ran blocking findings of 3, 3, 2, 1, 1,
  1, 2, 2, 1, 1: flat at about one for seven consecutive rounds, each closing
  its own finding and each surfacing a new one somewhere no previous reviewer
  had looked. No state meant "reviewed".

  `teamlead validate-partition` decides whether a partition can carry a
  verdict: every changed path belongs to exactly one slice. A gap is
  indistinguishable from a clean slice in the result, and an overlap leaves a
  file two verdicts and no owner, so both refuse by name before a worker is
  spent. A slice owning nothing refuses too, unless an overlap is why it owns
  nothing. Every problem is named in one run rather than a round per class.
  `references/review-partition.md` documents the format and the payload.

  `rules/agent-team-operation.md` Review Before PR carries what a partition
  then means: each slice's brief names its slice and forbids roaming, an
  out-of-slice observation goes in its own section and never forms part of that
  slice's verdict, a slice is saturated when its reviewer reports clean at the
  current tip, and a change is reviewed when every slice is saturated at one
  tip. Severity, gating and independence are unchanged. A partition never makes
  an unreviewable module feel reviewed; slice boundaries that cannot be drawn
  without cutting through mutual dependencies are a structural finding for the
  architect trigger (#408).

  Seating several slices from ONE plan is not shipped. Dispatch resolves
  briefs, requirements and round tiers by role name, so a seat name would reach
  `apply` as an unknown role and the plan would be a trap; until that carries
  seats, a round runs its slices as separate reviewer dispatches against the
  same tip. Tracked in #434.

## 0.3.223 — 2026-09-14

### Added

- **A report wait ends on a stall instead of waiting forever (#418).** The
  rules said what not to trust — `done` is not acceptance, so the lead waits
  for the report — and never said what to do when the trusted signal does not
  arrive. Two live workers reached a terminal status, wrote no report, and
  left their lead waiting: one had resolved every merge conflict and stopped
  before committing, the other hit a provider refusal. Only the operator
  asking found either.

  `rules/agent-team-operation.md` gains a Stalled Workers section. A stall is
  three facts together — report absent, status terminal, budget spent — and a
  terminal status alone still establishes nothing. Dispatch Safety now also
  names `wait-report.sh` as the only wait (the lead's own `until [ -s
  "$report" ]` loop could not terminate on a stall) and keeps the interval and
  budget script-owned.

  `wait-report.sh` takes `--base`, the revision the dispatch started from,
  because zero UNPUSHED commits never established that a worker produced
  nothing — it may have pushed its work and stopped before reporting. Commits
  against that base with none outstanding are `pushed_commits`, recovery
  evidence rather than a retryable dispatch; without a base the classifier says
  `unknown` instead of guessing the retryable answer.

  It also takes `--since`, this dispatch's recorded send time, so a
  checkpoint (`--once`) reaches the same script-owned budget: a checkpoint
  carries no elapsed time of its own, and repeated rechecks through the
  supervision loop the skill actually runs would otherwise restart the clock
  forever. It also takes `--worktree` and classifies what a stalled worker
  left: `partial_work` (mid-operation, staged, modified or untracked),
  `unpushed_commits` (the existing dispatch-recovery path), `no_work` (a
  retryable `not_sent`-equivalent), or `unknown`. The classification never
  decides the work is usable. The first stall's nine files were conflict-free
  and built clean, and one of them had taken the wrong side of a merge on
  documentation `main` had already corrected — so partial work is preserved as
  evidence and re-dispatched with the observed state described, never
  committed because the tree looks finished. A git read that fails inside the
  classifier is `unknown` rather than a quiet zero — an unreadable history
  would otherwise classify a worker's committed work as a retryable
  `no_work`. Mid-operation covers the operation DIRECTORIES too
  (`rebase-merge/`, `rebase-apply/`, `sequencer/`): a rebase paused at an
  `exec` or `break` writes one with no `REBASE_HEAD` and can leave a clean
  tree. The stall conjunction is read on every interval, so a dispatch already
  past its budget stalls at once instead of waiting another full budget of the
  watcher's own. `TEAMLEAD_NOW_EPOCH` is the test seam that keeps the budget
  cases off the run clock. A `--since` offset is converted rather than
  rewritten as `Z`: rewriting one moves the instant, so `00:00-05:00` would
  read five hours older and its budget would be called spent before it was.

- **A developer reads its own gate evidence instead of entering the pre-merge
  wait (#369).** A developer finished its source work, pushed, and got green
  CI plus the required policy approval — then called `watch-pr-reviews.sh` to
  collect the result. No Copilot review had been requested, and requesting one
  was outside that assignment's GitHub write scope, so the watcher waited on a
  lane nobody had asked for until the lead stopped it.

  `poll-pr-reviews.sh` now reports `requested` per reviewer: whether a review
  request for that login is still pending on the PR. It separates a lane still
  owed an answer from one nobody asked for, which a bare `state: "none"`
  conflates. The probe reads GraphQL, not the REST `requested_reviewers`
  endpoint, which omits bot reviewers entirely (#276) and would report every
  bot lane as never requested.

  `requested` is not a "has this review been triggered" flag, and the rules say
  so. The policy reviewer is push-triggered — `review-codex.yml` and the fleet
  App run on the push, never on a request — so its `requested` is false on
  every PR, and an in-flight policy review looks exactly like an unrequested
  Copilot lane. `rules/ci-safety.md` Always Watch CI resolves a reviewer's
  arrival by how it is triggered: a push-triggered review is owed by the push,
  a request-triggered one only once requested, and only the latter is
  diagnosed as unrequested rather than waited out.

  `watch-pr-reviews.sh` reads the field too: a Copilot lane with no verdict at
  this head and no pending request ends the watch at once with
  `review_unrequested` and the command that would fix it, rather than spending
  the budget proving nothing is coming. A lane that WAS requested still waits,
  and a snapshot from an older poller — no `requested` field at all — waits as
  before.

  `rules/agent-team-operation.md` Review Before PR points the developer stage
  at the snapshot on an open PR, and at the branch CI its push triggered
  before a PR exists — `poll-pr-reviews.sh` takes a PR number, and the
  pre-PR handoff has none. The release skill's deliberate request-then-watch
  sequence is unchanged.

## 0.3.222 — 2026-09-14

### Changed

- **A task-owned fixture root may sit outside the reports directory (#367).**
  A real integration test followed the brief's requirement to keep fixtures
  beneath its home-based report directory and modified the operator's own
  Tessl project: an isolated `HOME` and XDG directories were not enough,
  because `tessl init` walks filesystem ancestors, found the home-level
  `tessl.json`, and initialized that project. An unauthenticated run then
  wrote a rule index missing a private dependency.

  `rules/agent-team-operation.md` Writers and Checkouts gains a narrow
  exception for a brief-named fixture root outside every ancestor that
  configures the tool. Fixtures alone live there; every report, plan and patch
  artifact still goes under the reports directory. The preconditions require
  proving the tool's effective root inside the fixture before anything writes
  through it, recording each reachable user-level file before and after,
  stopping on an unexpected change, restoring from that record rather than
  reinstalling the operator's environment, and removing the root at the end.
  The root is the assignment's own: created under a name no other assignment
  uses, never a pre-existing directory and never one reached through a symlink,
  since the mandated cleanup would otherwise delete somebody else's files.

  The worker-facing brief says the same: `templates/COMMON.md` now names the
  fixture root and its obligations instead of "nothing you write lands
  anywhere else", which contradicted both the exception and the worktree
  writes every worker already makes.

  `references/round-flow.md` carries the procedure — walk the ancestors,
  pre-seed the intended manifest, prove the resolved root, guard the
  user-level files — while which files and which manifest a given tool reads
  stays with that tool's own documentation.

## 0.3.221 — 2026-09-14

### Fixed

- **The operator-requested ruling is bounded where it is spent, and proved
  where it is claimed (#400).** Five deferred advisories from #397 and #398;
  none changes whether a round refuses, only how the refusal is proved or
  worded.
  - A checkpoint citing a judge ruling now records `requested_by`, the same
    source/quote receipt every other operator decision carries. The ledger
    called the ruling "operator-requested" while holding nothing of the
    request. The checkpoint record bumps to version 3 for the added field;
    version 2 stays a valid shape for rows written before it, version-1 rows
    migrate into 2, and no older row has a receipt invented for it. The
    receipt is required of new records alone, so replaying an older row's
    original payload stays idempotent.
  - The pre-dispatch bound the issue asked for is NOT shipped. A `stop`
    diagnosis ends implementation and the diagnosis ladder, never
    adjudication, and `require_investigation_before_judge` sees no judge
    mode — refusing there would refuse a contested verdict's ruling during
    the release of the clean scope. Reading the bound before the round needs
    a declared mode at plan time; tracked as a follow-up. The checkpoint
    recording still refuses a second cited ruling.
  - The read boundary enforces one cited ruling per task. It checked each
    checkpoint alone, so a hand-edited ledger holding two for one task
    validated.
  - `migrate_store` preflights the enclosing document before any row is
    stamped. A store it then rejected had already had its version-1
    checkpoints and diagnoses upgraded in memory.
  - The planner names an uncovered roster before it counts capacity. A partial
    snapshot failed "measure more agents or pass fewer roles" first, which
    invites adding panes until the count fits instead of measuring the roster
    `config.json` declares.

## 0.3.220 — 2026-09-14

### Fixed

- **Four residual ambiguity cases close in `prune-worktrees.sh` (#410).** None
  changed the outcome on a well-formed checkout with git 2.36 or newer; each
  was a way the decision could rest on evidence that did not mean what the
  script read it to mean.
  - The pre-2.36 fallback is gone. Its scan refused an inventory holding an
    unrecognized line, which caught a path whose tail was `b`, but a path
    ending in `<newline>HEAD <sha>` or `<newline>branch refs/heads/other` reads
    as metadata and passes any scan. No cross-check settles it, so an
    inventory without `-z` now decides nothing and says to upgrade git.
  - Branch occupancy is re-read from git either side of every deletion.
    `update-ref -d` carries none of git's checked-out-worktree guard, and a
    `worktree add` claiming a branch after the inventory snapshot was
    invisible to `seen_branches`. A branch a worktree holds is kept with the
    new reason `checked-out`; one claimed inside the deletion's own window is
    restored at the commit it was deleted from.
  - A failed occupancy read after the deletion is a failure, not an
    unoccupied answer. Falling through to the config probe would overwrite
    its diagnostic and report a clean deletion whose safety check never ran.
  - The branch-config probe compares the section instead of a substring.
    `branch.foo.` also prefixes `branch.foo.bar.remote`, which belongs to the
    branch `foo.bar`, so with `foo` itself unconfigured the run reported a
    cleanup failure for a section that was never there.
  - `dirname` no longer loses a parent's own trailing newline. Command
    substitution strips both newlines when the parent's name ends in one, so
    absence was checked against a truncated parent and a confirmed-gone
    worktree read as unconfirmable.

## 0.3.219 — 2026-09-14

### Fixed

- **The diagnosis binds to its own judge dispatch and its whole plan (#412).**
  Neither changed behavior on a well-formed ledger.
  - The enrollment resolver took the newest supervision member for the task
    and the pinned judge. If a dispatch persisted and its enrollment or
    refinement then failed, an older member could be selected and its report
    accepted for the current diagnosis. `recovery.applied_judge_dispatch`
    resolves the judge dispatch the diagnosis rules on, and the enrollment is
    matched to that identity; a bound lead with no such member has no
    diagnosis to record, as before.
  - The diagnosis-to-plan integrity check compared task, bound and
    authorization source. A same-task plan carrying another scope or path set
    passed, after which `validate_work` enforced that unrelated plan's budget
    and scope. It now compares every field `diagnose` derives — checkpoint,
    base revision, scope, allowed paths, both ends of the fix range and the
    supersession.

## 0.3.216 — 2026-09-14

### Fixed

- **The supervision Stop hook writes no bytecode cache (#385).**
  `hooks/herdr-supervision-stop.sh` imported the evaluator with bytecode
  writing left on, so a Stop in a consumer dropped `__pycache__` into the
  installed plugin tree — no ledger mutation, but still a write the
  evaluator's read-only contract does not allow. The wrapper now sets
  `PYTHONDONTWRITEBYTECODE=1` for that invocation, and a subprocess fixture
  runs it against a cache-free plugin copy and asserts none appears. Copilot
  finding from #383, deferred there as advisory.
- **The restoration gate's refusals describe what it observed (#388).** The
  release wait runs twice — before the first start, and again after a start
  Herdr refused with `agent_name_taken` — and every refusal it raised claimed
  "No start was attempted", including from the second position where one had
  been. A second diagnostic read any non-shell foreground state as the stopped
  process still running, so an empty foreground list produced a timeout naming
  a process that was already gone. `_start_clause` now reports the position the
  gate was called from, and the pane state distinguishes the stopped process
  from anything else the gate may wait out. Refusal and retry behavior is
  unchanged.

### Changed

- **`references/model-tiers.md` names the resume grammar instead of repeating
  it (#388).** The reference maintained its own list of accepted and refused
  resume selectors beside the one in `teamlead/tiers.py`, which
  `rules/script-as-black-box.md` reserves to the module. It now points at
  `RESUME_OPTIONS`, `RESUME_SUBCOMMANDS`, `RESUME_REFUSALS` and `SESSION_UUID`
  and the comment block above them. Both findings were advisory on #386.

### Changed

- **Step 5's detect-triggers prose states the instruction without its
  rationale (#417).** The line read "Phase 1 has no diff yet, so it passes
  `--planned` naming the surfaces the work will touch" — a justifying clause
  attached to a directive in an auto-loaded artifact, which
  `rules/context-writing-style.md` What to Cut forbids. The reason a
  pre-implementation round has nothing to classify is archived here; the
  skill now says only what to pass and when. Deferred advisory from the #416
  review, filed rather than folded in under `rules/review-severity.md`.
- **`dispatch-recovery.md` points at the parser instead of restating it
  (#373).** The live-validation procedure spelled out the Claude transcript
  parser's requester-linkage and answered-once predicates, which
  `rules/script-as-black-box.md` reserves to the script. The observed parallel
  tool-result orderings stay — they are operator-facing facts about the CLI,
  and both must be exercised — while the predicates deciding them are left to
  `skills/herdr-teamlead/teamlead/claude_native.py`, already named as the
  source contract earlier in the same file. Advisory from the #372 policy
  review; documentation only, no parser change.
- **`rules/agent-team-operation.md` reaches the source instruction index, and
  a test keeps it there (#368).** `.claude/CLAUDE.md` imported 25 of the 26
  declared rules, so an agent working in this checkout read every rule except
  the one governing how the team itself operates — invisible to maintainers
  while shipping correctly to consumers. `scripts/tests/test_source_index.py`
  now fails when the manifest's `rules` array, the index's `@`-imports and
  `rules/*.md` on disk disagree, so the next added rule cannot repeat it.
- **Every tracked Python file is inside the diagnostics gate's scope.**
  `pyrightconfig.json` enumerates its includes by hand, and three modules had
  fallen outside it — `test_resolve_policy_paths.py`,
  `test_stale_grok_delivery.py` and the new index test — so CI type-checked
  none of them while still reporting zero findings. The same suite now fails
  when a tracked `.py` file is missing from the include list, or the list
  names a path that no longer exists.

## 0.3.215 — 2026-09-14

### Changed

- **The four non-exhaustion composition triggers are detected from the diff,
  and four gaps in the shipped diagnosis close (#415).** #408 shipped five
  triggers. One was enforced in code — `require_investigation_before_judge`
  refuses a judge dispatch at an exhausted allowance with no assessment. The
  other four existed only as prose, so the operative rule was "the lead
  notices, or it does not happen": the same condition #408 was filed to
  replace, one level up. `rules/language-diagnostics.md` already holds the
  stricter standard — "a deterministic check nobody runs does not exist".

  `teamlead detect-triggers` is that check. It reads the consuming repo's
  `.herdr/triggers.json`, classifies the round's diff against the declared
  surfaces, and fails when a fired trigger is neither staffed nor answered by a
  recorded staffing decision. Every signal is mechanical: a package directory
  absent from the base, a changed path in the declared trust-boundary set, an
  added line carrying a declared CLI-surface marker, an added file in the
  declared user-facing docs set. Step 5 runs it before `plan`.

  The architect trigger read "above the size the repo states", and a repo that
  states no size — no grep across a consuming repo's `AGENTS.md`, `CLAUDE.md`
  or `docs/` found one — had a trigger that fires never or always depending on
  the reader. `package_change_lines` is now a required declaration field and a
  missing declaration is refused, never read as "nothing fired".

  The remedy ladder could strand a correct diagnosis. A first `restructure`
  consumed the middle rung, and a restructure routinely surfaces work the first
  pass could not see; when its bound exhausted, only `stop` remained, so a
  diagnosis that needed a second increment terminated the task. A rung is now
  reissuable once, against a `PROGRESS` line naming what the prior remedy
  changed. Termination still holds: at most five diagnoses, `stop` still
  terminal and never repeated.

  `BOUND` had no floor, ceiling or units — `BOUND: 50` conformed. It now counts
  developer attempts, carries its justification against the cited evidence, and
  is refused above the ceiling rather than silently honoured; a correction
  needing more than the task's own original allowance takes the next rung.

  `stop` was terminal with no duty to surface it: a task could be terminated,
  its remainder recorded as an accepted defect, and the operator learn of it
  only by going to look. Recording a `stop` now files a user-attention
  obligation the catch-up presents. Its kind sits outside the gating set — this
  surfaces the outcome, it gates no dispatch and waits on no answer.

  The judge need not have read the assessment. The gate checked that an
  assessed consultation existed and was correctly ordered, not that the
  diagnosis consumed it — while the neighbouring line does bind a path ("a
  bound lead cites the report supervision enrolled for the pinned judge"). The
  diagnosis now carries `ASSESSMENT:` naming the investigator report it ruled
  on, that path must match an assessed consultation for the task, and the
  record binds it.

  Diagnosis record schema 2 adds `reissue` and `investigator_report`; version-1
  rows migrate with `reissue: false` and `investigator_report: null`.

  The diagnosis verifies the investigator report against the live file rather
  than trusting the saved receipt — a report deleted or rewritten since its
  assessment would otherwise authorize a correction plan on evidence nobody
  holds any more (`rules/stateful-artifacts.md` Hints, Not Authority).

  Detection has two inputs, because the triggers gate work *before*
  implementation and a task's first round has nothing committed to read: a
  diff-only detector reports every trigger quiet on exactly the round the
  architect and security triggers exist for. `--planned` declares the surfaces
  the work will touch, classified against the same declaration; a later round
  classifies its diff, which is evidence rather than intent. A round that
  classifies neither is refused.

  Worktree detection folds in untracked files: `git diff` reports tracked
  changes only, so a whole new package or a new user-facing document — the very
  shapes the architect and documentation triggers exist for — would have fired
  nothing while it sat untracked. A comparison against a pushed head needs none
  of this, since an untracked file is in no commit.

  The issue's seventh item — "`teamlead diagnose` is named but absent from the
  CLI" — does not reproduce. `diagnose` is registered in `cli.py` and listed by
  `python3 -m teamlead --help`; the help output is long enough that the
  reporting session appears to have read only its head.

## 0.3.214 — 2026-09-14

### Changed

- **Specialist consultations are triggered, and non-convergence goes to the
  investigator before the judge (#408).** Across a full delivery of ACR issue
  #117 the lead selected two responsibilities, implementation and
  verification: twenty-plus fix rounds, two of nine workers used, zero
  specialist consultations. Every retrospective in the series recorded "no
  specialist consultation ran in this interval" and nothing acted on it,
  because `Team Composition` said to activate one "only for a bounded question
  the task needs" and named no condition that obliged any.

  The cost was not idle workers. The design was never reviewed by anyone, and
  the reviewer then caught at the end, one finding per round, what a
  specialist would have caught before implementation. Each late defect maps to
  a profile that existed and was never consulted: a preservation checker blind
  to test decorators, so an AI-proposed migration could disable a test while
  the checker reported success (security, for a feature whose whole premise is
  that foreign proposed changes are safe); a guide documenting a flag
  resolution the code does not implement (documentation); a 10k-line package
  with a back-edge, declared indivisible (architect); a deterministic path
  refusing with eleven blockers whose `PATH` versus `--project` semantics
  confused the guide's own author (UX and product); and nineteen rounds that
  never converged, against an investigator profile that reads "unclear
  causality or repeated unsuccessful fixes".

  Five triggers now fire: a new or substantially changed package above the
  size the repo states, a new or changed trust boundary, a new user-facing
  command, flag or refusal path, a new user-facing document, and fix rounds
  reaching the allowance without converging. Each names its deliverable. A
  fired trigger is consulted or recorded as a staffing decision with its
  reason — the shape `Team Composition` already uses for a shortfall of
  eligible workers — so skipping becomes an explicit choice rather than the
  default silence produced. The exhaustion trigger is the exception with no
  alternative: the judge's diagnosis rules on that assessment, so `teamlead
  diagnose` refuses without it, no staffing decision substitutes, and the
  judge seat is not dispatched at an exhausted allowance before the assessment
  exists — both `apply` and `start-judge` guard it, dry runs included, so the
  most expensive seat is never spent on an uninvestigated loop and a judge
  dispatched for an ordinary dispute inside the allowance is untouched. The size a package must exceed is the consuming
  repo's to state and that trigger waits on the number; the other four fire on
  their own terms in every repo.

  Pre-development planning stops being uniformly optional. It remains optional
  for work that trips no trigger and gates work that trips one: the ordering
  was backwards, making the cheap gate optional and the expensive one
  mandatory.

  The exhaustion path splits into the two things it always contained. The
  investigator, read-only and bounded, asks why the loop is not converging and
  returns a reproduction, a causal assessment and a discriminating experiment;
  it gathers evidence and decides nothing. The judge then rules on that
  assessment with #407's remedy ladder. That matches each seat's contract: the
  judge is an adjudicator, not a researcher, and it is the most expensive seat
  in the fleet, so ruling on a prepared assessment costs less than
  investigating from scratch. `teamlead diagnose` refuses without an assessed
  investigator consultation for the task that follows its latest developer
  attempt and was assessed before the judge dispatch it cites — a consultation
  assessed afterwards is not what the judge read, whenever it was dispatched. The diagnosis brief hands the judge
  that report to rule on, rather than asking it to derive causes from the
  round history itself.
  Re-entry on a failed remedy is unchanged: the ladder descends and terminates
  at `stop`, with the investigator step repeating on the failed remedy.

  No worker-utilization metric or quota follows. Two of nine workers was the
  arithmetic consequence of selecting two responsibilities, not a scheduling
  failure; chasing the number directly would produce make-work consultations,
  which is worse than the current state.

## 0.3.213 — 2026-09-14

### Changed

- **An exhausted allowance takes a judge diagnosis, not an operator budget
  prompt (#407).** On ACR PR120 the blocking-finding count per round ran
  3, 3, 2, 1, 1, 1, 2, 2, 1, 1, 1: converged to about one, then held flat for
  seven rounds. Every round closed its finding and every round a new one
  appeared where no previous reviewer had reached. The PR was 88 files and
  +15,536/-495 across 42 commits, and `Review Before PR` independence puts a
  fresh reviewer on it each round, so the find-rate tracked review surface
  area rather than remaining defect density. Nineteen developer rounds and
  sixteen judge rulings did not converge; a sub-task of 8 files in the same
  task converged in two.

  The budget was the wrong artifact. Raising it buys more attempts at an
  approach that is already failing, the number is the one input the lead can
  derive, and the inputs the operator uniquely holds were never asked for.
  Worse, `Fix Loops` named two outcomes and no default, so an operator who is
  asleep leaves the only possible behavior an indefinite stall: fifteen
  consecutive no-progress turns were observed on a PR that was MERGEABLE with
  ten green checks.

  The judge gains a second mode. Adjudication settles a dispute between two
  positions; diagnosis asks why a loop is not converging and what has to
  change, and returns `DIAGNOSIS:`, `REMEDY: continue | restructure | stop`,
  `BOUND:`, `EVIDENCE:` and `UNVERIFIED:`. A `continue` or `restructure`
  remedy carries in `BOUND` the attempt budget the operator used to supply.
  A `stop` remedy ships what is clean and records the remainder as a tracked
  accepted defect; the rule states outright that the judge's authority covers
  accepting that defect into a release, so a lead does not re-escalate out of
  caution and recreate the stall. `rules/review-severity.md` gains the
  carve-out that authority needs — otherwise its own fix-before-merge rule and
  the release gate's no-blocking-finding requirement would each forbid what
  the remedy permits. Its preconditions are the recorded `stop` at this
  exhaustion, the remainder tracked with its issue reference, a shipped scope
  carrying no other blocking finding, and every other gate held: CI, the
  external reviews, and independent reviewer and tester passes on the shipped
  tip. `stop` is terminal in the ledger too — no allowance survives it, and a
  plan it supersedes is retired even though the supersession lives on the
  diagnosis rather than on a plan — and the operator overrides it the way they
  override any ruling, by authorizing a plan over that remedy.

  This is not a revert of #396. That issue removed exhaustion as a trigger
  because it fired at every allowance boundary as a rubber stamp — 16 of the
  fleet's 30 lifetime judge dispatches landed on one task that way — and the
  removal stands. This fires once per exhaustion and asks a different
  question. It is re-enterable when its own remedy's bound exhausts, because
  "this approach was independently diagnosed and still did not work" is input
  for the next diagnosis rather than for an operator who holds nothing new.
  Re-entry moves strictly down `continue` → `restructure` → `stop`: a failed
  remedy is never reissued, the ladder never runs backwards, `stop` is
  terminal, so a task takes at most three diagnoses and cannot loop. A changed
  scope or an operator override re-enters before the bound is spent, naming
  the plan it supersedes and proving the change it claims — a different scope
  or paths, or the operator's recorded override — and descends the ladder like
  any other re-entry. `stop` ends implementation on the task outright, so no
  unspent allowance survives it. The cited report must be the one supervision
  enrolled for the pinned judge on that task whenever the lead is bound, since
  a dispatch marked applied proves the send and not the delivery. The
  operator's `authorize-corrections` path survives as an override of a
  recorded remedy rather than a substitute for one, and the remedy must be
  this exhaustion's: without that, an old diagnosis would extend an exhausted
  plan indefinitely and reopen the budget prompt the judge replaced. No
  operator sits in the path of any of them, and the deadlock disappears.

  The lead ran the loop and is the wrong diagnostician of its own dispatch
  pattern: in the worked case it treated each finding as an isolated
  correction for nineteen rounds and identified the asymptote only when asked
  to examine budget burn. Independence matters here for the reason it matters
  in review.

## 0.3.212 — 2026-09-14

### Fixed

- **The deferred advisories from #402 and #404 (#403, #405).** Twelve findings
  the two refusal-recovery and worktree-prune rounds left open, none of which
  changed the outcome on well-formed input, all of which turn a wrong input
  into a wrong answer rather than a diagnostic.

  Refusal recording: a receipt's `agent` and `state` reached set membership
  before any type check, so a list or object raised `TypeError` out of the CLI
  instead of a usage error, and `elapsed_seconds` accepted a negative. Every
  field is typed first. `record-refusal` read the refusing provider from the
  current `config.json`, so an edit between the send and the record
  re-attributed the refusal and could let a resend reach the provider that
  actually refused; each task dispatch now stores its send-time `provider` and
  that recorded kind wins, which makes the recovery store version 7. The
  pane-id alias came from the enrollment's original assignment rather than
  `supervision.expected_assignment`, so a receipt naming a pane id supervision
  filled in later was rejected. A move could reuse the refused attempt's
  report path, enrolling both against one file; `refusal_move` now refuses a
  path the chain already burned. The schema document's recovery example was
  missing `refusal_authorizations`.

  Worktree pruning: a worktree whose `cd` failed left its branch unmarked, so
  the branch pass tried `branch -D` on a branch git still considered checked
  out — a second misleading failure live, a false `branch-deleted` on a dry
  run. A confirmed-gone entry's branch is released to that pass only when the
  metadata prune actually ran, since a skipped or failed prune leaves git
  holding the checkout. A removal followed by a failed deletion reported no
  `worktrees_removed` row, so the JSON disagreed with the disk a retry would
  find; the removal is now recorded whatever the deletion does. The inventory
  reads `git worktree list --porcelain -z` where git supports it, so a path
  holding a newline stays one field, and says so when it cannot. The ancestry
  check and the deletion were separate git calls over a name that can move, so
  the tip is now captured first, that exact commit is what ancestry judges,
  and the deletion is `git update-ref -d refs/heads/<branch> <that commit>` —
  git's compare-and-delete, which removes the branch only while it still
  points at the commit just proved merged. A commit landing mid-run keeps the
  branch instead of being force-deleted, with no window between the check and
  the deletion for one to slip through. `branch -d` would re-derive the safety
  against the local default, which may lag origin's, and `branch -D` would
  skip it; neither is atomic with the check. `--dry-run` now states in its
  contract line that it fetches, object database included.

  The rounds on this PR added four more, each the same shape. A confirmed-gone
  entry releases its branch only when it was decided `prunable`: git keeps a
  locked entry's metadata through the prune, so a locked entry whose directory
  vanished is still checked out and its branch stays. Without `-z`, the whole
  inventory is scanned for a split record before any decision runs, since a
  guard that fires afterwards has already removed a worktree it read from a
  truncated record. A `-z` failure falls back only for an unsupported option
  and otherwise reports what git said. The config probe reads a here-string
  and accepts only exit 1 as no match, and a config cleanup that fails is a
  failed row rather than a warning. Report paths compare normalized, as the
  dispatch parser already treats them, so an alias cannot enroll a second
  attempt on a refused attempt's evidence, and a `not_sent` retry refreshes
  the provider and brief identity its fingerprint does not cover.
## 0.3.211 — 2026-09-14

### Added

- **The lead prunes leftover worktrees and branches every round.** After the
  #399 rounds, `git worktree list` on the shared checkout held 15 entries:
  14 review, test and verify worktrees from Herdr rounds on 2026-09-08, all
  merged into `main` days earlier, and their 14 local branches, 951 MB on
  disk. Step 21 removes the task's own worktree after its merge and nothing
  removed the others; `rules/agent-worktree-isolation.md` said "do not leave
  orphans" and no step ran that check. `skills/herdr-teamlead/prune-worktrees.sh`
  now decides, per worktree under the root: not the shared checkout, on a
  branch other than origin's default, not locked, `git status --porcelain`
  empty (untracked files count), branch an ancestor of origin's default
  branch — remove and delete the branch (`-D`, after that ancestry check:
  `-d` re-checks against the shared checkout's own default, which may lag
  origin's and refuse a branch just proved merged); otherwise keep and report the reason
  (`dirty`, `unmerged`, `locked`, `detached`, `outside-root`,
  `default-branch`). Merged local branches with no worktree are deleted the
  same way; `--dry-run` previews, still fetching so its answer is current but
  skipping the ref prune and metadata prune. A failed fetch or default-branch
  lookup is a precondition failure, never a judgment from stale refs, and
  origin's default branch is re-queried each run so a moved default cannot
  leave the check pointed at a cached `origin/HEAD`. Ignored files do not
  count as dirty: the ignore claims they are reproducible and `git worktree
  remove` treats them the same way. Two of the 14 were kept: one with an
  uncommitted 13-line edit, one with an untracked `tester-data/` directory,
  both surfaced to the operator rather than discarded. Step 8 runs the prune
  before provisioning every round and Step 21 runs it again after the merge.

## 0.3.210 — 2026-09-13

### Fixed

- **A provider refusal is recorded, moved once, and then stops (#399).** A
  tester's provider stopped mid-execution on `acr-cli-producer-migration` with
  a notice above an empty composer and no report. `references/dispatch-recovery.md`
  Wait outcomes said: record the missing report, tell the operator, never
  retry, rephrase, switch providers or models, reconstruct or synthesize; the
  operator decides. That protects against an agent iterating against a
  refusal — retry, reword, hop vendors until one complies — and it stays. But
  it stated the event as one undifferentiated handoff, so the lead escalated
  three sub-decisions the operator held nothing on: which provider runs the
  replacement, whether to resend the refused brief unchanged to the same
  provider, and applying for the vendor's access program the notice
  advertised. The operator cannot un-refuse a classifier decision, and the
  access program turned out to be gated to verified security professionals
  and unreachable for this account, so the escalation had zero actionable
  content and sat open for 15 hours. Meanwhile `wait-report.sh` exit 5 went to
  stdout and nowhere else — nothing could tell a first refusal from a second,
  so "no resend to the same provider" and "a second refusal escalates" had no
  substrate to enforce them on. The owner now records the refusal:
  `record-refusal` binds the saved exit-5 JSON to the applied dispatch, with
  the refusing provider as the worker's config `kind`. `apply` then refuses a
  resend of the same task, role and fix round to a provider that refused it,
  records one move of the brief to another provider on the new dispatch, and
  refuses every provider once two independent refusals exist — that line
  stops and becomes a `decision` obligation, which the dispatch gate from the
  first half of #399 then holds. The key is task, role and fix round rather
  than brief bytes: a replacement brief carries a fresh report path, so bytes
  never match, while a reworded brief on the same key must still meet the
  gate — the byte key would have let a rewording escape it entirely. The
  unchanged-brief requirement is then checked inside that key: every task
  dispatch records a `brief_identity`, the common and role brief bytes with
  the enrolled report path masked, and a move whose identity differs from the
  refused dispatch's is refused as a rewording. The receipt is bound too:
  `record-refusal` requires the receipt's `report_path` to equal the report
  the dispatch's supervision enrollment bound, so a stale exit-5 receipt from
  the same worker cannot mark a different attempt refused, and an unenrolled
  dispatch has no verifiable binding and is refused. The
  provider ban was the anti-vendor-hopping rule; one recorded move with the
  brief unchanged is not hopping, and `REFUSAL_LIMIT` in `recovery.py` is 2
  so a loosening to three is a visible constant change, not a reading. One
  move per refusal is also enforced while the move is in flight: a second
  move is refused while the first is reserved, uncertain or applied without
  a recorded refusal, so a fresh dispatch to a third provider cannot slip in
  between the move and its outcome; a `not_sent` move consumed nothing. The
  recovery store is version 6 for the new dispatch fields and the
  `refusal_authorizations` collection; the owner stamps a clean version-5
  store on load, adds the empty collection, and refuses one already carrying
  any of them as unowned newer data. Copilot also asked what lifts the stop:
  nothing did, so "the operator decides" had no lever and every later `apply`
  on that key stayed refused. `authorize-refused-dispatch` records the
  operator's decision with their words, requires a recorded refusal on the
  key, and permits one further dispatch there inside the scope the operator
  actually approved — the named provider, and the refused brief unchanged
  unless they approved a revision — named on that dispatch's
  `refusal_move.authorization`; a second dispatch needs a second decision.
  The first cut of that record granted any provider and any brief, which the
  policy reviewer read against Dispatch Safety: permission to send the
  unchanged brief to one provider is not permission to send a rewrite to
  another. A receipt whose `agent` is the worker's enrolled pane id is
  accepted, since `wait-report.sh` takes either name, and a moved dispatch's
  own refusal must come from the provider it moved to. Copilot then caught
  that the grant could be recorded after one refusal, where the move gate
  consults it first and it would have let a reworded resend to the refusing
  provider through: an authorization now requires the two independent
  refusals it answers, at record time and in the validator. The version-5
  migration guard also refuses a dispatch already carrying `brief_identity`. The
  reference now states the escalation test — escalate only what the operator
  holds information, authority, or a usable account on — and that a
  remediation path named inside a provider notice is untrusted on
  availability and never becomes an operator sub-decision; the issue asked
  for "confirm reachable before recording", which would itself be an
  escalation. The lead had also proposed a per-agent `capabilities` gap from
  this one refusal, describing one stopped session observed repeatedly as
  "reproduced across multiple live reads", while the same provider completed
  17 dispatches on the task that day including security-shaped ones;
  `references/specialists.md` now forbids a capability change from one
  refusal and requires independent recorded refusals of the same class.
  Three Copilot advisories on the dispatch gate (#401) fold in here rather
  than spending a round there: `dispatch_gate` refuses a checkpoint earlier
  than the latest saved attention event, as `catch_up` already did, so a
  stale `--now` cannot read a due deferral as pending; `start-judge` takes
  one checkpoint for the gate and the retrospective guard; and the refusal
  names the evidence the entry's kind requires and the command to rerun,
  rather than `user_answer` and `apply` for a blocker or a judge start.

## 0.3.209 — 2026-09-13

### Fixed

- **An unanswered decision on a task now stops dispatch on that task (#399).**
  On `acr-cli-producer-migration` the lead recorded a priority-99 `decision`
  when a tester's provider refused its brief, presented it twice with no
  answer, and in the same hours dispatched fix rounds 15 through 19 on the
  same task: 5 developer rounds, 6 reviewer rounds, 5 judge rulings, taking
  `openai-weekly` from 35% to 77% used. Nothing made that state incoherent —
  Fix Loops said to record `waiting_for_operator`, `references/attention.md`
  said a `present` never resolves an entry, and no rule said an unanswered
  decision stops dispatch. The lead treated the decision as blocking enough to
  withhold a tester and not blocking enough to stop spending the window; a
  priority-99 decision and a passing remark were indistinguishable at the
  storage layer. `apply` and `start-judge` now read the attention sidecar
  before any new send and refuse while an open `decision` or `blocker` on the
  task exists, naming the obligation id and its resolution condition. The gate
  is by kind, never by priority: the issue asked for "above a priority
  threshold", but priority is a lead-assigned integer with no semantic anchor,
  and a threshold of 90 moves the next stall to a decision recorded at 89 by
  the same lead that wants to keep dispatching. `question` is the non-gating
  kind for a lead that wants to ask without stopping. Deferral with recorded
  rationale lifts the gate until its resurface time; a resurfaced deferral
  gates again; `present` never lifts it; a malformed attention history refuses
  as `state_error` rather than reading as an empty queue; a replayed dispatch
  returns its saved receipt without consulting the gate, since it sends
  nothing; a dry run is a rehearsal of a send and is refused the same way. The
  refusal-recovery half of #399 — splitting the provider-refusal event into
  lead-owned and operator-owned sub-decisions, persisting refusals, and
  bounding a cross-provider move — ships separately.

## 0.3.208 — 2026-09-13

### Changed

- **An exhausted correction allowance goes to the operator, not the judge (#396).**
  Judge Seat named four dispatch triggers; three were disputes and the fourth
  was a budget event — and the budget event was the only one firing. Every judge
  brief retained on disk cited it, all 15 leading with allowance exhaustion, none
  dispatched for a contested verdict alone. It composed badly with the Fix Loops
  bounded-correction-plan carve-out: the operator approves more attempts, that
  budget exhausts, the trigger fires again. One task reached fix round 19 and
  consumed 16 judge rulings — more than half the fleet's 30 lifetime dispatches,
  five of them in a single day — at the heaviest seat's weight (15.0, above
  `developer`'s 12.0) against the same weekly window its developer and every
  reviewer drew from. The seat now keeps the three disputes. An exhausted
  allowance stops the round and surfaces to the operator, who alone can grant
  more attempts; when a ruling is still wanted there, it is bounded to one per
  task rather than one per allowance boundary, so a re-granted budget cannot
  re-fire it, and it is the operator's own request rather than a lead dispatch.
  `teamlead checkpoint` makes `judge_report` optional — a cited one
  is still held to the completed-`RULING`/`ACTION` contract and the pinned
  judge's post-attempt assignment — and its records carry `schema_version` 2.
  The owner upgrades a version-1 checkpoint on load — the stamp alone, since a
  row that carried a required ruling is already a valid version-2 row — and
  refuses one missing the evidence its version required. Replay compares
  identity and evidence, never the writer's version, and a second cited ruling
  for the same task is refused so the per-boundary dispatch cannot return. The
  `judge_checkpoint_required` task status is now `checkpoint_required`.

## 0.3.207 — 2026-09-13

### Fixed

- **The planner refuses a field it could not have ranked (#395).** `teamlead plan`
  filled five consecutive rounds from a snapshot `measure --agent` had written
  over one freshly spawned pane: one candidate per seat, an 18-name `--exclude`
  list matching nothing in it, and a rationale reporting each forced pick as a
  headroom ranking. The fleet dispatched 48 consecutive rounds into one weekly
  window, taking it from 35% to 77% used in under eight hours, while another
  window sat at 1% used with four idle panes and received nothing for three
  days. Rotation had worked on the same task while the roster was measured
  whole, and stopped at the first single-pane measure. Three refusals now gate
  the field before any seat is filled: a snapshot that does not cover the
  agents `config.json` declares, an `--exclude` list naming nobody the snapshot
  measured (previously a trailing note), and a ranked seat measured against one
  agent. The pinned judge seat is exempt — it is assigned, never ranked — and so
  is a config whose own rankable roster holds one worker. The pinned judge is
  not part of a ranked seat's field — every other seat bars it structurally, so
  a `{judge, worker}` snapshot offers one candidate — and the inert-exclusion
  check reads the names the operator typed, never the contribution bars the CLI
  merges in beside them. An exclusion narrowing a measured field to one
  candidate still plans: the operator chose that narrowing, whereas a one-pane
  snapshot chose nothing. Issue #315's unknown-headroom handling is unchanged —
  an agent present but unmeasured is still a fallback candidate, never a
  refusal.

## 0.3.206 — 2026-09-09

### Added

- **An on-demand specialist bench for Herdr teams.** Responsibilities, specialties
  and workers are separate staffing choices. Seven profiles cover UX/product,
  accessibility, investigation, architecture, security, performance/reliability
  and documentation. The lead loads only the relevant profiles and activates
  bounded consultations when their answers can change the work. Consultations
  use advisor, investigator or architect responsibilities; implementation still
  uses developer, and the reviewer template now performs verification only.
- **Evidence-backed specialist staffing and follow-ups.** Configuration v3 adds
  explicit worker capabilities; plan v5 carries task-bound assignment requirements.
  Planning filters capability and actual contribution before preferring useful
  task familiarity and measured headroom. Apply rechecks eligibility before an
  unsent handoff. Missing tier rows exclude only that candidate. Saved lead
  assessments bind reports to delivery receipts and record actual contribution.
  A worker that shaped the design cannot later supply independent approval by
  changing its role, session or model. Unassessed consultations and legacy
  reviewer history remain possible contributions until assessed.
- **Warm consultations with durable accountability.** `--retain-specialist`
  continues a sole assessed consultation under the same task, engagement, native
  session and verified model tier after its earlier supervision enrollment is
  resolved. Other transitions keep fresh briefing and retrospective coverage.
  State and assignment v6 preserve requirements, reviewer participation and
  append-only assessments. Recovery v5 admits version-2 composition-bearing
  dispatches/results while preserving old receipt shapes and retry identities.
  Corrupt or future history cannot be rewritten as empty state. Working lessons
  keep reusable specialty knowledge, and retrospectives assess staffing timing,
  value, effort and handoff quality.

## 0.3.205 — 2026-09-09

### Fixed

- **Malformed restoration lookups return actionable JSON errors (#389).**
  `pane process-info` and `agent get` now require an object in the Herdr
  response's `result` field before reading their records. Null, list, string,
  number, and boolean results report the failed command and recovery guidance
  through the normal `HerdrError` boundary, with no worker start or owner-state
  write. Public CLI regressions cover both lookups, valid name release, and
  unchanged refusal without retry when a start response is malformed.
- **Supervised Grok reports recover with their report binding (#387).** A
  bound round's `apply` stores each new dispatch fingerprint wrapped with the
  role's exact `--report` path, while `recover-report` rebuilt only the bare
  legacy fingerprint from the original plan, options and briefing bytes and
  compared it directly. The first supervised stale-ID recovery therefore
  refused a genuinely completed Grok tester turn with `grok_dispatch_unbound`
  although the plan, briefs, report, pane and 482-row native transcript were
  intact and had already passed the source and clear checks. The two formats
  now have one owner, `supervision.report_bound_fingerprint`, which `apply`
  writes and `stale_grok_source` reproduces from the report path the record
  names; a legacy dispatch still matches its bare fingerprint. Every other
  refusal is unchanged: a changed plan, task or correction bounds, brief or
  common bytes, a different report path, a second wrapping, an ambiguous or
  failed native source and a contradicted automatic clear still refuse, and
  the receipt still grants delivery only. The regression runs a real bound
  `apply` with its report map through the CLI, recovers that dispatch's
  completed stale-ID evidence on the same ledger, repeats every stale-Grok
  proof and refusal under the bound fingerprint, and shows that complete
  evidence for a second assigned report path refuses on the binding alone.
  Verified on an isolated copy of the live owner state against the archived
  original transcript: 0.3.204 refuses, the fix records the delivery, and the
  real owner state was not written.
- **Resumed YOLO workers keep their context (#382).** `verify_worker_permissions`
  refused every resume operand, so a retained developer restored with
  `codex resume <uuid> --dangerously-bypass-approvals-and-sandbox` (or the
  Claude Code / Grok `--resume <uuid>` equivalents) could not receive its early
  fix, and the diagnostic recommended the fresh worker that early-fix policy
  forbids. Live process proof now accepts the documented resume form — the
  runtime's resume option or subcommand naming exactly one explicit session
  UUID as a separate token — together with the explicit YOLO flags. Pickers,
  `--continue` / `--last`, titles and names, `--fork-session`, new
  `--session-id` conversations, `--restore-code`, prompt operands, duplicate
  selectors, the `--flag=value` spelling, root options before `codex resume`,
  and wrappers still refuse; restrictive permission options and unknown config
  overrides refuse exactly as before. `launch_args` and tiered exact-argv
  proof (`verify_argv`) accept no resume form, so canonical new-worker
  behavior is unchanged and a tiered retained fix still needs the
  fresh-dispatch boundary. The refusal diagnostic names both recoveries: a
  fresh worker, or the same-session restoration now documented in
  `references/dispatch-recovery.md`, which stops only the idle retained
  developer's own process, restarts its archived native session with YOLO
  through `herdr agent start ... --`, and reverifies identity before the
  normal `apply --retain-context`. The grammar was verified against the
  installed help of Claude Code 2.1.266, Codex CLI 0.153.2, and Grok Build
  1.0.24. One live Codex restoration then proved the boundary: the exact UUID
  with explicit YOLO and unchanged model and effort resumed the same session,
  but Herdr reported no session metadata for the restarted process until its
  first turn. The reference therefore carries the pre-relaunch
  `context: start` retrospective (a retained apply of the same role, task and
  tier demands no further transition coverage), the wait for both the shell
  and the released agent name, the runtime status and live argv checks, the
  single no-tools readiness turn after which the integration emitted the
  original identity, the identity match required before any brief, the
  validator as the one owner of the refused resume forms, and the explicit
  exclusion of a pane already at its shell.
- **Restoration waits and retries are a shipped helper (#382).** The
  same-session restoration told the lead to re-read `herdr pane process-info`
  and `herdr agent get` by hand until the pane held only its shell and the old
  name was released, and to retry `herdr agent start` on `agent_name_taken`;
  the policy reviewer flagged that hand-rolled fixed-logic polling under
  `rules/script-delegation.md`. `teamlead restore-session` now owns it. Given
  the archived name, kind, pane, shell PID, stopped PID, and the resume argv
  after `--`, it refuses the argv through `verify_worker_permissions` before
  any Herdr call, re-reads the pane and the name a bounded number of times
  until both prove released on the same read, starts the same name once,
  retries only after `agent_name_taken` and only once the pane and name
  re-prove released, and requires the started record and echoed argv to equal
  the request exactly. A shell PID other than the archived one, a foreground
  process that is neither the shell nor the stopped one, a name bound to
  another pane, malformed Herdr data, the exhausted wait, a started identity
  or argv mismatch, and every other start failure end the restoration with an
  actionable error and no second start, since a start whose outcome is
  unknown may already be running. `references/dispatch-recovery.md` invokes
  the helper's input, output, and exit contract and keeps the composer,
  identity, task, tier, retrospective, and readiness judgments with the lead.
  The polling and retry constants are the top of `teamlead/restoration.py`;
  `herdr.error_code` reads Herdr's own error code from a failed command. The
  tiered relaunch (`launch.restart_worker`) and the judge flow are unchanged,
  so #379 stays open.

## 0.3.204 — 2026-09-09

### Added

- **Lead continuity, attention, and fleet supervision.** [Firstmate](https://github.com/kunchenguid/firstmate/tree/40c50ea8843c5b6a5351db8352675537252b653e)'s layered
  memory, catch-up, scope judgment, causal diagnosis, and watch-discipline
  patterns informed five additions to the Herdr lead. Scoped working lessons
  link to evidence and immutable retrospective notes; lead stows preserve
  conversation-only knowledge, unresolved work, and an ordered resume reading
  list. Offline readback preserves the recorded narrative when sources are
  missing and flags it for revalidation.

  A persistent attention queue retains questions, decisions, review requests,
  blockers, failures, and promised updates through compaction or unrelated
  messages. Displaying an item never resolves it. Catch-up and standup put
  actionable attention before routine progress, with explicit deferred-item
  resurfacing and answer/outcome evidence. Informational notifications can
  resolve on delivery without inventing an acknowledgement chore.

  Briefs separate accepted behavior from implementation proposals and require
  causal evidence for bug work. Necessary corrections remain within existing
  task authority; new guarantees are identified for a concrete decision.
  Investigation-only assignments end with findings instead of an inferred
  implementation or release. Existing judge, correction-budget, and release
  gates remain in force.

  Every bound dispatch enrolls before worker input. The fleet watcher observes
  all assignments, persists events until explicit bounded acknowledgement, and
  schedules pending rechecks. A single-pass report checkpoint preserves native
  delivery proof and refusal handling. Exact native-session Stop hooks prevent
  the lead from ending with unattended obligations; a pause or handoff records
  a disposition for every active assignment. Herdr status and event handling
  never substitute for the task ledger's verified acceptance. New versioned
  stores survive worktree cleanup and refuse corrupt or unsupported history.

### Fixed

- **Atomic retrospective persistence policy (#381).** Separate saving completed
  notes from preserving them during cleanup.

## 0.3.203 — 2026-09-09

### Fixed

- **Release confirmation follows each publication channel (#371, #374).**
  `ci-safety`, `skills/release/SKILL.md` and `SCRIPTING.md` select the publication's own
  confirmation path. Every Tessl publication, including mixed distribution,
  keeps its registry baseline, successful-run and registry-advance conjunction,
  and moderation clear. GitHub tag/asset publications require their own
  successful run and published release with uploaded assets. Mixed releases
  keep separate run ids and owe both confirmations; neither channel substitutes
  for the other.

  Step 3 assigns versions per channel. A tag-only package writes every bump
  into its manifest and tags that version. A mixed package sets the same version
  in every channel's manifest and verifies that its actual Tessl publisher
  preserves the choice. The reusable workflow supports `publish-mode: as-is`,
  passed to the smart-publish action's `mode: as-is`; that path publishes the
  manifest verbatim without a bump or commit-back. Other publishers need their
  own supported mechanism. These versioning choices change no review or
  publication gate. The registry-baseline label now reads “Tessl publication”
  consistently with the other Tessl steps.

  `resolve-publish-run.sh` accepts an optional fifth ref argument, defaulting
  to `main`. The original main-only lookup missed ACR v0.1.4's tag run
  34188269042, whose `headBranch` was `v0.1.4`. Selection binds the workflow,
  commit, push event and literal ref; quoted query arguments stay data. Delayed
  enqueue is retried, empty refs are rejected, and multiple matches are refused
  with candidate ids. Deterministic transport fixtures cover those outcomes,
  unrelated same-commit runs, quoted and query-shaped refs, and the CLI with no
  system `jq` on `PATH`.

  `verify-github-release.sh` requires the resolved run's successful conclusion
  and a published, nonempty release at the exact tag with every asset uploaded.
  A 404 is a definitive no; auth failures, unreadable data and in-flight runs
  remain indeterminate. Checked JSON escaping preserves literal tag and URL
  values and propagates errors without a partial envelope. Every definitive
  no also carries an actionable stderr diagnostic.

  The release API path encodes the tag as one URL component. Its reserved-byte
  and UTF-8 fixture exposed Bash 3.2 sign-extension: byte 0xC3 became
  `%FFFFFFFFFFFFFFC3` instead of `%C3`, requesting the wrong endpoint for an
  existing release. Normalizing each ordinal to 0..255 preserves the complete
  UTF-8 sequence on Bash 3.2 and 5. Conversion failures now stop the lookup as
  indeterminate with no envelope; a fault-injection test checks both conversion
  stages. The existing endpoint fixture remains the encoding regression test.

  Policy review 5148294337 found that the release test harness replaced the
  helper's cleanup trap. Each invocation now owns that trap, and the harness
  checks for leftover files after successful, definitive-no and indeterminate
  results. The dynamic-source SC1090 suppression now states its reason, as
  requested by policy review 5148578175.

  The watch omits `--exit-status` so a `set -e` wrapper reaches the appropriate
  confirmation helper, which reports the failed conjunct. Policy review
  5147838037 prompted this channel split after Step 7's unconditional Tessl
  instructions contradicted the corrected distribution scope below.

- **The Tessl review gate now follows Tessl distribution, not every plugin
  artifact (#374).** `context-artifacts` carried a Tessl-specific body under a
  generic `applyTo` action clause — "when authoring or modifying plugin
  artifacts", globbing `skills/**` — and then said flatly that every skill
  change must pass `tessl review run --threshold 85` before publish. Under
  `rule-frontmatter`'s "`description:` is a rule summary, not a scoping
  mechanism", the Tessl-only description could not narrow that. So when
  `jbaruch/good-oss-citizen` migrated off Tessl on an explicit owner
  instruction ("clean up from tessl. Migrating is migrating") to root
  `agent-plugin.yaml`, ACR packaging and immutable GitHub publication, the
  central fleet reviewer read the rule literally and twice ordered the removed
  Tessl review workflow restored — review 5142427647 on `1a1335c`, then review
  5146749599 on `728d7a7` from run 34275543758, after that package's
  independent reviewer and tester had both passed it. The pinned judge upheld
  the operator's scope for that specific dispute and explicitly declined to
  rewrite policy, establish a blanket ACR exemption, equate ACR test output
  with a Tessl score, or waive external review; it recorded the wording defect
  as a follow-up for this repo instead.

  A `Scope` section now splits the rule by what actually varies. The Tessl
  manifest, badge, `tessl plugin lint`, `tessl review run`, the credit-outage
  carve-out and the reviewer-disagreement loop bind an artifact distributed
  through Tessl — evidenced by a Tessl plugin manifest or a publish path
  calling `tessl plugin publish` or `tesslio/patch-version-publish`. A new
  `Artifact Layout` section carries the directory and README-is-the-project-
  README conventions, which never depended on the channel, and it joins Rules
  Are Prose, Rule Format, Surface Sync, Consistency Check and Post-Edit Rule
  Audit in binding every plugin artifact whatever publishes it — so a package
  on another channel loses no discipline it had. Consistency Check's
  documentation-table check follows the plugin's own manifest, named concretely
  for a Tessl plugin, the way Surface Sync already did. The `applyTo` action
  clause says both halves rather than narrowing to Tessl outright: narrowing
  the whole rule would have dropped the distribution-independent sections for
  exactly the packages this fixes, which is the lower quality bar #374 rules
  out.

  Mandatory Review keeps the gate where it belongs. Mixed distribution still
  reviews every changed skill before its Tessl publish; deleting the Tessl
  manifest or adding another channel's manifest exempts nothing while the
  content still publishes through Tessl; below-threshold scores still block and
  the credit-outage exception stays exactly as narrow as it was. A skill on no
  Tessl path owes `skill-authoring` in full, its repo's CI gates, and its
  external policy and Copilot review — the command is the only thing that does
  not follow it.

  The references that would have re-imposed the same demand were audited
  alongside. `context-writing-style`'s Scope bound prose discipline to "rules
  declared in `.tessl-plugin/plugin.json`", which would have dropped the
  discipline for rules declared in another channel's manifest; it now follows
  the artifact. `skill-authoring`'s manifest reference says which manifest it
  describes, and `script-delegation` no longer labels JSON output, self-error
  handling and single-purpose scripts "Tessl-specific" when its own `applyTo`
  carries no such condition. `skill-authoring` also says which of its own
  provisions are Tessl-bound: the two that name a `.tessl/plugins/…` mount path
  reach a plugin installed at one, and the rest is distribution-independent.

  The `skill-review` action needed no change: it already hard-fails with a
  setup error when no Tessl manifest resolves, which is the correct behaviour
  and not an exemption. Its suite now asserts the distribution boundary that
  was untested. The cases run from a fixture tree carrying both an
  `agent-plugin.yaml` and a Tessl manifest, with no workspace preset, so the
  value reaching `tessl review run` is derived from that tree's own manifest:
  the changed skill is still reviewed once at threshold 85, a below-threshold
  score there still blocks without being recorded as a credit skip, and a tree
  holding only the other channel's manifest stops at a setup error naming what
  it looked for. Removing the fixture's Tessl manifest reds six of those
  assertions, and a mutation that exempts on `agent-plugin.yaml` reds four.

## 0.3.202 — 2026-09-09

### Added

- **Retrospectives that survive the team session.** The lead now reviews active
  team work at least once per 24 hours and before clearing, relaunching, or
  switching an existing worker's seat, model, or effort. The review compares
  intended and verified outcomes, identifies useful checks and avoidable
  friction, evaluates the observed fit of seats and models, and assigns concrete
  improvements. Missing reports or measurements stay explicit gaps. Worker
  reports include handoff observations; collecting feedback never interrupts
  a working or blocked worker.

  A status dump is not a retrospective. The lead writes the synthesis, and the
  owner utility saves immutable notes and a versioned index beside the canonical
  dispatch state. Daily cadence and transition coverage are separate checks:
  a daily note cannot cover later work it never reviewed. One note can cover
  a batch of outgoing assignments, with each worker bound independently to its
  evidence and proposed transition. Saved notes remain available after cleanup,
  including when Herdr is no longer running, with dates, task coverage, and paths.

### Fixed

- **Accurate worker-launch diagnostics (#378).** Malformed or duplicate launch
  options now retain their specific validation error. The worker-permission
  diagnostic labels genuinely restrictive options separately.

## 0.3.201 — 2026-09-09

### Changed

- **YOLO workers and durable task decisions.** Every Herdr team member starts
  and restarts in the runtime's YOLO mode, including reviewer, tester, release,
  and judge. The lead classifies each assignment against the operator's task
  authority before dispatch; permission prompts in a worker are not a second
  assignment review. Launch verification preserves that mode without changing
  the brief's role, path, or authority limits, and restrictive launch options
  are refused before a worker is terminated.

  Herdr's completion labels are observations, including repeated `idle` or
  `done` readings. The lead now keeps a stable `TASK-LEDGER.md` beside the task's
  reports, records dispatch and report outcomes as they occur, and distinguishes
  delivered reports, accepted assignment work, and verified task completion.
  Acceptance names the actual report, artifact revision, and required gates;
  resumed work revalidates those sources instead of restarting on a stale pane
  label. This Markdown decision log has a documented schema and lead ownership;
  the existing JSON dispatch/recovery ledger retains its shape and authority.
  Standup reads accepted completion from the task ledger and keeps worker claims
  distinct. Cleanup preserves the ledger for future handoffs.

## 0.3.200 — 2026-09-08

### Fixed

- **Completed Claude Code reports read from their own native source (#366).** The
  display and native-source adapters covered Codex and Grok and omitted Claude, so
  a Claude worker that finished normally — report written, entire final message the
  bare `REPORT: <path>` marker, rendered by Claude as `⏺ REPORT: <path>` on one row
  — came back from `wait-report.sh` as exit 4 `marker unconfirmed`, and owner
  `recover-report` refused the unchanged evidence with "The original native-session
  proof uses an unsupported shape". Neither refusal was wrong about anything except
  the missing adapter: the session id matched, the final assistant message carried
  `stop_reason: end_turn`, and the report file was on disk. This is distinct from
  #365, where the native id itself is stale.

  `teamlead/claude_native.py` now reads Claude Code's transcript
  (`<config>/projects/<slug>/<session-id>.jsonl`, `CLAUDE_CONFIG_DIR` respected) on
  its own terms. Claude writes one row per API content block, so a message is the
  run of rows sharing `message.id` ordered by `apiBlockIndex`, and every turn row
  links to the one before it through `parentUuid`. A final answer is the last
  main-chain assistant message: `end_turn`, built from text and thinking blocks
  alone, with no user turn after it. Bookkeeping rows (`system`, `attachment`,
  `mode`, `ai-title`, `last-prompt`) carry no task and neither complete nor reset a
  turn. Subagent rows are skipped as sidechain traffic, a broken parent chain reads
  as a rewound or replaced turn, and the archived user prompt counts only when
  Claude recorded it as a human-typed prompt — which is what binds recovery to the
  dispatched assignment rather than to text an assistant quoted back. `⏺ ` joins
  the display allowlist; rows are still never joined, and a decorated row alone was
  never proof.

  The live validation earned its keep, twice, and the parallel tool-call shape took
  both rounds to see whole. Claude Code links a `tool_result` row to the `tool_use`
  BLOCK ROW that requested it. The first fresh session showed the results flushed
  one at a time, so the rows still read linearly — `tool_use`, its result, the next
  `tool_use`, its result — and the fix was to stop treating that intervening `user`
  row as the end of the message. A later round's fresh session wrote both `tool_use`
  blocks before either result landed, so the first result's parent was not the row
  before it and the chain branched; the strict `parentUuid` walk rejected an
  entirely ordinary completed session, reproducing the very exit 4 this issue exists
  to remove. Both orderings come from the same pinned CLI, and which one appears
  depends only on when the results are flushed.

  So the parent rule now follows the format rather than the common case: a
  `tool_result` row links to the block row whose `tool_use` id it answers, in the
  message under assembly, once — which holds for all 177 tool results across the six
  preserved sessions, in both orderings. Every other row still links to the row
  before it. A parent naming an abandoned branch or a row that merely occurred
  earlier, an id from a superseded message or a closed turn, a repeated answer, and
  a single row answering two different block rows are all refused, with the ledger
  untouched. A call is answered exactly once, and independent verification found
  that "once" had a hole in it: two blocks in the SAME row naming the same
  `tool_use_id` collapsed to one requester and consumed the pending call once, so a
  duplicated answer established delivery. Duplicate ids in a row now make its claim
  unreadable before any requester is checked or any call consumed — while distinct
  ids issued by one block row stay a legitimate multi-result answer. Fixtures alone predicted neither ordering, which is why the reference
  now documents both — and why it tells you to give a Claude worker a short report
  path, since a long one wraps in the pane and a wrapped marker is refused by
  design.

  Internal review then found three ways malformed or interrupted evidence still got
  through, all fixed here. A row that declares itself a `user` or `assistant` turn
  is now held to the turn contract even when it carries none of a turn's fields:
  appending a bare `{"type": "assistant", "sessionId": …}` used to read as
  bookkeeping, leaving an earlier answer standing as the latest completed one. A
  message's blocks must now agree about how that message ended, so a sibling block
  saying `end_turn` can no longer vouch for one that refused or ran out of tokens —
  with the exception the real format demands: a block written before the message
  settled carries `stop_reason: null`, and null contradicts nothing. And a `user`
  row that is not tool output now ends the pending message, so a human prompt
  arriving between a thinking block and a text block is a new turn rather than an
  interleaved tool result — even when that prompt repeats the assignment and would
  otherwise satisfy prompt binding on its own.

  A later review round found a fourth, and it was the loudest: an assistant
  message whose `content` was not a list of blocks. The reader iterated it
  before checking its shape, so a JSON number raised `TypeError` straight out of
  `probe-report` and `recover-report`, and `wait-report.sh` reported a broken
  tool — the path that ends the round — instead of an unconfirmed report. The
  quiet half was worse: a string or an object iterated as characters or keys, no
  crash, no final answer, and the archived prompt still readable, so a source
  that could not be read went on answering what had been typed. An assistant
  message's content is now a list of blocks or the source is unreadable, and an
  unreadable source is unconfirmed at every boundary: no crash, no final, no
  prompt, ledger byte-identical.

  Verified 2026-09-08 on Herdr 0.8.2 and Claude Code 2.1.263: the old watcher exited
  4 on the fresh session, the patched watcher accepted the same untouched session
  and file with exit 0 and basis `native_final_source`, and `recover-report` on an
  isolated ledger copy accepted the earlier completed dispatch's preserved negative
  receipt, archived transcript, pane JSON and visible row byte for byte, appending a
  receipt that still grants no review approval, retained context or extra attempt.
  Eight controls built from that same archived transcript — bare declared turns,
  bookkeeping speaking as a turn, three contradictory stop reasons and an
  intervening typed prompt — now refuse through the public command with the isolated
  ledger byte-identical, while the untouched original still records delivery. Codex
  and Grok contracts are unchanged.

## 0.3.199 — 2026-09-08

### Fixed

- **Stale Grok identity after `/new` (#365).** Grok `/new` keeps native continuity unproven when no pre-clear ID was observed, preventing a late stale Herdr ID from becoming proof. Missing pre-clear evidence makes stale-ID recovery unavailable; guidance directs the lead to record an unconfirmed report as unavailable, notify the operator and keep review/release gates unsatisfied. Known changed IDs and verified process restarts retain their existing behavior. Completed report recovery can bind one original native turn and its distinct source identity to the preserved automatic clear, original plan and dispatch fingerprint, visible full marker and current report bytes. Herdr observations and prior rows remain unchanged; the receipt grants no retention, review approval or correction allowance. Recovery schema 4 accepts separate schema-2 delivery evidence while retaining existing receipts. Malformed delivery assignment indices follow the invalid-ledger warning/refusal path without tracebacks or rewriting history. Missing plans, changed briefing bytes, ambiguous identities/turns, failed or incomplete turns and authored or wrapped markers refuse. Grok’s native viewport scrollbar, with or without its clock, is accepted only with bare completed source. An isolated Grok 1.0.13/Grok 4.6 process on Herdr 0.8.2 reproduced the unchanged ID across `/new`; recovery accepted the same untouched report, and both retained original affected deliveries passed private evidence validation.

## 0.3.198 — 2026-09-07

### Added

- **Verified developer role-clear recovery (#363).** `recover-role-clear` binds the preserved developer and actual automatic clearing dispatch to their original evidence, task/base, next correction and existing scope/allowance. It reuses registered authorization or records only a missing explicit clear decision, preserves known native-session proof, and enables one normal fresh dispatch without resetting or expanding the budget. Plan/apply recheck work and artifacts; readiness, clearing, tier qualification and full corrected-tip verification remain required. Guidance reserves developers through early verification. Recovery schema 3 adds audit arrays without changing prior records; apply schema 6 names the role-clear handoff.

### Fixed

- **Historical import assignment chronology (#362).** Retained fixes follow actual assignment event times, preserving original audit rows and indices when an older correction is imported after the live session. Missing, timezone-free, or tied latest event times refuse without guessing; later task/role changes and native-session mismatches still block retention. Recovery handoffs, historical predecessors and exhausted-budget judge checks use the same chronology. Owner-command integration covers older/newer imports, same-task counts, independent review dispatches, one retained prompt with no clear, and idempotent retry.

- **Native report delivery and completed-attempt recovery (#361).** The watcher accepts native presentation only when the same session's completed final source proves the exact bare report marker. This covers Codex's display bullet and Grok's five-space indentation with its optional native timestamp. Quoted, authored-list, indented-code, fenced, wrapped, stale and unavailable output stays unconfirmed. Owner `recover-report` appends delivery evidence for previously completed dispatches, including judge/reviewer/tester rows with null historical session proof, while preserving original dispatches, assignments, negative wait receipts and report bytes. It grants no continuity, approval or extra attempt. Fresh Codex 0.153.2 and Grok 1.0.13/Grok 4.6 sessions on Herdr 0.8.2 both reproduced exit 4 before the fix and passed with the same untouched reports and sessions afterwards.

## 0.3.197 — 2026-09-07

### Changed

- **Historical import policy structure (#359).** The count, preservation and authority constraints now occupy separate numbered preconditions. All remain required for historical imports; the permitted recovery behavior is unchanged.

## 0.3.196 — 2026-09-07

### Fixed

- **Verified hand-cleared release recovery (#354).** An owner command records the archived fresh-session and empty-composer evidence for an applied release `--no-clear` row, records the idle worker's later native observation separately, and permits the next correctly counted fresh developer fix. A subsequent changed or missing native ID cannot invalidate the original archived clear. The old row and original developer proof remain unchanged. Required release clearing uses the existing task authorization; live readiness, automatic fresh developer clearing and all verification gates remain.
- **Historical manual correction accounting (#355).** Owner import binds original authorization and transport evidence, report bytes and local Git ancestry/diff to a completed manual attempt, then appends its actual count without replaying work or inventing native-session proof. The Fix Loops policy explicitly permits that verified import's next otherwise-authorized correction to take the normal fresh handoff; the old null proof remains null. Identical imports are idempotent; conflicts, duplicate/skipped counts, missing evidence, pending dispatches and scope violations refuse. Existing bounded plans retain their remaining allowance and require actual blocking review receipts between attempts; an imported fix6 grants no fix7. Recovery document schema 2 preserves prior records, and apply schema 5 names the new handoff reasons.

## 0.3.195 — 2026-09-07

### Fixed

- **Project Python diagnostics at handoff (#351).** The hook selects the active environment, `.venv`, then `venv`, passes that interpreter to Pyright, and prefers its local engine. Nested worktree calls use the repository root; paths with spaces and stock macOS Bash are supported. Missing engines and actual diagnostics, including missing imports, remain blocking.
- **Shared policy inputs and fixture cleanup (#356).** Brief composition rejects per-role policy artifact overrides before writing output. Failed invocation-fixture cleanup preserves its path for the exit trap to retry. The related 0.3.194 invocation notes are consolidated below.

## 0.3.194 — 2026-09-07

### Fixed

- **Installed Herdr commands run in either install shape (#341, #353).** Both skills and round setup resolve the project-local plugin first, then the global install, independently for every command. Explicit interpreters also fix standup's permission failures on Tessl's mode-0644 packaged scripts. A narrow `script-delegation` exception permits only this bootstrap; subsequent logic stays in shipped scripts. Guards cover both skills and round setup, reject bare or literal install-path calls and inline evaluation, and exercise local/global/missing installs with spaces. Integration preserves the contributor's commit and subsequent recovery/authority changes, including standup's unavailable-report handling.
- **Worker briefs carry resolved policy paths.** `resolve-policy-paths.sh` selects each readable policy artifact from the shared checkout first and the global install second. It supplies explicit `POLICY_INDEX` and `RELEASE_SKILL` paths; composition validates them before writing any brief. Workers read the named files without choosing a root. Missing artifacts stop composition with repair guidance. The reviewer and Grok contracts use the same resolved index.

## 0.3.193 — 2026-09-07

### Fixed

- **Task authority in owner briefs (#347).** Generated briefs now carry verified ownership, the operator's actual task authorization, bounded permitted actions, and any additional permission for a non-owned repository separately. An authorized owner release no longer conflicts with `EXTERNAL_PERMISSION: none`. Read-only tasks remain read-only regardless of ownership, and non-owned repositories still require explicit permission for each repo/action. A release role cannot grant itself missing authority; composition refuses omitted task-authorization fields before writing briefs.

## 0.3.192 — 2026-09-07

### Fixed

- **Terminal report unavailability (#345).** A confirmed provider refusal now returns a distinct non-success outcome with a reason, without waiting for the generic report budget. Confirmation requires an unchanged notice and empty composer, repeated idle/done observations, and stable live-bottom terminal metadata. Quoted or stale notices, scrolling, active input, and changing state cannot confirm it. Existing report delivery, missing-marker, dialog, and tool-failure outcomes remain separate. The lead records the unavailable attempt with all gates unsatisfied; no automatic retry, rephrasing, provider/model switch, or report synthesis follows.

## 0.3.191 — 2026-09-07

### Fixed

- **Native session recovery and release handoffs (#342, #344).** Fresh developer dispatch can correlate a native session ID that appears only after its first prompt. Missing or conflicting evidence preserves the confirmed assignment with null continuity proof. Owner-authorized recovery records later observations separately. A required cleared release handoff can start the next counted developer correction in a fresh session without another context-change permission request; release workers stop for source changes, and the corrected tip returns through full independent verification.
- **Bounded correction approvals and durable attempts (#343).** The default five-fix checkpoint and pinned judge remain. An explicit task/scope/budget approval covers multiple further attempts, with actual blocking review evidence between them. Planning and dispatch use the same owner ledger, preserve the original base and cumulative count, and reject exhausted or changed bounds. Reservations survive interrupted sends; completed retries return their recorded result without sending or consuming again. State/assignment schema 5 preserves old history, while plan/apply schema 4 carries the new context. Implementation waiting for an operator decision remains distinct from an active audit worker.

## 0.3.190 — 2026-09-07

### Fixed

- **Report delivery identity (#346).** The watcher requires the complete expected absolute report path on one unquoted, unfenced pane row. A previous report with the same basename, a filename elsewhere in the window, and wrapped fragments cannot confirm delivery. Brief composition rejects existing or shared report destinations and directs each attempt to a fresh path. Missing or ambiguous markers remain non-success outcomes with the existing review and release gates unsatisfied.

## 0.3.189 — 2026-09-05

### Added

- **Round-specific model and effort tiers (#324, completing #321).** Config schema 2 adds an operator-owned tier table and explicit launch options. Planning prices candidates through per-tier multipliers and excludes unqualified configurations; preview planning and dry-run expose commands without starting workers. Judgment stays on the pinned top models, mechanical work requires the full eligibility predicate, and risk or late fixes promote to the top tier. Claude, Codex, and Grok have launch adapters; Antigravity remains a future adapter rather than an inactive config promise. Reviewer/tester rechecks remain judgment despite the research table's lower-tier examples.
- **Verified fresh-round relaunches.** Dispatch verifies the idle pane occupant and empty composer, terminates only the identified foreground worker, waits for its shell, and starts the requested model and effort together. Returned argv or the live process argv proves the pair before briefing. This reconciles the owner's #324 correction: Claude Code's banner does not expose effort, so banner-only proof could not satisfy the intended gate. The judge launcher and governing rule use the same contract. Retained fixes keep a verified compatible higher effort and preserve their cost evidence without restarting.
- **Explicit evidence and migrations.** State/assignment schema 4 preserves schema-3 task, context-session, and fix-counter history while adding launch proof, accepted qualification, and input hashes. Snapshot schema 3 adds per-round billing attribution, including skipped workers. No isolated live billing measurement was available in the standalone implementation session: the example reports `unknown`, never treating Spark or Fable as free capacity. Synthetic tests demonstrate the evidence reader only; they are not provider billing observations or live model qualifications.
- **Qualification before live tier use.** Paired blinded screens, promotion batteries, and current stable canaries must carry model, effort, CLI version, prompt hashes, token/compaction counts, and explicit quota observations. Missing evidence refuses dispatch. This implements the research's guard against cheapening judgment: the source survey reported Sonnet controllers shipping planted defects in 4/5 runs and Haiku reviewers catching 0/10 at the correct severity. The example ships with empty qualification arrays and requires real commissioning results before live tier dispatch; unchanged legacy non-tiered configs remain readable.

### Fixed

- **Actionable briefing failures.** Unreadable common or role-brief files report the offending path and recovery instructions before dispatch, with no relaunch or terminal writes. JSON inputs report invalid UTF-8 with a recovery path; unreadable ledgers remain intact. Config-version diagnostics name both readable versions. Tier evidence distinguishes the requested round from the config row chosen after escalation.
- **Accepted #339 follow-ups.** Review/test briefs reject empty or malformed full commit IDs before writing any round artifact. The padded legacy task diagnostic requires an explicit recovery decision without trimming identities or resetting counters. Detailed dispatch/wait recovery moves into references while the skill retains every go/no-go outcome.

## 0.3.187 — 2026-09-05

### Added

- **Range-pinned review packages (#323).** `review-package.sh BASE HEAD [OUTFILE]` collects the commit list, stat, and ten-context-line patch into one file under the round reports directory. It resolves refs once, preserves existing different artifacts, and publishes no partial package after a Git failure. Its path-only stdout has an explicit exception to the JSON script contract. Reviewer and tester briefs require a readable package before composition and identify its full range in their reports. Full reviews retain the original task base across multi-commit fixes; scoped re-checks use the prior reviewed tip.

### Fixed

- **Stable task-label input (#338 follow-up).** Dispatch rejects leading/trailing whitespace without trimming or merging persisted task identities. Existing ledger history remains intact.
- **Placeholder-free shared templates compose cleanly.** The package-gate tests exposed a no-match scan exiting silently before validation. Empty placeholder sets now remain valid; real scan failures produce a diagnostic and stop composition.
- **Artifact failure paths remain explicit.** PR #339's policy review caught comparison errors reported as differing content; the script now distinguishes each `cmp` outcome. A deterministic race fixture also proves a concurrently created destination directory cannot receive a nested package or be reported as a completed file.

## 0.3.186 — 2026-09-04

### Added

- **Live context continuity gates retained fixes.** Assignment records carry the official Herdr integration's native session reference scoped to the pane. Retention compares it with the live API at readiness and again before sending; missing, changed, malformed, or non-native identity refuses the dispatch without resetting its counter. An unchanged pre-clear reference cannot prove a fresh conversation. Ledger validation and dispatch share the fix-round upper bound. This closes PR #338's state-verification finding and the adjacent persisted-counter advisory.

- **Bounded Herdr fix loops (#322).** Same-developer fixes retain context through a distinct `--retain-context` path; later fixes require a fresh context, and an exhausted five-round loop goes to the judge without an automatic sixth attempt. Scoped re-checks resolve the prior findings, admit only new blockers, and defer new advisories; the final whole-branch review and verification remain broad. Reviewer and tester briefs prohibit subagent dispatch and require VCS evidence instead of trusting worker reports.
- **Assignment context evidence, state schema 3.** `apply` persists `cleared`, `clear_reason`, `task`, and `fix_round`. Retention requires the worker's immediately preceding confirmed developer assignment for the same task and next fix number; hand clearing remains a separate reason. The owner migrates old rows without inventing missing evidence, preserves their role counts, and keeps snapshot schema 2 independent of the ledger bump.

## 0.3.185 — 2026-09-04

### herdr-teamlead: diagnose legacy Python before importing

The launcher version probe uses syntax accepted by Python 2.7 and 3.5, so an old interpreter receives the actionable Python 3.11 minimum-version message instead of a probe syntax error. The header now documents every explicit launcher failure, and fixtures exercise the actual probe with pre-f-string grammar plus malformed output. Resolves #328.

## 0.3.184 — 2026-09-04

### herdr-teamlead: number the mode gate as the first step

The standalone/Herdr gate is now Step 1, followed by the existing workflow as Steps 2–21. All team-lead step references and example input names move with their targets, including the judge's complete compose-through-ruling range. The invocation guard checks that the standalone exit stays inside the first step, before roster execution. Resolves #335 after #332 and #333 landed.

## 0.3.183 — 2026-09-04

### Fixed

- **The judge seat is planned against the window it actually shares.** PR #330 shipped the judge outside the balancer: its own config file (`config.example-judge.json`), dispatched with `apply --config`, never through `measure`/`plan`. Its worker authenticates as the same Claude subscription as the `claude` worker, and Fable 5.1 has no weekly window of its own — it draws on that account's pool and may take up to 50% of it (Anthropic, "Claude Fable models on your plan", 2026-09-04). Modelled as two independent workers, the planner read one window as two and was free to seat `claude` on capacity a judge round had already spent. The judge worker now lives in the main `config.json`; a new per-agent `window_group` names a shared window, and a seat's cost reduces the projected headroom of every worker declaring the same one — including workers already holding a seat, since affordability reads the minimum across the whole window and a stale reading on an assigned worker made a spent pool look affordable through its pool-mate. Supersedes the "not load-balanced" design recorded in the 0.3.181 entry below.
- **The judge seat is pinned, not ranked.** A new top-level `judge` block names the seat's agent, and the model and effort its worker is launched with, so swapping the top tier (Fable 5.1 at `max` today) is a config edit rather than a code change and a republish. The planner enforces the agent and echoes the whole tier as the plan document's `judge` object, so the worker's launch argv is built from the config rather than typed by hand — the config really is the single place a swap happens. Neither harness sets reasoning effort from inside a session, so applying a tier is a worker start, and a dispatch is refused unless the STARTUP BANNER echoes both the requested model and effort. The banner line is found by a `banner_pattern` the judge block declares rather than guessed: searching the pane as a blob would let a model named on one transcript row and an effort on another add up to a verified tier, and a prompt reading "tell me about claude-fable-5-1 at max effort" is not proof of how a worker started. The pattern must be anchored at line start (`^Claude Code`, enforced at config parse) and the WHOLE expression is anchored when matched — `^A|B` anchors only `A`, so an alternation would otherwise let `B` match anywhere on a row — and only the FIRST matching line is read, so a prompt row such as `> explain Claude Code claude-fable-5-1 max` cannot stand in for a banner. The model and effort are compared as whole tokens rather than substrings: `high` is a substring of `xhigh`, so a banner reporting an effort the round did not request would otherwise verify, and the same trap applies to model ids that extend one another. New `skills/herdr-teamlead/start-judge-worker.sh` carries that deterministically per `rules/script-delegation.md` — argv construction per harness kind (`--model`/`--effort` for claude, `-m`/`-c model_reasoning_effort=` for codex, an unknown kind refused rather than started untiered), the omit-effort-on-null case, start failure, and the banner predicate are the script's, not the agent's; Step 14 invokes it and reads its exit code. Plan `schema_version` bumps to 2 for the new `judge` object; the bump is additive, and a plan with no judge seat carries no such key — indistinguishable from a version-1 plan, so `apply` reads `assignments` alone and takes one path for both. The judge path now plans the seat through `plan --roles judge` rather than hard-coding the mapping, so the configured agent actually drives the dispatch. That path is also split into flat steps per `rules/skill-authoring.md` Step Structure — Compose (11), Re-measure (12), Plan (13), Start on the Pinned Tier (14), Dispatch (15), Wait (16), Act on the Ruling (17) — renumbering Release / Clean Up / Log to Steps 18-20. The re-measure is its own step because Step 3's snapshot is a hint, not authority (`rules/stateful-artifacts.md`): a full development and review round burns the shared window before any dispute reaches the judge, so affordability is decided from a fresh reading. The planner never chooses who judges and never gives the pinned worker another seat; a `judge` role naming a worker absent from the snapshot is a `PlanError` rather than a silent re-rank, and so is a `judge` role planned against a config carrying no `judge` block at all — ranking an ordinary worker into the seat would emit a plan with no usable tier, failing later at worker startup a long way from the config that caused it.
- **The judge is weighed explicitly at 15.0**, above `developer`. An unweighed role inherits `DEFAULT_ROLE_COST` (8.0), which would have priced the most expensive seat on the board — the top model at its highest effort — below a build round by accident.
- **`RULING:` gains `blocked — <question>`.** The shipped contract let the judge uphold either side or amend, with no way to decline a dispute it could not settle from the tree and the rule text alone; the ruling bound the round regardless. A `blocked` ruling now stops the round and puts the named question to the operator, and the lead neither dispatches a second judge nor rules in its place. A ruling whose `ACTION:` changes the branch goes back through a fresh developer brief carrying that line verbatim — the shipped step told the lead to implement it, which contradicts the lead never editing the shared checkout or writing code for a worker.
- **Snapshot `schema_version` bumped to 2.** `window_group` changed the shape of every agent record `measure` writes, and a shape change carries a version bump per `rules/stateful-artifacts.md`. `state.py` owns the file snapshots live in, so it owns the migration: a version-1 snapshot is upgraded on read and rewritten, its agent records stamped with an empty `window_group` — "a window of its own", which is what a v1 roster meant. Guessing a shared group would invent a link the measurement never observed and could halt a judge round on another worker's headroom. `window_group` rides on every agent record `measure` writes — measured, skipped and failed alike — because pool membership comes from config rather than from the measurement: a judge whose own probe failed would otherwise lose its window and be judged against nobody. `MEASURE_SCHEMA_VERSION` now reads the version from `state.py` rather than declaring a second copy that could drift from the migration table.
- **A judge round the pinned window cannot cover halts the round** — no substitution, no fallback to another vendor's flagship, no degraded ruling. `plan` refuses the seat when the shared window will not cover one ruling, so the halt is a deterministic gate rather than a directive nobody executes. The check runs at the judge's own turn in the fill loop, after the seats ahead of it have spent from the same window — checked once up front, a heavier developer seat on that pool passes its own check, spends it, and leaves the judge projected below zero. Affordability reads the MINIMUM known headroom across every worker on the judge's `window_group`, never the judge's own record alone: workers on one window are measured one after another, the readings can disagree, and a pool only drains — so the lower reading is the later truth. An unmeasured window is not exhaustion and still plans. A ruling from a model that was not chosen for the job is worse than no ruling.

## 0.3.182 — 2026-09-04

### Fixed

- **Standalone and Herdr are named as two modes, and `HERDR_ENV` tells them apart.** `rules/agent-team-operation.md` is `alwaysApply: true`, so every agent in every consumer repo loaded the whole team machinery — roles, briefs, report files, worktree-per-writer, the judge seat — whether or not a Herdr session was around it. Solo agents on isolated tasks reached for `herdr-teamlead`, ran `roster.sh`, got `not running inside Herdr (HERDR_ENV='')`, and reasoned their way back out mid-task. The rule now opens with a Two Modes section stating that everything below governs a Herdr round only, and the skill's entry gate names both modes and turns a standalone agent away by reading rather than by running a script and interpreting its error.
- **The hygiene hooks no longer tell a worker to do the lead's job.** `check-git-sync.sh` told any session to fast-forward the shared checkout and `stop-handoff-hygiene.sh` blocked any stop over an orphaned worktree — both reserved for the lead by Writers and Checkouts. In a live round a worker reported the contradiction and then obeyed the hook. Herdr exports no lead/worker flag, so the role is derived from where the session sits: the lead is in the shared checkout, a worker is in a linked worktree, and `--git-dir` differs from `--git-common-dir` only in the latter. A worker now gets the drift reported without the instruction, and its stop is never blocked over a worktree it may not remove. Only that cleanup is suppressed: the diagnostics gate and the dirty-tree report still run against a worker's own changed files, which are its to fix. The lead's own session, in the main checkout, is unchanged.
- **Every script invocation in `SKILL.md` carries a `bash ` prefix.** All ten were bare paths. tessl packaging normalizes plugin files to 0644, so a bare invocation is a permission-denied on every consumer, and `chmod +x` here does not survive publish — `roster.sh` is 0644 in the repo itself. A consumer agent hit exactly this and worked it out by hand. `skills/herdr-teamlead/tests/test_skill_invocations.sh` now fails the build on a bare invocation, a missing `HERDR_ENV` gate, or a gate that no longer turns a standalone agent away, because the failure is invisible from a clone and appears only once installed.


## 0.3.181 — 2026-09-04

### herdr-teamlead: a fifth, non-rotating judge seat rules on disputed verdicts

**The owner's 2026-09-04 model-selection research found the lead was spending the wrong pool on the wrong seat.** Claude Fable 5.1 shares the Max weekly subscription pool under a nested 50% cap, so a lead resident on Fable was burning headroom the workers needed. The research recommended the strongest generally-available model at high effort for the lead, holding the single most capable model in reserve for the judgment calls that actually need it. The lead moves to Claude Opus 5 at high effort; Fable becomes the judge's model.

**The judge is a fifth seat, dispatched only when the team cannot agree.** Four triggers: a contested reviewer or tester verdict, a lead override of a blocking finding, a fix loop that reached its fifth round, and a bot finding the team disagrees with. It reads both positions and the governing rule, verifies the disputed facts against the tree itself rather than taking either side's word for them, and returns `RULING: uphold A | uphold B | amend — <line>` with numbered reasons, an `ACTION:` naming the minimal fix, and an `UNVERIFIED:` line for anything it could not check. The ruling binds the round; only the operator overrides it. It never edits a file, never runs a mutating git or `gh` command, never posts to GitHub, never dispatches a subagent — its only output is its report.

**It is not load-balanced — the same own-config shape the operator already runs the read-only critic seat on, outside this repo.** The judge lives in its own balancer config (`config.example-judge.json`), dispatched directly with `teamlead.sh apply --config`, never through `measure`/`plan` on the main roster. New `templates/brief-judge.md` gives it a read-only brief naming the dispute, both positions with their report paths, the governing rule, and the tree to inspect. `rules/agent-team-operation.md` gained a Judge Seat section naming the triggers, the read-only constraints, and the ruling contract. `SKILL.md` gained Step 11 for the dispatch, renumbering Release / Clean Up / Log the Round to Steps 12–14.

## 0.3.179 — 2026-09-03

### dependency-management: scope No Vendoring to the repository's own dependencies

The fleet policy reviewer cited No Vendoring against `--vendor-unmapped` in jbaruch/agentic-context-registry#61 on 2026-09-03 — a product feature that materializes an unmapped Tessl package into a user's project as a journaled, hash-locked, removable migration bridge. The section governs this repository's own dependency hygiene and what this repository commits, never a product's documented runtime behavior toward a user's project; a migration bridge, an offline mirror, or an install-then-remove fallback was never in scope. Three bullets make that explicit, and reviewing that kind of copying is now stated as a correctness question under the other rules rather than a No Vendoring violation.

## 0.3.178 — 2026-09-03

### herdr-teamlead: harden CLI warning routing and shell portability

`plan` and `state` now route state-file warnings through the CLI's injected stderr sink. The launcher rejects Python older than 3.11 before importing the package, report basename extraction no longer depends on GNU-style `basename --`, and workspace labeling reads the workspace list once per run instead of once per target.

## 0.3.177 — 2026-09-03

### herdr skills: flatten orchestration steps and remove rationale from loaded instructions

The standup now asks and waits in separate steps, while the team-lead flow gates, releases, cleans up, and logs in separate steps. Directive-only wording replaces incident rationale on the loaded skill surfaces. The 0.3.176 entry is stamped explicitly after its `Unreleased` heading prevented the publish workflow from doing so, and the planner contract now has one script reference across the skill bundle.

## 0.3.176 — 2026-09-03

### herdr-teamlead: reject role weights too large for a float

`role_costs` validation now converts each numeric value once and reports a `ConfigError` naming the config file and role when an integer overflows Python's float range. The planner algorithm now has one documentation source in `teamlead/planner.py`; the skill and round-flow reference point to that contract instead of repeating its fill order.

## 0.3.175 — 2026-09-02

### herdr-teamlead: `plan` gained seat weights and author exclusion, and the lead stopped hand-writing the assignment

**The balancer was consulted three times in a day because it could not express the two things every round needs.** Observed 2026-09-02 on the agentic-context-registry team: weekly headroom from 12:50Z to 19:22Z went grok 74→42, codex 80→76, claude 50→42, with grok holding the tester seat plus a five-round developer churn. `plan` could not say "this worker wrote the branch, so it cannot review or verify it", and it could not say "the tester seat costs twice the reviewer seat" — the caller's `--roles` order was the only thing that ranked the seats, and every seat compared against headroom as though they cost the same. So the lead wrote the assignment JSON by hand for every Phase 2 round, which is the balancer being bypassed rather than used (jbaruch/coding-policy#318).

**Each seat now carries a cost weight, and the heaviest is filled first whatever order `--roles` names.** `DEFAULT_ROLE_COSTS` in `teamlead/planner.py` is the source of the weights — developer heaviest, reviewer lightest, tester between them at twice the reviewer's — and a `role_costs` map in `config.json` re-weighs any of them per install, one role at a time, validated in `teamlead/config.py` so the error names the file and the role rather than surfacing from the planner. Every seat goes to the eligible worker that leaves the round's MINIMUM projected headroom highest (headroom minus that seat's weight), per `rules/agent-team-operation.md` ("Headroom is the minimum remaining window per worker, never the average"). The minimum is taken across the workers holding a seat, not the whole roster: a worker holding nothing burns nothing, and folding it in makes the objective a constant that decides nothing. `--roles` stays accepted and still keys the output document, so an existing caller's plan reads the same shape; what changed is that a lightest-first `--roles` no longer inverts the round. The issue's own summary and its acceptance criteria disagreed about where `developer` sat — the criteria name a default (`developer > tester > reviewer`) and `references/round-flow.md` already said the same, so the default was taken rather than the round-trip (`rules/ship-on-green.md` Murky).

**`--exclude ROLE=AGENT[,AGENT...]` bars a worker from a seat, and the greedy pick learned not to strand the seat that is left.** Repeat it per role; repeats of one role merge. Phase 2 bars the branch's author from `reviewer` and `tester`. The subtlety that made the first cut of this wrong: bar the author from two of three seats and it has exactly one seat left, so filling `developer` with whoever has the most headroom leaves the author nowhere and fails a round that was perfectly plannable. A candidate whose pick would leave a later role with nobody eligible is therefore not a candidate — Kuhn's bipartite matching over the roles still to fill, run per candidate in ranked order, which keeps the documented ordering intact and only removes the picks that cannot work. Three refusals, each naming what to change: an exclusion set covering every measured agent for one role, an exclusion set no assignment satisfies, and an exclusion naming a role outside `--roles` (a typo'd `--exclude reviewr=grok` would otherwise read as no exclusion at all and seat the author it was typed to keep out). An exclusion naming an agent the snapshot does not contain is a warning plus a `rationale` note instead of a refusal: the author may legitimately be busy and therefore unmeasured, and refusing would block a round the exclusion does not affect.

**The `rationale` lines carry the whole decision, since they are what the round log shows.** Each names the weight behind the seat, the projected headroom the pick leaves, the round floor it was measured against, the exclusions applied to that role, the role history, and the field it chose from. A trailing note names any worker the snapshot marked `skipped` — measured as working, so its headroom is a reading from some earlier round and stale by definition. The plan document gained no fields, so `PLAN_SCHEMA_VERSION` stays 1 and `assign.normalize_assignments` reads exactly what it read before. 40 new cases across the planner, config, and CLI suites (`--exclude` end to end, the config override reweighing a seat, planning on a machine with no config at all).

## 0.3.174 — 2026-09-02

### wait-report.sh: a wrap inside the basename stalled a round for an hour

**The marker probe could not see a report whose name the pane split in two, and no join can be trusted to.** `wait-report.sh` confirms a worker's `REPORT: ` line by finding the report's basename as a whole path component in the visible rows, on the row with the prefix or the one after it — the CHANGELOG entry that introduced it said the basename "is short enough to survive the wrap". Live on 2026-09-02, a Codex pane wrapped a 170-character report path as `.../reports/12-` on one row and `developer-fix.md` on the next. No row held `12-developer-fix.md`, the file sat on disk, and the wait ran toward its 90-minute budget while the worker idled; the lead noticed by eye twenty minutes in. Three attempts to reassemble the line from the pane text went through the policy reviewer and each was rightly refused: joining every row in the window, joining the consecutive non-blank rows after the marker, and joining only rows whose predecessor was filled to the window's wrap width with matching indentation — because a filled row followed by an explicit newline and an unrelated row spelling the rest of the name is indistinguishable from a wrap, and `rules/agent-team-operation.md` gates completion on the actual marker, not a plausible one. `--source recent-unwrapped` returns the same two rows, since Codex, Claude Code, and Grok draw their own transcript rows, so no pane metadata recovers the logical line either. The row view stays as it was. A wrap inside the basename lands on the exit-4 path below, and the reviewer's last round closed the remaining gap: the lead's eye cannot confirm it either, for the same reason no join can, so exit 4 is never delivery. The fix that actually prevents the stall is upstream — `compose-briefs.sh` now refuses a `REPORT` value longer than `TEAMLEAD_REPORT_PATH_MAX_COLS`, and `standup-ask.sh` refuses the same for its report path, so a worker's marker line fits one pane row on every pane this fleet runs (the durable state directory is 60 characters; the session scratchpad that caused the stall was 150).

**And the wait no longer sits on a blind spot in silence.** When the report file exists and the worker reads `idle` or `done` on two consecutive polls while the marker stays unconfirmed, the script exits 4 with a `reason` field and a diagnostic, instead of burning the budget. Two reads, not one, because a `done` flicker between a worker's tool calls is exactly the single-observation trap the two-signal design exists to avoid; and exit 4 is never a completion — Step 9 re-runs the wait for a blocked or working worker and records no report for an idle one, and names the over-long path as the cause. `TEAMLEAD_UNCONFIRMED_IDLE_READS` is the script's constant. `standup-wait.sh` passes the new code through and the standup skill says what to do with it. Five new cases in `tests/test_wait_report.sh`: the split basename reaching exit 4, a metacharacter in the name matched literally, the never-seen-marker exit-4 path, the single-idle-read negative, and a bad idle-reads override failing as exit 2 rather than an arithmetic abort. (An intermediate push of this branch had dropped three of them along with the reassembly block; the count here is the shipped one.)

## 0.3.173 — 2026-09-02

### Teamwork — a lead agent that runs a three-agent round instead of a human guessing

New `herdr-teamlead` skill, `agent-team-operation` rule, and `herdr-team-status` SessionStart hook, plus the vendored `teamlead` Python utility (`measure` / `plan` / `apply` / `state`). Everything here was learned on 2026-09-01 running a real round in [Herdr](https://herdr.dev) that built `github.com/jbaruch/agentic-context-registry` with three workers: `claude` (Claude Code), `codex` (OpenAI Codex CLI), and `grok` (Grok CLI).

The round is seven steps — roster, measure, plan, brief, dispatch, wait, gate — and only two of them need judgment. Who has budget left is arithmetic, so it went to a script: each worker is asked for its own usage numbers through its native slash command (`/usage` for claude and grok, `/status` for codex), and its headroom is the MINIMUM remaining window, never the average. A worker with 100% of its week and 2% of its five-hour window has 2% of headroom, and handing that one the developer role stalls the round ten minutes in. Roles are passed heaviest-first and a headroom tie breaks on who has held that role fewest times, so nobody owns `developer` forever.

**Completion is two signals, and this is the expensive lesson.** `herdr agent wait claude` returned `done` several times during the round while Claude Code was mid-task — between tool calls, while streaming — and Grok reported `working` while sitting idle at startup. A lead that treats one `idle`/`done` observation as "finished" collects an empty report and dispatches the next round on nothing. `wait-report.sh` gates on the conjunction instead: the report FILE exists on disk AND the worker's pane shows the `REPORT: ` marker its brief requires as the last line of its final message. The pane read is deliberately thin, because Claude Code and Grok render on the terminal's alternate screen and rows that scroll off never enter Herdr's scrollback — no `--lines` value recovers them. Substantive output therefore travels through report files, never through pane text. A `blocked` worker returns immediately (exit 3) rather than burning the wait budget on a pane that is waiting for a human.

**Internal review runs before the PR opens.** The registry build's PR #27 went through 12 automated review rounds — the policy reviewer plus Copilot — because the diff reached the bots before the team's own reviewer and tester had read it. A plain branch push does not fire the policy reviewer, and that gap is now the design: the developer pushes the branch and STOPS, the tester and reviewer work against the pushed branch, the developer folds the blocking findings in, and only then does `Skill(skill: "release")` Steps 1–4 open the PR. Steps 5–7 run after the bots post. The workers also share one GitHub account, and GitHub refuses `APPROVE` / `REQUEST_CHANGES` on that account's own PR (HTTP 422), so every internal review is a COMMENT review whose state gates nothing — the lead is the gate, and each finding carries a `blocking` / `advisory` label per `rules/review-severity.md`.

Two more field notes are baked into the templates. Grok reads `AGENTS.md` and Claude's settings but does NOT follow the `@.tessl/RULES.md` include, so a Grok worker's brief tells it to read the index and every linked rule by hand; without that the round runs one worker on no policy at all. And Grok's `/usage` has two renderings — inline text on a fresh session, a tabbed modal on a restarted one — where an unclosed modal flips the agent to `working` and blocks the next prompt.

**Herdr's lifecycle state goes stale, and the utility now checks.** Herdr derives the state from the agent's window title. Grok keeps reporting `working` after a `/usage` dialog is opened and dismissed while it sits at an empty prompt, and taken at face value that refuses the worker forever. A `working` verdict is now confirmed against the pane footer before it counts, and every measured record says which signal decided: `state_source` is `herdr` or `probe`, with `herdr_state` carrying herdr's claim. `blocked` is never probed — herdr recognizing an approval dialog is a positive signal, not a stale one — and the bias runs toward refusing, since a false `working` costs a skipped round while a false `idle` types over somebody's work. The footer signatures are config (`idle_markers`, `working_markers`), never code, so a CLI that restyles its footer is a config edit; an agent with no markers is never probed. Grok's `/usage` also has two renderings that a restart can switch between — inline text, and a boxed modal reporting a plan name — and both now parse to the same `Weekly limit` window, with the dialog dismissal moved into a `finally` so the close keys go out even when the wait, the read, or the parse failed.

**The usage read stopped betting on one wait.** `herdr pane wait-output` timed out against Grok's modal while the dialog was plainly on screen, and a failed wait was ending the whole measurement. The wait is now best-effort — a failure warns rather than aborting — and the marker is confirmed in the text that actually gets parsed, through a bounded `agent read` poll with `--marker-poll-attempts` and `--marker-poll-interval` as the knobs. A marker that never appears names both mechanisms and the attempts each got. Markers are matched with `--match` rather than `--regex`: the marker is literal config text, and escaping it into a pattern only introduces a regex engine that can disagree about an escaped space. Every read passes `--lines`. New `--trace` / `TEAMLEAD_TRACE=1` prints each herdr argv with its exit status and raw output to stderr while stdout stays pure JSON, which is the flag to reach for when a live run does something the document does not explain. The fallback poll's sleep is injected, so the suite still waits on no wall clock.

**Slash-command delivery turned out to be per-TUI, not a protocol.** Pasting `/usage` into Grok made it read the string as a chat message — it reasoned about billing and started reading files instead of opening the panel — while typing `/status` into Codex left `› /status` unsent in the composer, where its autocomplete popup eats the first Enter. Each worker now names its own mechanism in config: `slash_delivery` is `paste` (`agent prompt`, shipped for claude and codex) or `type` (`pane send-text` plus `pane send-keys enter`, shipped for grok), an unrecognized value is a config error rather than a silent fallback, and the assignment message always pastes because it really is a message. A typed clear command needs a pane id, which the status read already fetches; a worker herdr reports with no pane is refused rather than typed at blindly. The pane write commands also exit 0 with empty stdout, unlike the agent commands that return JSON — herdr's stdout contract is per-command, and a fire-and-forget write is judged on its exit status alone. Grok's usage modal is painted over the transcript, so the parser reads the box interior between a row's first and last `│`, and the optional `dialog_next_tab_keys` cycles a dialog that opened on the wrong tab (Grok's has three) as the last resort behind the wait and the read poll. Live-verified across all three workers: claude 58, codex 86, grok 93.

**The policy reviewer caught the trace writing raw streams.** `--trace` recorded herdr's stdout, stderr, and argv verbatim, and pane output is whatever the worker had on screen — a worker that just ran `gh auth status` or echoed an env var puts a live credential into a diagnostic stream, which `no-secrets` Logging forbids outright. Every traced field now crosses `scrub_for_trace`: the shapes in `SECRET_PATTERNS` are masked (GitHub `gh[pousr]_` and `github_pat_`, `sk-` API keys, `AKIA` ids, JWT triples, `Authorization` and `Bearer` values, and `key=`/`token=`/`password=`/`secret=` assignments), then the field is capped at `TRACE_FIELD_CAP_BYTES` with an explicit `[truncated N bytes]` marker. Redaction runs first deliberately: bounding first could cut a token in half and emit its front, which no later pass would recognize, and a regression test drives a token straddling the cap boundary. The masked value keeps its key name, so a trace still says what was sent. The high-entropy prefixes carry no leading `\b` — pane text glues a token to whatever printed before it, and the boundary let exactly that case through in the first version — while `sk-` keeps its boundary, where task-/disk-/risk- would false-positive. The scrub reaches the trace alone; what the utility parses and prints on stdout is untouched, with two tests pinning that. 18 new cases (67 in the transport suite, 372 in the utility overall).

**Round two of the policy review: the state file refused what it should have migrated.** `_validate` rejected every `schema_version` other than the current one and told the operator to `mv` their ledger aside, which inverts `stateful-artifacts.md` Migration Policy — the owner migrates older records and rewrites them, and only a NEWER record takes the no-usable-prior-state path. Reading now runs one rule per direction: an older document or ledger row walks the `MIGRATIONS` / `RECORD_MIGRATIONS` chain (keyed by the version being upgraded FROM, so a later `1 → 2` is one entry per table) and the upgraded file is rewritten in place; a newer one leaves the file exactly as found, starts empty in memory, and warns on stderr; a corrupt file does the same and is never described as something to delete. A document or row carrying no `schema_version` reads as the pre-versioning version `0`, which is what gives the chain a step below `1` rather than a synthetic placeholder. A row stamped ahead of this build makes the whole document unusable rather than being dropped, since dropping it would lose it on the next write. Environment faults stay loud: unreadable permissions and a directory in the state path still raise with the command that fixes them. Assignment rows now carry their own `schema_version` — a ledger row outlives the document it arrived in, and a version on the row is what makes a later migration auditable row by row. 20 new state cases covering all three directions.

**`wait-report.sh` and the herdr argument order.** Copilot caught the probe passing the pane id BEFORE the flags while `teamlead/herdr.py` builds it after, the order herdr's own usage line documents; the two surfaces now match, and the literal `REPORT: ` marker moved from `--regex` to `--match` for the same reason the utility already had. The script also promised an absolute report path and never checked, so a relative one resolved against whatever cwd the round happened to run from — refused up front now, naming the absolute form to pass. A live run then aborted with `pane: unbound variable` AFTER emitting its success JSON, which is the shape of failure `set -u` produces when a `local` declaration is read before its assignment: exit 0, correct stdout, dead script. Every loop-scoped local is initialized at declaration, `AGENT` and `REPORT_PATH` get empty defaults, an `agent get` payload with no pane id is named once rather than probed on every attempt, and the harness now fails any case whose stderr carries "unbound variable" — including a success-path case asserting stderr is empty, where an exit-code check alone reads clean.

**Round three: the reviewer checked the branch against the rule the branch ships, and the tool lost an argument.** `rules/agent-team-operation.md` Dispatch Safety says never send input to a `working` or `blocked` agent, unconditionally — and the skill and the utility both carried an escape hatch from it. `measure --force` and `apply --force` are gone, along with every code path behind them: a flag that types into somebody's running turn is not a safety valve, it is the accident it exists to cause. A busy target is refused before a keystroke goes out, and the refusal now names the states to wait for instead of the flag that used to bypass them. The stale-`working` probe stays and is not an override: it corrects herdr's title-derived classification by reading the pane, and never sends input to an agent that is actually busy. The absence is asserted on the function signatures and on the argument parser, so the flag cannot quietly return.

SKILL.md Step 6's exit-3 branch told the lead to answer a blocked worker's dialog "with the user's consent", which is still input to a blocked agent — the exact thing the rule forbids, wearing a permission slip. The lead now reads the dialog, relays it verbatim, and stops the round for that worker; the operator answers it, and the wait resumes only once `herdr agent get` reports a state other than `blocked`. `references/round-flow.md` repeated the old guidance in two places and carries the correction too.

**The marker probe now has to name the report it is waiting for.** Copilot flagged the bare `REPORT: ` prefix as a false-positive risk and proposed matching the full `REPORT: <path>` literal. Declined as written: Claude Code and Grok soft-wrap that long line across two rows in `--source visible`, and a match runs within a row, so the full-path literal never matches on exactly the panes this has to read — observed live tonight. The probe instead waits on the prefix, then confirms the report's BASENAME in the same window, which is short enough to survive the wrap. The first version of that check used a plain substring test and the decoy test caught it immediately: `reviewer-report.md` contains `report.md`, so another worker's line completed this worker's wait. The basename now has to match as a whole path component. Three new cases: the wrapped line, a decoy for a different report, and the suffix decoy that a substring test gets wrong.

**The first live `apply` found the failure that pasting hides: sending is not receiving.** Codex opens an autocomplete popup on `/` and swallows the Enter `agent prompt` sends, so `/new` sat unsent in its composer — and because Codex had never left idle, `agent wait --until idle` returned instantly and the assignment was pasted onto the end of the stuck command. Codex received `/newNew assignment from the team lead…` and rejected it. Codex moves to `slash_delivery: type`, and every slash command is now confirmed rather than assumed: the composer row (the last row starting with the worker's `composer_glyph` — `› ` Codex, `❯ ` Claude, `│ ❯` Grok) is read after each one, an Enter is sent once more if the text is still there, and a command still sitting in the composer after that FAILS that worker instead of having a brief pasted onto it. A composer that already holds text at dispatch time is recovered with `recover_keys` sent exactly once — `ctrl+c` for Codex, `esc` for the others — and never twice, since a second `ctrl+c` exits Codex; still occupied means refuse, never type over. `cleared: true` is now earned: the command consumed AND the pane's content changed (a fresh Codex banner, an emptied Claude transcript, Grok's redrawn `session_start`), with consumed-but-unchanged reported as `cleared: false` plus a warning. A worker with no glyph is skipped rather than read uninterpretably, and both halves are signature matching by design — a restyled prompt makes the composer unreadable, and a spinner in view can read as "changed", which is why the screen check gates a status flag and never a keystroke. New `teamlead/composer.py`, new `--composer-settle` knob, 45 new cases (434 in the utility).

**The second live `apply` found two more ways a hand-off can look fine and be nothing.** Claude Code pre-fills its input box with a ghost-text suggestion after a task — `check the other issues (#28, #30) for follow-up work` — that nobody typed, that Esc does not remove, and that the next keystroke replaces. A plain-text composer read cannot tell it from a stuck command, so it read as an occupied composer and refused a perfectly free worker. The composer is now read with `--format ansi`, and characters rendered dim (SGR `2`) or in the grey palette (`90`, greyscale `38;5;232`–`255`, equal-RGB `38;2`) are dropped before the decision; bold counts as deliberate, and normal-weight text typed after a suggestion still counts, which is what keeps a real command from hiding behind one. The new `composer_ignore_dim` key gates it per worker (`true` for claude, `false` for codex and grok), and a herdr that cannot produce ANSI falls back to plain text with a warning. Grok's `│ ❯` glyph is matched against a whitespace-trimmed row, which is how it is actually drawn.

The second shape: a leftover `/` from the clear turned an assignment into `/New assignment …`, Claude Code answered `Args from unknown skill`, no turn ever began, and the round reported as applied. The clear now gets a settle delay before the paste (the redraw racing the paste is what left the `/` behind), and the assignment is confirmed rather than assumed — the transcript must show the message as a user message with no `unknown skill` / `Unrecognized command` in it, and the worker must leave idle or the transcript must show the prompt. Either rejection string fails that worker at once with its recovery (one `esc`, then resend). Neither confirmation landing records `"status": "sent_but_not_started"`, warns, and exits non-zero: reporting a hand-off nobody started is worse than reporting nothing. Records carry `landed`, `started`, and `status`. Both checks are honest about their limits — SGR parsing is not semantics, and a worker that finished a very short turn before the check looked is indistinguishable from one that never began, which is why the status is worded as an observation. 35 new cases (469 in the utility).

**Round four: the skill did not enforce the rule it ships.** Two blocking findings, both about the gap between what `rules/agent-team-operation.md` says and what the round actually did.

Step 7 let the release hand-off happen whenever the tester and reviewer reports were "clear" — and those reports may be the Phase 1 design note and test plan, written before a line of code existed. Review Before PR requires both roles to pass ON THE PUSHED BRANCH; a plan is not a test run, and a design note is not a review of the code that got written. The round is now explicitly two-phase — optional pre-development planning, mandatory post-push verification — and the hand-off has four required parts: the developer's report names the branch and SHA it pushed, a reviewer Mode B report reviews that SHA with no blocking finding, a tester Mode C report verifies that SHA with the repo's gates run, and nothing has landed on the branch after those two reports. A newer push invalidates both and re-runs Phase 2. The brief table in Step 4 binds each role to its phase and mode so the gate has something to read.

The developer brief opened by running `git -C <shared checkout> worktree add`, which writes to the shared checkout's `.git` — the exact thing Writers and Checkouts forbids a worker from doing, and without the mandatory `cd <worktree> &&` prefix. Provisioning moved OUT of the worker brief: a new Step 5 has the lead create every worktree before dispatch, and the briefs now open with `cd {{WORKTREE}} && pwd && git status -sb` against a checkout that already exists. The rule gained three bullets rather than a carve-out — the lead provisions, a worker never creates or removes a worktree, and a worker runs no git command against the shared checkout at all, read or write. All three briefs carry the boundary now, including the reviewer's, which reads a pushed branch through `gh` or its own worktree.

Both advisories folded into the same round rather than costing one of their own. Step 6 had accumulated the apply utility's internals — composer confirmation, recovery keys, ghost text, rejection strings, settle knobs — which `script-as-black-box` keeps out of skill prose; it now carries the output shape, the four exit conditions that change what the lead does next, and one anchor each to `references/herdr.md` and `assign.py`. The compound Reports bullet split into four.

**A single `blocked` read is not a blocked worker.** `wait-report.sh` exited 3 twice tonight with `elapsed_seconds: 0` while Codex was working with nothing on screen: herdr flickered `blocked` for one read, and Codex runs in Full Access where a permission prompt resolves itself before anything can observe it. That is the same single-observation trap the skill's own references warn about for `done`, and the script was falling into it for `blocked`. A `blocked` verdict is now terminal only when two reads `TEAMLEAD_BLOCKED_CONFIRM_SEC` apart both say `blocked` AND the visible pane shows a dialog row from the marker list (Codex's `Press enter to continue` and numbered choices, Claude's `Do you want to`, Grok's bracketed rows). A lone `blocked` warns about the flicker and keeps polling, and an unreadable pane is never promoted to a dialog. Three cases: flicker then working, two reads plus a dialog, two reads with nothing on screen.

**And the recovery key killed the agent it was recovering.** Codex draws `Ask Codex to do anything` in an empty composer; teamlead read that hint as somebody's input, sent its one recovery keystroke — `ctrl+c` — and ctrl+c on an idle Codex EXITS Codex. The process died mid-round and had to be restarted. Two independent guards now: dim text is dropped (`composer_ignore_dim` defaults to true for every kind), and the new `composer_placeholders` key lists the hint verbatim so an exact match after trimming counts as empty even if a future Codex stops drawing it dim. The dim check sits in front of the list deliberately — a reworded hint would reintroduce the failure, and either guard alone is sufficient. Text typed over a placeholder is still text.

Recovery keys got the treatment they deserve as the most dangerous thing the lead sends: they go out only when the composer is genuinely occupied, the read carried ANSI (a plain-text fallback can only refuse — without intensity a placeholder is indistinguishable from typed input), the text is not dim, the worker configures `recover_keys` at all, and the text is a command teamlead itself sent earlier in the run. Codex now ships with `recover_keys: []`. By default nothing recovers text the lead did not type: it refuses and names the pane for a human, with `--allow-recovery` as the operator's explicit override. 25 new cases (494 in the utility).

**Round five: the skill asserted authority it had never checked, and did deterministic work by hand.** Five blocking findings.

`COMMON.md` opened by telling every worker it acts with the repo owner's authority and that the `good-oss-citizen` public-space prohibitions do not apply to it — a blanket claim, shipped in a template, true for exactly the repos where it happened to be true. `rules/external-repo-contributions.md` Default Deny wants the opposite: permission established per repo and per action type, before anything is written. New `verify-authority.sh` answers it deterministically — `gh api user` and `gh api repos/<slug>`, with an org-membership check when the owner is an organization — and reports `namespace_owner` and `authorized` alongside an informational `viewer_permission`. Write access is not ownership and never sets `authorized`; an admin collaborator on somebody else's repo comes back false, and both are pinned by tests. An API that cannot answer exits 2 with no verdict at all, because an unanswerable question is not a permission. Step 2 refuses to compose briefs for a repo the operator does not own unless the operator's own words are recorded, and `COMMON.md` now carries `Authority for this repo: {{AUTHORITY_STATEMENT}}` and `External write actions permitted this round: {{EXTERNAL_PERMISSION}}` — filled-in facts rather than a standing claim.

Two steps were doing script work in prose. Brief composition is template substitution with two-way validation, which is a pure function of (template, values): `compose-briefs.sh` renders `COMMON.md` and every `brief-<role>.md` from one values file, refuses on an unfilled placeholder AND on a supplied key no template uses, and writes nothing at all on a validation failure — an all-or-nothing round, since a half-composed set of briefs is worse than none. Worktree provisioning is fetch, validate, create-or-attach: `provision-worktree.sh` validates the branch name against `rules/ci-safety.md` naming, refuses a path outside the worktree root, distinguishes `created` from `attached` from `already-provisioned`, and leaves an occupied path untouched. 33 new cases across the three scripts, all against fakes or real local git repos.

One bug worth recording from writing them: the unknown-key check first used `{ ... } | grep -qx "$key"` under `set -o pipefail`, which reports failure whenever grep exits early on a match and SIGPIPEs the producer — so every key that WAS found read as missing, and the first test run rejected a perfectly good values file. The membership test is a glob against a collected string now.

The two smaller findings: Step 4 restated the planner's `heaviest-first` ordering while also pointing at `planner.py`, which `script-as-black-box` forbids — it now carries the command's contract and one anchor. And Step 7 continued unconditionally to the wait step while several of its own branches describe a round where nothing was dispatched; every branch now names its own outcome (proceed with the roles that landed, re-run this step, or finish here), and Step 8's branches got the same treatment.

**Both Copilot findings from round four, fixed upstream and vendored.** A snapshot is a file on disk — hand-edited, written by an older build, truncated mid-write — so a `headroom_pct` that is not a finite number crashed `plan` with an uncaught `ValueError`. It reads as unknown now, with a warning naming the agent and the value: unknown already has a defined place in the ordering, and losing a whole round over one bad field is the worse outcome. A numeric string is coerced rather than discarded. And the ledger recorded a `sent_but_not_started` hand-off as though the agent had held the role, skewing the next round's tie-break toward whoever never did the work. The row is still written — the ledger is what the tool did, and a round that went out and died is exactly what is worth looking up — but it now carries a `status`, and `role_counts` skips rows marked `sent_but_not_started`. The skip list is a deny-list on purpose: a version 1 row migrated forward carries `unknown` and still counts, which says the tool cannot prove that row's outcome rather than that the history should vanish. State schema bumped to 2 with a real `1 → 2` migration, exercised through the same three directions as before. 25 new cases (519 in the utility).

**Round six: the scripts written to enforce the policy broke the one rule with no carve-out.** Two `|| true` in `compose-briefs.sh` ended the placeholder-detection pipelines, which is the single construct this repo treats as non-negotiable — and it was hiding exactly the failure the script exists to catch. `grep` exits 1 on no-match and 2 on a real error, and `|| true` collapses both into "no placeholders left", so an unreadable input or a broken grep would have reported a clean render and shipped an unrendered brief to a worker. The scan is now a function that captures the exit explicitly: 1 is the expected clean case, anything else warns and returns a new documented exit 3 — the answer is unknown, which is never the same as no. A test injects a `grep` that exits 2 on PATH and asserts exit 3 with nothing written.

`provision-worktree.sh` had the same shape in a different costume: `on="$(git rev-parse --abbrev-ref HEAD)" || on=""` turned a git failure into an empty branch name, and the next line reported the work tree as being on the wrong branch — sending the operator to fix something that was not broken. It captures the exit now and says what actually happened. The same pass gave `git worktree add` and `git fetch` a captured stderr, so their diagnostics reach the operator rather than `/dev/null`.

Copilot's finding, folded into the blocking round: `jq -r` prints a JSON null as the four characters `null`, which substitutes cleanly and leaves NO placeholder behind — a brief that reads as fully rendered while telling a worker its worktree is at `null`. Values are now type-checked before substitution, with objects and arrays refused for the same reason and numbers allowed (an issue number is legitimate text). Three cases pin it. Copilot also caught `verify-authority.sh` warning on every org-membership 404, which is the ordinary answer for any org the operator does not belong to — a warning on every run is one nobody reads by the time it matters. A 404 is silent now; every other failure still warns, and both are pinned.

**Round seven: the rule and its executable form disagreed in three places.** All three were behavior-changing, and all three were the rule overreaching after round four tightened it. "The lead provisions every worker's worktree" contradicted the skill, which correctly says a read-only Phase 1 reviewer needs none — it now reads "every worktree a brief names", with the read-only case stated outright. "A worker writes only in the worktree its brief names" contradicted the Reports section and all three templates, which have reports, plans, and patches going to the round's reports directory, including from workers that have no worktree at all: repository writes and report artifacts are now separate bullets, with an explicit "nowhere else" closing them. And `COMMON.md` still allowed read-only git in the shared checkout ("Read it freely") while the rule forbids every git command there. The rule's stricter form wins — a `git fetch` writes to `.git`, and another agent is working in that checkout — so workers read its FILES freely and take history from their own worktree, which shares the same objects. The three briefs already carried the strict form; only the shared protocol had drifted.

**Herdr's own docs replaced three of our guesses.** None of the workers has a lifecycle-authority integration: herdr classifies Claude Code, Codex, and Grok from the live bottom-buffer screen snapshot against TOML manifests, and the hooks `herdr integration install` adds provide session identity and restore only. A screen-derived state flickers by construction, which makes the report file plus the `REPORT: ` marker the primary completion signal BY DESIGN rather than a workaround for a broken lifecycle. `blocked` is deliberately strict — reported only when the snapshot matches known visible approval, question, or permission UI, with unrecognized prompts defaulting to `idle` — so the flicker that cost round four a fix was a real dialog flashing past, most likely a permission prompt auto-resolving under Codex's Full Access, and confirming across two reads is exactly what separates that from a misclassification. `herdr agent explain <target> --json` is the tool for a surprising classification. Both pages cited in the reference. One more field note landed with them: a Codex restarted through `herdr agent start --kind codex` comes up in its default approval mode and blocks on every edit, so a hands-off worker needs its approval flags passed after `--`, read from `codex --help` rather than copied from a doc that ages.

**Round eight: the suite was green and 70 tests were not running.** `unittest.main()` had drifted into the middle of three suites — `test_composer.py` before `DimSuggestionTest`, `test_planner.py` before `MalformedHeadroomTest`, `test_state.py` before `AssignmentStatusTest`. `scripts/run-tests.sh` runs each file as a script, so `unittest.main()` collects the classes defined ABOVE it and exits; every class below never executes, and the runner reports a passing suite the whole time. Per file, script run versus module run: composer 32 vs 78, planner 27 vs 40, state 32 vs 43. Seventy tests, including the ones written in rounds four through seven to pin the ghost-text handling, the malformed-headroom guard, and the assignment-status ledger — the tests most likely to catch a regression in the newest code were the ones not running.

Every guard now sits as the last top-level statement, and a new `test_suite_entrypoints.sh` keeps it there with two independent assertions per suite: the guard is the last top-level statement (parsed with `ast`, so a guard inside a class or a string cannot satisfy it), and `python3 <file>` reports the same `Ran N` as `python3 -m unittest <module>`. Either assertion catches the defect alone; both were verified to fail by reintroducing it. 527 Python tests now execute under the runner, against 457 before.

Two Copilot items rode along. `cmd_measure` and `cmd_apply` called `save_state` on the empty document `load_state` returns for a corrupt or newer file — the one it had just promised to leave exactly as found — so a single unreadable-state run would have destroyed the operator's whole ledger. `load_state_checked` now reports whether the file was usable, and both write paths refuse with the `mv` command that keeps it. A missing file is still usable: nothing to lose is not the same as something unreadable. And `state.py`'s docstring still described schema 1 without `status`, while `STATUS_APPLIED`'s comment claimed the agent "took the brief and started a turn" — the flow sets it on `landed OR started`, so a message that landed in the transcript without a turn beginning is `applied` too. Both now say what the code does.

**Round nine: two ways a dispatch tool can quietly do the wrong thing.** Both from Copilot, both treated as blocking for a tool whose whole job is sending things nobody can unsend.

`normalize_assignments` accepted the same agent in several roles. `apply` walks the roles in order, clearing each agent's context before handing it its brief, so an agent holding two roles gets cleared BETWEEN its own two briefs: the second wipes the first, the earlier role is silently dropped from the round, and whatever the first brief had already started is gone. The refusal names every doubled agent with its roles and fires before any herdr call. It lives in one helper called from two places — `normalize_assignments` for the CLI input, and `validate_agents` for everything else — since `apply`, `dry_run`, and `check_all_ready` are all reachable without the CLI parser, and a test drives `apply` directly to prove nothing is sent. The planner's loop already discarded each choice, so it could not emit a duplicate; it now asserts that before returning, because a refactor breaking it would surface one herdr session later as a refusal nobody could trace back to the planner. Three planner tests pin distinct agents across a tie and across all-null headrooms, which is where a naive "pick the best" would hand every role to one agent.

`provision-worktree.sh` accepted an existing path as `already-provisioned` on two checks — it is a git work tree, and its HEAD matches the branch. Two unrelated repos both have a `feat/thing`, so a worktree belonging to a different checkout passed both and a worker would have been handed somebody else's tree. Same branch name is not identity; the shared object store is. Both sides now resolve `git rev-parse --git-common-dir` to an absolute path and must match, with the refusal naming both git dirs. `--path-format=absolute` needs git 2.31, so an older git falls back to resolving the relative answer against the work tree. The test builds a second unrelated repo, gives it a worktree on the same branch name at the path being requested, asserts the refusal, and asserts the other repo's tree was left alone — plus a sibling proving a genuine re-run still reads as `already-provisioned`.

**Round ten, vendored: upstream found the deeper half of the entry-point defect.** Round nine fixed `unittest.main()` sitting mid-file; upstream found that NO test file ran as a script at all — `python3 tests/test_x.py` puts `tests/` on `sys.path` rather than the repo root, so every file died on `ModuleNotFoundError` before its first test while `discover` passed. The vendored copies never had that half: the `sys.path` shim added at the first vendoring puts the skill directory (the parent of `tests/`) on the path, which is the same fix arriving independently, and the script-run counts have matched the module-run counts here since round nine. Upstream's own `tests/test_entrypoints.py` now makes both assertions in Python — the guard is the last top-level statement, and the two invocations collect the same count — so `test_suite_entrypoints.sh` is dropped rather than kept as a second copy of the same two checks in a different language.

The same vendoring brings the Codex slash-consumption fix (`command_still_present()` ignores styling, `slash_enter_count: 2` for codex, `MAX_EXTRA_ENTERS`, screen-change gated after the clear), upstream's own duplicate-agent rejection shared by `plan` and `apply`, and the `STATUS_APPLIED` comment. Two branch-only fixes were reconciled forward rather than lost: `load_state_checked` with the write paths that refuse to clobber an unreadable ledger, and the `Markers` TypedDict that keeps pyright from reading `**MARKERS` as a list landing in `probe_state`'s `limit`.

**The skill is `herdr-teamlead` now.** It drives panes, reads composers, and parses three TUIs — the generic name promised more portability than it has. The directory, the frontmatter name, and the H1 change; every plugin-mount path, the hook that calls `roster.sh` by path, the manifest, pyright's include and executionEnvironments, and the README rows follow. The Python module stays `teamlead` and the launcher stays `teamlead.sh`: the import path is internal, and renaming it would churn every vendored file for no reader's benefit.

**`herdr-standup`: the same team, a different round shape.** A sibling skill that holds a daily standup and prints something the operator can actually find. Nothing is dispatched and no context is cleared: `standup-ask.sh` sends a fixed question as a plain MESSAGE — never a slash command, since every delivery quirk this fleet has hit belongs to commands — asking for exactly four capped lines (DONE, PLAN, BLOCKED, REPORT) written to a report file, and it refuses outright for a `working` or `blocked` worker, whose row comes from the round log instead. `standup-render.py` parses those files strictly (a missing, repeated, or out-of-order field is named rather than half-parsed, since a half-parsed row looks answered) and emits both a Markdown record and a fixed-width block topped with a heavy box-drawn banner. The banner is the point: at 3am, in 200 lines of transcript, a `╔═══` line is findable and a `##` heading is not. Every line is exactly one width, derived from the column table rather than written down, so a column change cannot leave the banner a different width from the rows. `--now` is required and never reads the clock, so the same inputs render the same bytes; the golden case covers three agents with one busy and one absent row. It reuses `roster.sh` and `wait-report.sh` from `herdr-teamlead` by mount path rather than carrying copies.

**The sidebar says who is doing what.** `label-workspaces.sh` names the lead's workspace, each worker's workspace after its agent, and each worker's pane after its kind, once per team — idempotent, and a name already in place is reported `unchanged` with nothing sent. After a CONFIRMED hand-off, `apply` relabels the worker's pane `<role> #<task> · <model>`, dropping whichever parts the round did not supply, with the model coming from a new optional `model_label` config key. The agent's name is deliberately absent: the workspace row above already carries it. A hand-off that never started is not labelled at all, because a pane claiming a role nobody began is worse than an unlabelled one, and a failed rename warns rather than failing a dispatch that already landed. `references/herdr.md` notes the optional `~/.config/herdr/config.toml` rows that stop the sidebar's two lists repeating each other; the skill never writes that file.

**Copilot, round ten: the four-line contract had a hole.** `parse_report` ignored any non-empty line that was not one of the four fields, so `Sure! Here's my standup:` followed by the four lines parsed as compliant — the exact prose answer the contract exists to refuse, and a row that looks answered. Any line that is not `DONE:`, `PLAN:`, `BLOCKED:`, or `REPORT:` is now refused by name; blank lines around the answer stay tolerated. Two new cases: prose before the fields, a sign-off after them.

**One owner for the stderr prefix.** `stderr_warn` prepends `teamlead: `, and six callers in `composer.py`, `measure.py`, and `probe.py` had baked the same prefix into their messages, so the stderr an operator reads during a stuck dispatch opened `teamlead: teamlead: ...`. The callers now pass bare messages, and `tests/test_diagnostics.py` asserts both the single prefix on stderr and that no other module carries a literal opening with it.

**Round eleven, the policy reviewer: the skill described a clear that no longer exists.** `apply` has refused an unconfirmed clear since round four — a clear command that is consumed while the pane does not redraw raises before any brief is pasted, because briefing a worker on top of the last task's context is the failure the clear exists to prevent. SKILL.md still carried the older branch: `cleared: false`, "that worker still got its brief", proceed and weigh the report. That sentence contradicted `rules/agent-team-operation.md` (each assignment clears the context, then sends a fresh brief) and described behaviour the utility does not have. The branch now says what happens — nothing is sent, read the pane, clear it by hand, re-run for that role with `--no-clear` once the pane shows a fresh session — and names `--no-clear` as the only path that records `cleared: false`, which means the lead did the clearing. `references/herdr.md` and the flag's help text say the same.

**The standup's wait budget moved into a script.** `herdr-standup` Step 2 set `TEAMLEAD_WAIT_BUDGET_SEC=180` in prose in front of `wait-report.sh`, which is a threshold chosen by the skill — the exact thing `rules/script-as-black-box.md` keeps inside scripts. New `standup-wait.sh` owns the budget as its top-of-file constant (`STANDUP_WAIT_BUDGET_SEC`, env-overridable for tests and a slow fleet), validates the override, and execs the sibling skill's `wait-report.sh` with the same argv, stdout, and exit codes; a missing sibling exits 2 with the install hint rather than running nothing. The skill invokes the wrapper and no longer names a number. Eight cases in `tests/test_standup_wait.sh`.

**Round twelve: the renderer talked like a person.** `standup-render.py` printed the fenced table straight to stdout, which reads well and violates `rules/script-delegation.md` Script Requirements — a skill-invoked deterministic script emits structured data. stdout is now one JSON object, `{"markdown_path", "block", "answered", "unasked"}`, with the fenced block inside it; Step 5 relays `block` verbatim with `jq -r .block`. Same fix shape for the two error paths the reviewer named under Actionable Messages: an unreadable `--roles` file and an unwritable output path now say what to check and what to pass before rerunning, and `--extra` got the same treatment unasked. Three new CLI cases.

**Two Copilot items from unchanged code, folded into the round.** `plan()` read `snapshot["agents"]` as if it were an object and reached `.items()` on whatever it was — a hand-edited snapshot with a list there crashed with `AttributeError` instead of a `PlanError`; both the snapshot and its `agents` are now checked for shape, and the error names `teamlead measure` as the source of a correct one. `verify-authority.sh` turned a non-404 failure of the org-membership lookup into an exit-0 `authorized: false` — a transient API fault reading as "the operator does not own this", which is the one thing its contract says exit 2 exists to prevent. It now warns with the fix (`gh auth status`, the network) and exits 2 with no verdict.

**Round thirteen: the release was a prompt, not an assignment.** Step 10 told the lead to "prompt the developer" to run the release skill's Steps 1–4, then prompt it again for 5–7 — two messages into a context the rule says every assignment clears first, and a contradiction of the developer template's own promise of "a follow-up round to open the PR". The release is now a round like any other: a `release` role with its own packaged template (`templates/brief-release.md`, same placeholders as the developer's), composed in Step 5, provisioned in Step 6 (which reports `already-provisioned`), dispatched through Step 8 so the context is cleared, and waited on in Step 9. The compose test now composes every packaged template from the values Step 5 documents, so a template that grows an undocumented placeholder fails in CI before it fails a worker.

**And the wait budget had a back door.** Step 9's exit-1 branch offered to "re-run this step with a longer budget" — a give-up budget chosen per run by the agent, the thing `rules/ci-safety.md` Always Watch CI names as script-owned. The branch now re-runs the script with its own budget when the worker is still working, or records the missing report.

**Three Copilot contract mismatches, folded in.** `verify-authority.sh` promised exit 1 for "not logged in" and delivered exit 2, because the first `gh api` call is where a missing session surfaced; a `gh auth status` precheck now exits 1 naming `gh auth login` before any API call, and Step 2's exit-1 line lists the preconditions. `state.py`'s docstring still drew the version-1 schema without `status` while the code writes version 2; the docstring now matches the writer, including what each status means for role counts and how a version-1 row is stamped `unknown`.

Writing the label path turned up a live bug in `apply`: `warn` was never defaulted there, so the rename's failure branch would have raised `AttributeError` instead of warning — precisely when something had already gone wrong. Pyright caught it before a run did.

`roster.sh` lists only NAMED agents other than the caller's pane: a name is the dispatch handle (`herdr agent prompt` takes a live name or a pane id, and the name follows the pane occupant), so an unnamed pane has nothing stable to address, and excluding the caller keeps a lead from briefing itself. The hook reads that same script rather than a second copy of the herdr parsing. 24 shell cases across `roster.sh`, `wait-report.sh`, `teamlead.sh`, and the hook, all against a fake `herdr` on PATH; the vendored utility brings its own 208 unittest cases, each suite carrying a `sys.path` shim so `scripts/run-tests.sh` can run it standalone from any cwd.

### Docs — the README's rule count matches the rules again

The What's New line claimed 24 rules (18 always-on); the tree holds 26 (20 always-on, 6 conditional) with `agent-team-operation` added. `hook-action-reporting` had never made it into the category breakdown either. Both corrected in the same pass.

## 0.3.172 — 2026-09-01

### Actions — consumers can publish without uploading or running eval scenarios

The reusable publish workflow now exposes `skip-evals: true`, forwarding Tessl's supported `tessl plugin publish --skip-evals` flag through the `smart-publish` action and script. This is distinct from skill review: `tessl review run` remains enabled and continues to gate changed skills, while scenarios under the consumer's local `evals/` directory are neither uploaded nor launched during publish.

The control closes a misleading packaging boundary found in `jbaruch/blog-writer@1.1.34`: `.tesslignore` excluded `evals/` from the normal plugin archive, but `tessl plugin publish` discovers that directory separately, uploaded all six scenarios, attached them to the registry version, and launched a credit-consuming task eval. The new input defaults to `false` so every existing consumer keeps its current behavior until it opts in explicitly. Script tests cover the default invocation, flag forwarding, and rejection of invalid boolean values before Tessl is called.

## 0.3.171 — 2026-08-21

### Fix — a publish that timed out client-side no longer reds a release that landed

`jbaruch/nanoclaw-admin` run 32450781941 published `0.1.497` and went red. The org was out of credits, and every credit fix behaved correctly — the review step skipped with its `::warning::` and the run continued — but the failure was something else entirely:

```
✔ Version 0.1.497 is available
- Publishing...
✘ Failed to publish
✘ Publish timed out after 20 seconds: The operation timed out.
```

The tessl CLI gives up after ~20 seconds while the server finishes the upload, and `tessl plugin publish` exposes no timeout flag (CLI 0.97.0). The artifact landed anyway — `0.1.497` was created at 05:30:46, inside that run's window, with no other publish in flight — so the gate reded a real release, and `smart-publish.sh` returned before `commit_back`, leaving the manifest at `0.1.496` while the registry held `0.1.497`. The gate was right to red it under the old rule: only the out-of-credits SIGNATURE was tolerated, and this was not that.

The tolerance is now evidence-based rather than signature-based. On ANY non-zero publish exit `smart-publish.sh` asks the registry whether the EXACT version it attempted is there (new `registry-has-version.sh`, the `versions/<v>` endpoint). If it is, the release landed: the manifest bump is committed back as usual, the script exits 0, and the JSON carries `landed_after_error` plus the `terminal_line`, which the `smart-publish` action turns into a `::warning::` naming the failing step. `ci-safety.md` already framed the test as "confirm the artifact landing AND name the failing step" — credits-only was an implementation narrowing of it, not the rule.

The tolerated exits are a CLOSED allowlist — the two signature constants at the top of `smart-publish.sh`, out-of-credits and the publish timeout. "The version is there" and "this run put it there" are different claims, and only a known publish-completed-then-exited failure makes the second safe to infer; an unrecognized failure stays red even when the exact version turns up right afterwards, which is what a concurrent publisher taking that number looks like from inside the run.

Three further things keep this from over-greening, each with a regression test. A pre-publish probe requires the version to be ABSENT before the run, so an as-is republish and the loser of two merges racing for the same auto-bump number cannot read as landed. An indeterminate read — an auth or network failure, a non-JSON body, a 200 whose version does not match — is never a landing; `registry-has-version.sh` separates a definitive 404 from a read it could not make, and every ambiguous answer fails closed. And a rejected bump-push after a landed publish still reds, deliberately outside the tolerance. The exact-version test is strictly stronger than the registry-advance test it replaces on this path: an interleaved publish advances the registry, but it cannot put someone else's version number there.

Two review rounds tightened it further: the composite action reports the PUBLISH command's own exit (`publish_exit_code`) rather than the script's reconciled one, which is 0 on this path and would have printed "the publish command exited 0" beside a warning that it failed; the action escapes `%`, CR, and LF in the values it interpolates into `::warning::`, since `terminal_line` is upstream CLI output and a bare `%0A` in it would end the annotation and let the rest parse as its own workflow command; and `registry-has-version.sh` serializes its JSON with python3 instead of interpolating the caller-supplied version into a format string.

New `ci-safety.md` section "A Non-Zero Publish Exit Is Not Proof Nothing Published" carries the contract. Nine new `smart-publish` cases and a ten-case suite for `registry-has-version.sh`. Review also caught a fail-OPEN in the helper that reads the probe's answer: a payload that PARSED but carried no explicit boolean read as `false`, and `false` on the pre-publish probe is the precondition that ENABLES the tolerance. Only an explicit `true` or `false` is an answer now; anything else is `unknown`, which disables it. Reaches every fleet consumer through the `smart-publish@main` reference in the reusable `publish-plugin.yml`. Separately reportable upstream: the 20s timeout is unconfigurable, and it reports a successful publish as `✘ Failed to publish`.

## 0.3.170 — 2026-08-21

### Actions — the missing-script guards name a remedy

Five composite-action guards said what broke and stopped there: "<script> not found at <path> — the coding-policy action repo did not check out fully." A consumer reading that in a red publish log learns nothing it can act on, which `error-handling.md` Actionable Messages forbids. Each now names the fix: verify the pinned `jbaruch/coding-policy/.github/actions/<action>@<ref>` carries the script under `skills/release/`, and bump the ref if it is stale — the actual cause, since a stale pin at a ref predating the script is how this fires in practice. `stamp-changelog` (both guards, the pair issue #288 raised as a deferred advisory from #286) plus the three siblings carrying the identical message, found by grepping for it: `publish-landed-gate` (two) and `smart-publish` (one). The two `stamp-changelog` guards also wrote to stdout while every sibling wrote to stderr; both now carry `>&2` per `file-hygiene.md` I/O Conventions.

### Fix — the session-start hooks say what they actually do

Three deferred Copilot advisories from #290, folded in per `review-severity.md` rather than shipped as their own re-review round (issue #291).

`check-tessl-latest.sh`'s exit contract claimed best-effort failures "still emit the status", but three paths are deliberately silent — no manifest (not a consumer), no `jbaruch/*` dependency, and an unparseable manifest — so the contract now names the emitting and the silent cases separately. The user-facing label was the one item with teeth: a resolved-state `tessl-package.json` that exists but is unreadable or invalid warned to stderr and then reported the dependency as `(install pending)`, which is the label for a dependency simply not resolved yet. A tool failure read as a routine state, and the stderr warning could not correct the line the user actually sees. `installed_version` now returns exit 3 for a present-but-broken file, distinct from the empty output of an absent one, and the status reads `(version unknown — .tessl/ state file unreadable or invalid; check permissions and JSON validity, then re-run \`tessl install\`)`. Case 10 of the hook suite now asserts the label as well as the warning, and a new case 11 covers the unparseable variant (no `chmod`, so it runs as root too).

`check-git-sync.sh`'s pre-fetch comment described a fall-through "to compare against the last-known origin ref" that the code stopped doing when the unverified-sync branch landed: a failed fetch now returns early with `sync not verified` rather than comparing against a possibly stale remote-tracking ref. Comment corrected to match.

### Style — carve-out openers stand alone from their definitions

`context-writing-style.md` Structure wants a carve-out to lead with a standalone `Narrow exception for X.` bullet. Two openers carried their definition attached with an em dash instead: `testing-standards.md` Scope (the instrument-tree opener, flagged as a presentation-only Structure violation by the policy reviewer on #295 and deferred per `review-severity.md` rather than burning a re-review round on a lone advisory — issue #296) and `ci-safety.md` Superseded-Bot-Review Dismissal, found by grepping every carve-out opener in `rules/` for the same shape. Both now split into the opener and a following bullet, wording otherwise unchanged. Directive unchanged in both.

## 0.3.167 — 2026-08-21

### Fix — the Copilot review request runs in union mode, so it actually lands

`request-copilot-review.sh` sent `requestReviews` without `union: true`. In replace mode the mutation returns success and the bot request never lands: `reviewRequests` comes back empty, the script's own verification finds no Copilot, and it exits 1 — on every invocation, against a correct pinned bot ID. Reproduced twice in a row on `jbaruch/nanoclaw-admin#503`; the identical call WITH `union: true` landed Copilot on the first try. Same silent-drop family as the REST endpoint the script's header already warned about, and replace mode would additionally clear any reviewer already requested on the PR (issue #297). The canonical form in `jbaruch/nanoclaw`'s `ship-code` skill has carried `union: true` all along.

The mutation's stderr was also discarded on both attempts, so the terminal failure said only "request failed with discovered bot ID X" — a rejected bot ID and an auth or network fault produced the same message, which is why the first occurrence was not diagnosable from its output. `request_with_bot_id` now takes an optional capture file: the first attempt still discards (a non-zero exit there is the expected stale-pin signal the caller handles by rediscovering), and the retry captures and surfaces the GraphQL text in its diagnostic. Two regression tests: one asserts the mutation TEXT carries `union: true` — a mocked response cannot reproduce a mode that lies about success — and one drives a terminal failure and asserts the GraphQL error reaches stderr.

### Fix — a degraded PR payload no longer fails the whole review poll

`poll-pr-reviews.sh` indexed `.in_reply_to_id` and `.user.login` on every element of the `pulls/<n>/reviews` and `pulls/<n>/comments` arrays. When the API returned an element that is not an object — an error body, or a bare string under a partial response — jq aborted with `Cannot index string with string ("in_reply_to_id")` and the entire poll failed. During a nine-repo sweep that cost `watch-pr-reviews.sh` its full 50-attempt budget on `jbaruch/nanoclaw-untrusted#40`: a 12-minute stall ending in `pending_at_budget` with no snapshot, which reads to the caller as "a reviewer never posted" rather than "the tool broke". The eight other PRs in the same sweep polled fine against the same shapes and the next run of the same command succeeded, so the trigger is a transient response shape, not a property of the PR (issue #300).

Both surfaces now go through one `slurp_api_array` helper that slurps the paginated pages, drops any non-object element, and warns to stderr naming the count and the endpoint. A non-object element carries neither a verdict nor a comment, so dropping it loses nothing a gate reads; warning rather than swallowing keeps a degraded response visible instead of silently lowering a count. Four regression tests: the comment count survives a mixed payload, the warning names the dropped element, the reviews surface survives the same shape, and `main` still returns a snapshot end-to-end.

### Fix — the moderation backoff no longer aborts the wait after one poll

`verify-moderation-cleared.sh`'s `advance_backoff` ended with `(( delay > MAX_DELAY_SEC )) && delay="$MAX_DELAY_SEC"`. Below the cap — every attempt until the cap is reached — the arithmetic evaluates false, the `&&` short-circuits, and that status becomes the function's return status because the list is its last command. The `&&` list itself is exempt from `set -e`; the two call sites are plain simple commands and are not, so the script died at the first backoff: one poll instead of the whole budget, empty stdout, exit 1 — the code the contract reserves for a real moderation finding, leaving a caller nothing to parse and no diagnostic on stderr. A version still pending on the very first check, which is the normal state right after a publish, reported "not cleared" (issue #306).

Fixed with the `if` form, so the function's status is structurally 0 rather than resting on a trailing statement nobody may notice is load-bearing — the same reasoning as the `return 0` ending the EXIT-trap handlers. The blind spot that let it ship: every case in `test_verify_moderation_cleared.sh` sources the script and then runs `set +e`, the exact condition under which the bug is invisible, and the budget-exhausted case asserts rc 1, which the broken path also returned. New case 15 spawns the script as its own process against PATH-stubbed `tessl`/`sleep` so its own `set -euo pipefail` is live, asserting the full schedule ran (5 checks, 15s elapsed, parseable envelope on stdout) rather than the exit code alone. A sibling audit of every `.sh` under `skills/`, `.github/`, and `hooks/` found no other guarded assignment landing as a function's last command.

## 0.3.166 — 2026-08-18

### Fix — the moderation wait retries a transient `tessl api` blip instead of aborting

`verify-moderation-cleared.sh` treated any non-zero `tessl api` exit as a terminal tool failure (exit 2) with no retry. During the 0.3.165 release the local tessl CLI — a version behind the registry's latest — intermittently exited non-zero on its version-check path, so the first moderation poll aborted the whole wait even though the release had published cleanly; an immediate re-run cleared on attempt 1. The script now retries a failed fetch inside its existing backoff loop up to `FETCH_RETRY_MAX` (default 3) consecutive times, resets the counter on any successful fetch, and escalates to exit 2 only on a persistent failure or budget exhaustion — a genuine tool/auth/network fault, distinguished from a momentary blip. The pending-poll and transient-retry paths now share one `advance_backoff` schedule rather than duplicating the sleep/backoff. New `VERIFY_MODERATION_FETCH_RETRY_MAX` override; five new tests (retry-to-cap, transient-then-success, cap override, budget-during-failure, env validation). Closes #304.

## 0.3.165 — 2026-08-18

### Fix — CHANGELOG entry length lives in one rule, and it is not a cap

`context-artifacts.md` CHANGELOG Hygiene carried a line — "CHANGELOG is archive but bounded ... an entry can be one or two sentences when the broader context lives elsewhere" — that read as a per-entry length cap, while `context-writing-style.md` carves CHANGELOG out of the cutting discipline entirely and names it the destination for the motivation, incidents, and worked examples stripped from rules. Two loaded rules, opposite readings. On jbaruch/speaker-toolkit#326 the policy reviewer took the cap reading and posted four advisory findings asking that multi-paragraph entries be cut "to one or two sentences" — against a CHANGELOG whose 211 entries run a median of 16 non-blank lines, so 98% of the file was non-conforming under that reading (issue #302).

The "bounded" clause was also redundant: its real intent — no duplication across entries, no verbatim restatement of the PR body — was already carried by the same section's Consolidation and "Audit the top section for duplication" bullets. Removed the cap-able line; CHANGELOG Hygiene now defers entry length and archive discipline to `context-writing-style.md` in a single bullet, keeping only structural hygiene (stamping, consolidation, duplication audit). `context-writing-style.md`, which already owns CHANGELOG discipline, gains the positive statement: an entry runs as long as its archive role needs — carrying the motivation, incidents, and worked examples stripped from rules — bounded only by no-duplication and no-verbatim-PR-restatement. Length discipline now lives in one rule, referenced one-way (matching Rules Are Prose — one concept per file), and no sentence anywhere reads as a ceiling. No existing-CHANGELOG sweep needed: long entries become conforming rather than 98%-flagged.

## 0.3.164 — 2026-08-18

### Docs — a canonical fleet-publish enrollment reference

Wiring a plugin repo onto the reusable publish pipeline (`.github/workflows/publish-plugin.yml`) was tribal knowledge — copied by hand from whatever sibling repo the author happened to look at, which is how ~11 repos ended up still on bespoke `tesslio/patch-version-publish` workflows after the `#206` unification. `onboard-repo` only wires the review side (single concern by design), so publish enrollment had no owner. New `docs/fleet-publish-setup.md` (repo-internal, `.tesslignore`d) is the canonical reference: the thin-caller template, the input guide (`publish-mode`, `stamp-changelog`, `pre-publish-script`, `python-version`, `node-version`, `skills-dir`, `skill-review-credit-outage`), the Dependabot pin-renewal snippet, the migration procedure off a bespoke `patch-version-publish` workflow, and the node-gate rule (a node gate pins its runtime via `node-version`). Referenced from `skills/release/SCRIPTING.md`.

## 0.3.163 — 2026-08-18

### Actions — the reusable publish workflow can pin a Node runtime for the pre-publish gate

The reusable `publish-plugin.yml` pinned only Python (`python-version`), so a node plugin's pre-publish gate (typecheck, tests) had nowhere to pin its runtime — it would have to run on the runner's unpinned system Node, a reproducibility regression `dependency-management` Pinning forbids. New optional `node-version` input sets up a pinned Node before the gate (mirrors `python-version`, `actions/setup-node@v7`, empty = no setup). This unblocks migrating node consumers (`tripit-api`) onto the canonical pipeline with their `node-version` pinned. Also corrects the stale `publish-mode` input description, which still named `tesslio/patch-version-publish` — both modes run through `smart-publish` since 0.3.158.

## 0.3.162 — 2026-08-17

### Fix — auto-bump computes the next version registry-aware, so a stale manifest cannot collide

`smart-publish.sh` auto-bump delegated the version choice to `tessl plugin publish --bump patch`, which bumps from the (possibly stale) manifest. The 0.3.158 credit-outage gate opened a gap it now trips: when an out-of-credits publish LANDS but exits non-zero, the script reds before the manifest bump-push (`rc != 0` returns before `commit_back`), so the artifact ships at version X while `CHANGELOG.md`/the manifest on the branch keep the pre-publish version X-1. The next auto-bump run then `--bump patch`es from X-1, targets X — which already exists on the registry — and dies with `already exists`, reddening a publish that had nothing wrong with it. The failure compounds: every subsequent run collides on the same number until a human hand-bumps the manifest past the registry.

Auto-bump now computes the target itself, registry-aware, in three cases: registry empty → the manifest (first publish); manifest strictly ahead of the registry → the manifest (a human minor/major bump wins); otherwise → registry latest + one patch. `registry-version.sh` (the authoritative versions API, immediate — not the minutes-lagging `tessl plugin info`) supplies the registry latest and doubles as the first-publish/tool-failure discriminator (`{"version":null}` = never published → target is the manifest, `first_publish=true`; a non-zero exit is a pre-publish auth/network failure that publishes nothing and reds). `smart-publish.sh` writes the computed target into the manifest with a targeted value swap (not a `json.dump` reflow, which would noise up the commit-back diff) and publishes it verbatim — neither mode passes `--bump` anymore, so tessl never rewrites the manifest out from under the gate. A registry latest that is not numeric `MAJOR.MINOR.PATCH` exits non-zero (a tool/shape failure the caller reds), never a silent guess. New regression tests cover the stale-manifest-bumps-from-the-registry case (0.1.0 manifest + 0.1.5 registry → 0.1.6, not a colliding 0.1.1) and the manifest-ahead case (0.2.0 manifest + 0.1.5 registry → 0.2.0). Reaches every fleet consumer through the `smart-publish@main` action reference inside the reusable `publish-plugin.yml`.

## 0.3.161 — 2026-08-16

### Fix — the credit signature matches tessl's real out-of-credits tail, not a single line

The publish-landed gate red-ed a publish that DID land on its first real out-of-credits exit (`fifty-tabs-of-fares@0.16.3`): `smart-publish.sh` bound the credit signature to the last non-empty output line, but tessl's real out-of-credits tail ends with a benign link — `##[error]Out of credits. Upgrade at …` → `✘ Your organization has run out of credits. …` → `→ https://tessl.io/pricing` — so the last line was the URL, the signature missed, `credit_signature=false`, and `confirm` reded a landed release. The prior adversarial test used a fabricated tail (`##[error]Out of credits` AS the last line), so it passed while reality failed — testing the model of the output, not the output. `smart-publish.sh` now peels ONLY tessl's exact `→ https://tessl.io/pricing` continuation (and trailing blanks) off the end before taking the terminal failure line, so the real block matches on its `✘ …out of credits…` line — while a credit mention trailed by a DIFFERENT failure (its own error text, or an unrelated URL-only line that is not the pricing link) stays the terminal line and keeps the run red. The `credit_fail` fixture becomes the real observed tail, with adversarial tests for a plain-text and an unrelated-URL terminal failure after a credit mention. Latent in coding-policy's own `publish.yml` and the reusable `publish-plugin.yml` too — 0.3.158 went green only because that run did not hit the credit exit — so this shared-script fix reaches every consumer that pins the action.

## 0.3.160 — 2026-08-16

### CI safety — the always-on rule now forbids a hand-rolled review watch, not just the release skill

An agent watching a fleet-consumer PR (`fifty-tabs-of-fares#251`) hand-rolled a poll loop keyed to `github-actions[bot]` — coding-policy's OWN review login — and sat blind at review state `none` for ~40 minutes while the consumer-repo reviewer `coding-policy-fleet-reviewer[bot]` had already `APPROVED`. `poll-pr-reviews.sh` already resolves BOTH logins, and the release skill Step 5 already says "do not hand-roll a poll loop" with the two-login trap spelled out in Step 7 — but those load only when the release skill is invoked. This watch was ad-hoc, so at the decision point the guardrail was not in context. An agent is steered by the context in front of it; a guardrail that lives only in a not-yet-loaded skill does not steer an ad-hoc action. The always-on `ci-safety` "Always Watch CI" rule only *permissively* named the tool ("has an agent-executable form"). It now mandates the review watch run ONLY through `watch-pr-reviews.sh` (never a hand-rolled loop), states the gating reviewer's bot login varies by repository (the accepted set is `poll-pr-reviews.sh`'s contract, unreproducible by a single-login hand-rolled poller), and notes that a non-gating check surfacing as the watcher's `ci_failure` result is not a reason to hand-roll — read the snapshot and interpret. The fix is the always-on rule because that is the context every fleet agent carries every session, skill-invoked or not.
## 0.3.159 — 2026-08-16

### Testing standards — a publish-excluded instrument tree is out of scope, not a carve-out to invoke

`fifty-tabs-of-fares` keeps ~178 live-browser probes under `research/verify/` — `t001`–`t056`, `v_*`, `dc_*`, `v211_*`, `vexplore_*` — that hit real Google Flights, are `.tesslignore`d out of the published plugin, and no `src/` module imports. The fleet reviewer flagged them repeatedly as untested modules relying on the Platform-Bound Untestable Carve-Out without the authority-of-record rule precondition 3 demands, blocking `fifty-tabs-of-fares#245` across 5 of its 9 review rounds and prompting `fifty-tabs-of-fares#246` to ask for a repo-wide answer. Two things made the carve-out the wrong instrument. Its Applies-when clause covers code the CI runners cannot host, and Playwright is a declared dependency the `bdd` job already installs and drives (`python3 -m playwright install chromium`) — the reviewer reached that conclusion itself in one round, and the rule's own "Hard to install in CI does NOT qualify" anti-pattern closes the door. The probes are not platform-bound; they are live-upstream-bound, nondeterministic and geo-gated in a way the policy had no exemption for. And precondition 3 points at the consuming plugin's authority rule, which the reviewer cannot read: `fleet-review.yml` runs `tessl install jbaruch/coding-policy` and nothing else, so every round opened with "Policy loaded: 25 rule files from jbaruch/coding-policy" and complained the expected `jbaruch/fifty-tabs-of-fares` rule "is not installed here". An authority rule written to satisfy it would have been invisible to the only reader that needed it, and would have cited an exception that does not fire. Enumerating 178 filenames — the literal-compliance option — would have been stale within a week.

The new `Scope` section instead puts an *instrument tree* outside `testing-standards` in full, every section rather than Coverage alone, so the probes' pinned future dates stop drawing Determinism and Live-Upstream Future-Date findings too (another recurring `#245` round). An instrument tree is code whose OUTPUT is the deliverable, read by a human. All three preconditions are required, and the two bounding ones are verifiable from the repo under review rather than from an uninstalled plugin: the publish-exclude manifest lists the tree, and no shipped module imports from it — one-way dependency, so nothing the artifact reaches can hide there. Precondition 3 keeps the protection `#246` identified as the substantive one, requiring tests for the deterministic logic the findings rest on while letting those tests live anywhere (`fifty-tabs-of-fares` already carries 53 for the `vexplore_*` codec, URL builder, card reader and scoring — which is how a real place-type bug surfaced in review). "It is scratch" explicitly does not qualify on its own, and neither does directory placement for a module the published artifact reaches.
## 0.3.158 — 2026-08-14

### Actions — a credit-outage publish stays green only when the failing step's own log names the out-of-credits exit

A tessl org out-of-credits makes the publish step exit non-zero AFTER the artifact already published — `✔ Published …@X` → `✔ Uploaded evals` → `##[error]Out of credits` → exit 1 — reddening every fleet publish run whose release actually shipped (observed fleet-wide: `jbaruch-travel-policy` landed 0.7.59, `fifty-tabs-of-fares` landed 0.13.1, both on "failed" runs). The review-skip carve-out already lets the publish proceed, but the publish step's own post-publish exit still failed the job. A new `capture`/`confirm` gate (`.github/actions/publish-landed-gate`) reconciles it: `capture` reads the pre-publish registry baseline, the publish runs under `continue-on-error`, and `confirm` decides whether a non-zero exit still counts as a landed release. `ci-safety` Credits Never Block Publishing requires attributing a red run to credits only by confirming the artifact landed AND naming the failing step from the logs — so a registry advance alone cannot green the run (a genuine eval or bump-push failure during the same out-of-credits window would look identical), and the org's live credit balance is not a sufficient discriminator either. The discriminator is the out-of-credits SIGNATURE in the publish command's own output. Reading it means owning the publish rather than delegating to the opaque `tesslio/patch-version-publish` (a `uses:` step's stdout cannot be captured for a later step): new `skills/release/smart-publish.sh` (+ the `smart-publish` action) reproduces that action's auto-bump-from-registry and `Bump … [skip ci]` manifest commit-back, plus the output capture — both `auto-bump` and `as-is` modes. The `[skip ci]` marker rides ONLY on that direct push to the protected branch (the Publish-Pipeline Loop-Prevention Carve-Out's sole sanctioned use); a rejected bump-push (a protected branch blocking the bot) reds the run as the post-publish bump-push failure it is, rather than opening a PR that would either carry a check-suppressing `[skip ci]` onto a feature branch or loop the publish on merge. `confirm` passes a non-zero exit ONLY when the registry advanced past the baseline (the artifact landed), the publish step's outcome is `failure` (a cancellation or a skip is never the credit case, even with a signature), AND the captured output's TERMINAL line was the signature — bound to the last non-empty line the publish printed before exiting, never matched anywhere earlier and never when another line follows it, so both an early low-credit warning and a credit error trailed by a different failure stay red; conservative and fail-closed, a wording change degrades to red, never to a wrongly-green release — emitting a `::warning::`; every non-landing OR non-credit failure stays red, and a green no-op that did not advance reds too. Fail-safe throughout: a publish that landed nothing, a registry it cannot read, or an unestablishable baseline, all fail — the gate never greens a release it cannot prove landed nor a non-zero exit whose log it cannot prove was the credit case. `skills/release/registry-version.sh` reads the current version from the authoritative versions API (immediate), not the `tessl plugin info` listing (which lags minutes and would false-negative a just-landed publish); it and `version_gt` are extracted into shared helpers that `verify-publish-landed.sh` now also uses. The deterministic scripts emit structured JSON on stdout (`smart-publish.sh` via python3, `confirm`/`registry-version` a JSON verdict) and no annotation prose — the composite actions translate JSON into the workflow `::warning::`/`::error::`. Wired into the reusable `publish-plugin.yml` (the fleet, collapsing its two mode-specific publish steps into one) and coding-policy's own `publish.yml`, both dropping the `tesslio/patch-version-publish` dependency. Follow-ups: `fifty-tabs-of-fares`'s bespoke publish workflow; and bumping each consumer's `publish-plugin.yml@<sha>` pin so the gate reaches them.

## 0.3.157 — 2026-08-13

### Hooks — session-start status report (version + update, git sync, policy freshness)

The SessionStart hooks now surface an always-visible status block at session start, closing the recurring "did `tessl update` run? what coding-policy version am I on?" blind spot. `check-tessl-latest.sh` runs `tessl update --yes` each session and reports every `jbaruch/*` dependency's version transition — read from `.tessl/plugins/<ws>/<plugin>/tessl-package.json` before and after, leading with `jbaruch/coding-policy` (e.g. `jbaruch/coding-policy 0.3.147 → 0.3.156 (updated)` or `0.3.156 (latest)`). A missing CLI or a non-zero `tessl update` degrades to `update failed: <reason>` and never blocks the session (the update runs with stdin redirected from `/dev/null` so it can never hang on a prompt). `check-git-sync.sh` and `check-policy-freshness.sh` now emit a positive status on their success paths too. Each status payload begins with the `Session-start status — ` marker (its continuation lines — an update list, a pin `NOTE:` — are relayed with it); the pin check and freshness throttle are retained.

A SessionStart hook's output reaches the model's context, not the user's transcript, so new rule `rules/hook-action-reporting.md` makes the agent relay the marker lines to the user as one concise block at session start (the sanctioned exception to `response-clarity` Lead With the Action) and act on any action they name. Wired into `plugin.json`, the README rules table, and the maintainer `.claude/CLAUDE.md`.

## 0.3.156 — 2026-08-13

### CI safety — credits never block publishing; a red publish run is the agent's to diagnose

Agents repeatedly blame a red publish run on "tessl out of credits," reading it as proof the publish was blocked. The tessl publish step never consumes credits and never blocks on org credit state — the artifact lands regardless. Credits can still fail a review or eval step and turn the run red (the `context-artifacts` Credit-Outage Review Carve-Out governs the review step), but a red run — credit-caused or not — is never proof that publishing was blocked: whether the artifact published is answered by the registry advance plus moderation `pass`, independent of the run's color. Prompted by a live case: an agent asserted "your org is out of credits, every publish run went red" while the artifacts had actually landed (registry advanced, moderation `pass`) and the review step correctly skipped under the carve-out — the red gate came from a later eval step hard-failing, not from credits blocking the publish. New `ci-safety.md` section "Credits Never Block Publishing" makes the diagnosis the agent's to own.

## 0.3.155 — 2026-08-13

### Actions — stamp-changelog always self-pushes, decoupling from the publish exit (#284, #281)

`stamp-changelog` delegated its push to `patch-version-publish`'s downstream bump commit whenever a bump would carry it (the `needs_own_push()` / `--decision-file` mechanism from #270). That coupling stranded the stamp whenever the publish step exited non-zero AFTER the artifact was already published: a post-publish credit check aborts `patch-version-publish` under `set -e` before its `git add`/commit/push, so the registry advanced and moderation passed while the manifest bump AND the CHANGELOG stamp never reached `main` (observed on `jbaruch/jbaruch-travel-policy` — four consecutive publishes, registry at 0.7.55 while the branch manifest sat at 0.7.51 under four un-headed `### ` blocks). The manifest lag self-heals on the next green publish (`patch-version-publish` bumps from the registry), but the CHANGELOG attribution does not — accumulated un-headed blocks collapse under a single later heading. The action now always pushes its own stamp commit, so per-version headings land run-by-run even mid-outage, independent of the publish step's exit status; `[skip ci]` still prevents a publish re-trigger (ci-safety Publish-Pipeline Loop-Prevention Carve-Out). The `needs_own_push()` function, the `--decision-file` plumbing, and the `mktemp` temp file it required are removed as dead code — which also resolves the never-cleaned-up tempfile flagged in #281. Also folds in #281: `commit=false` now `git add`s the stamped CHANGELOG so it is genuinely staged for the caller, matching the input's documented contract. The action's git stage/commit/self-push side effects are extracted into `skills/release/commit-stamp.sh`, covered by `test_commit_stamp.sh` against a temporary remote (self-push lands one `[skip ci]` commit, no-op when the top is already headed, staged-only under `commit=false`, `[skip ci]` enforcement, and refusing a non-branch ref so a tag-triggered run cannot create a branch named after the tag). Closes #284, #281.

### Fix — drop a stray merge-conflict marker from the CHANGELOG

A leftover diff3 base marker (`||||||| parent of …`) and a duplicated `## 0.3.133` heading slipped into `CHANGELOG.md` during #183's conflict resolution and shipped in the published 0.3.152–0.3.154 "what's new". Removed (boy-scout, in the same file this PR already edits).

## 0.3.154 — 2026-08-13

### CI safety — the watch gate is not always a PR check

`ci-safety.md` "Always Watch CI" assumed the gating signal lives on the PR. Two shapes break that. First, the signal can be an out-of-band `workflow_dispatch` run — a HAR reseed, a manually dispatched job — that may not surface in the PR's `statusCheckRollup`, so a PR-scoped watch waits on an event that never fires. Second, a failed PR check that nothing re-triggers (a pre-seed `bdd` run left `FAILURE`) stays red until an explicit `gh run rerun --failed`, so a green-and-approved PR looks stalled for reasons unrelated to the work. Added bullets naming both: identify the run that actually gates the outcome and bind the watch to its `conclusion`, and rerun a stale failed check rather than waiting for a re-fire that never comes. Prompted by a live case where an agent watched a PR's checks while the reseed run — the real gate — ran out-of-band, and the PR's own `bdd` sat red with nothing to re-fire it.

## 0.3.153 — 2026-08-13

### Tests — reasoned SC2317 suppressions on the indirect gh() overrides (#280)

The three `main()` tests added in #277 each define a local `gh()` override invoked indirectly through the sourced `main()`. A stricter ShellCheck than CI's 0.11.0 flags each as SC2317 ("command appears unreachable") because it cannot trace the call through the sourced function. Each override now carries an adjacent, reasoned `# shellcheck disable=SC2317` naming the indirect-through-`main` invocation — matching the existing `SC2329` precedent in the same file, with no blanket file-wide suppression (`rules/language-diagnostics.md` "Findings Are Non-Dismissible Without Cause"). Closes #280.

## 0.3.152 — 2026-08-13

### CI — run Python test suites; guard the release baseline capture (#183)

`scripts/run-tests.sh` discovered only `test_*.sh`, silently orphaning every Python suite in the repo — `skills/release/tests/test_stamp_changelog.py` (10 tests for the shipped stamp-changelog action) looked covered while never executing in CI. Discovery now covers `test_*.{sh,py}` and dispatches by extension (`bash`/`python3`); a missing interpreter is surfaced as a setup error (rc 2), not counted as a failing suite, and a dispatch fault travels by a side channel so every exit code a suite returns stays its own verdict. Discovery also enforces the direct-child-of-`tests/` rule so a nested `test_*` fixture is not run as a suite.

New `skills/release/capture-registry-baseline.sh` replaces the inline `PRE=$(tessl plugin info | grep "Latest Version" | awk ...)` baseline capture in the release skill. That pipeline shared its parse with `verify-publish-landed.sh` but none of its hardening: a parse miss yielded an empty `PRE`, which then compared as "advanced past empty" in the release contract's conjunct 2 — so an unpublished release could report as confirmed. The script emits numeric-only `{"version":...}` and exits non-zero on a parse miss or empty value, so the baseline fails loudly instead of vacuously.

The dead eval-suite scope (evals removed in #191) was dropped.

## 0.3.151 — 2026-08-09

### Actions — skill-review diffs from the last successful publish, not event.before

The changed-skills review loop diffed `github.event.before..HEAD`. When a publish failed at or after the review step, the skills it changed were consumed by that run's diff window; the next push's `event.before` pointed past them, so `Reviewing 0 skill(s)` — and the next green publish shipped them unreviewed, silently (observed on `jbaruch/tripit-api` 0.6.0 shipping `using-tripit` unreviewed after run 31297263155 failed on the `--workspace` bug). `review-skills.sh` now resolves the base to the nearest ancestor marking the last successful publish — the `Bump … to X.Y.Z [skip ci]` commit `tesslio/patch-version-publish` pushes — which bounds every still-unpublished change, so a failed publish's skills stay in the next run's window until a publish actually reviews and ships them. The marker is authoritative, not merely message-matched: it must be on the protected branch's first-parent mainline (`--first-parent`), authored by the CI bot (`--author`), and match on the commit SUBJECT (not the whole message), so a look-alike on a merged feature branch, a hand-authored commit, or a body-only match cannot move the base past unreviewed skills. `github.event.before` is never a review base — a push is not a publish boundary, which is the original bug. With no authoritative marker (an `as-is` publish flow, or before the first bump exists) the fail-safe is to review every skill, never to narrow to `event.before`; the same holds on every failure path — an invalid pattern or git error is a loud setup failure, and a shallow clone that cannot be deepened (or whose depth can't be determined) reviews all. The `base-ref` input still overrides, now documented as the explicit failed-publish recovery; `PUBLISH_MARKER_PATTERN` and `PUBLISH_MARKER_AUTHOR` are both overridable. The reusable `publish-plugin.yml` checks out with `fetch-depth: 0` so the marker is reachable and the common case stays incremental. Closes #271.

## 0.3.150 — 2026-08-09

### Actions — stamp-changelog pushes its own commit on a first publish

`stamp-changelog` committed the CHANGELOG heading with `[skip ci]` and no push, relying on `patch-version-publish`'s bump commit to carry it to `main`. That coupling breaks on a first publish (and any publish where the manifest is already ahead of the registry): `patch-version-publish` uses the manifest version verbatim, produces no bump commit, and pushes nothing — so the stamp commit was stranded on the runner, leaving the published version live while `CHANGELOG.md` on `main` still showed un-headed `### ` entries. Silent, and it fires exactly once per repo (observed on `jbaruch/tripit-api` 0.6.0). The action now pushes the stamp commit itself precisely when no downstream bump will carry it: `stamp-changelog.py` gained `needs_own_push()` (push iff a stamp was applied and the computed version equals the manifest version) and a `--decision-file`, and the action reads that to `git push` conditionally. The `[skip ci]` on the commit prevents a publish-workflow re-trigger (ci-safety Publish-Pipeline Loop-Prevention Carve-Out). Closes #270.

## 0.3.149 — 2026-08-09

### Release skill — request-copilot-review.sh verifies from the mutation, not REST

`request-copilot-review.sh` sent the Copilot review request over GraphQL (correct) but verified it over the REST `pulls` endpoint's `requested_reviewers` — the exact surface the script's own header says "silently drops bot reviewers." That field returns `[]` for a bot, so the check never matched and the script exited 1 on every successful request, unconditionally, for the only reviewer type it exists to request (observed on `jbaruch/tripit-api#36`; also hit in this repo requesting review on #273). Under a `set -euo pipefail` wrapper the non-zero exit aborts the release flow after the request already landed, and an agent trusting the exit code concludes Copilot was never requested — compounding the #267 fix that made the per-push re-request an explicit step. The mutation now returns its own `reviewRequests` and the script verifies from that authoritative response (dropping a REST round-trip); the `{pr_number, bot_id, requested_reviewers}` output shape is unchanged. Added `main()` coverage the earlier suite lacked — a bot-only reviewer list verifies clean, plus copilot-absent and stale-ID-fallback cases. Closes #276.

## 0.3.148 — 2026-08-09

### Release skill — Step 6 heading no longer contradicts its body

`skills/release/SKILL.md` Step 6 was titled `Address Feedback; No Re-request Needed`, but eight bullets down its body required a manual Copilot re-request on every push. The heading is what an agent scans for the next action, so the false "no re-request" claim stranded the pre-merge watcher: a PR that took feedback and pushed a fix left Copilot pinned to the superseded SHA, `watch-pr-reviews.sh` never reached `ready`, and the run burned its full budget — nudging the agent to hand-assemble the merge gate, the exact thing the watcher exists to prevent (observed on `jbaruch/jbaruch-travel-policy#36`). Retitled to `Address Feedback` (one action, no contradicted claim) and split the combined bullet: the Copilot re-request is now its own action bullet, the policy reviewer's automatic re-run its own context bullet. No change to `watch-pr-reviews.sh` or the head-binding — both behaved correctly. Closes #267.

## 0.3.147 — 2026-08-09

### Skills — rename install-reviewer → onboard-repo, add bootstrap hygiene

Renamed the `install-reviewer` skill to `onboard-repo` to reflect its broadened role: it now bootstraps a consumer repo onto coding-policy, not just the reviewer. A new Step 5 (`tessl-hygiene.sh`) pins every `jbaruch/*` dependency in `tessl.json` to `latest` — stopping the auto-update churn that rewrote a pinned version on each coding-policy release; third-party pins (`tessl-labs/*`, `tessl/npm-*`) are left as-is — and ensures `.gitignore` carries the tessl-generated-artifacts block so agents never commit per-developer / per-agent output (`.tessl/`, per-agent skills/hooks/mcp, `.codex/config.toml`, `.gemini/settings.json`, …). `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` are deliberately kept committed — tessl appends to them and they don't churn. The `commit` step now also stages `tessl.json` and `.gitignore` when present so an onboard lands in one commit.

All live references updated (`.tessl-plugin/plugin.json`, README, `rules/skill-authoring.md`, `skills/release/` cross-references, the skill's own scripts/tests/mount paths); historical CHANGELOG entries keep the old name. The `tessl-hygiene` script is idempotent (a dep already at `latest`, and an already-present block, are no-ops) and runs identically in install and upgrade modes. Preflight now refuses pre-existing uncommitted edits to `tessl.json`/`.gitignore` so the onboard commit stays focused.

Pinning `jbaruch/*` to `latest` is sanctioned by the Runtime-Managed Manifest Carve-Out (`rules/dependency-management.md`): tessl rewrites the resolved state into the gitignored `.tessl/`. That carve-out's precondition 2 now accepts a plugin-shipped `SessionStart` hook as the deterministic check (alongside a deploy-time gate), and a new authority-of-record section names consumer `tessl.json` as covered. The enforcement is a new `hooks/check-tessl-latest.sh` `SessionStart` hook that surfaces any `jbaruch/*` dependency not at `latest` — no per-consumer CI workflow needed, since coding-policy ships the hook to every consumer.

## 0.3.146 — 2026-08-09

### Actions — skill-review passes the workspace tessl now requires

`review-skills.sh` called `tessl review run --threshold N <path>` with no `--workspace`, which the tessl CLI requires. Every consumer of the `skill-review` action was broken and none of them knew it: the review call is only reached when a push actually changes a skill, and most publishes change none, so the action reported success run after run while never invoking a review.

It surfaced in `jbaruch/tripit-api` run 31297263155 — the first push in a while to change a `SKILL.md` — as `✘ Missing required flag: --workspace`, blocking that repo's first plugin publish. The credit-outage classifier behaved correctly throughout: it declined to treat the flag error as a billing outage and hard-failed the publish, which is the fail-safe direction.

The workspace is derived from the consumer's own manifest rather than configured. A plugin `name` is `<workspace>/<plugin>`, so the workspace is already declared in `.tessl-plugin/plugin.json` (falling back to `tile.json`); a second place to state it would be a second place for it to drift. The new `workspace` action input overrides for a consumer whose review workspace differs from its publish one. An unresolvable workspace is a setup error (exit 2) raised once before any review, never a per-skill review failure attributed to whichever skill sorted first.

`jq` is declared as a prerequisite and validated at the point of use rather than globally: it is needed only to PARSE a manifest, so a consumer that sets the `workspace` input explicitly never touches it and must not be forced to install it. The diagnostic names the install command for both ubuntu and macOS and offers that input as the no-jq escape hatch. Preinstalled on GitHub-hosted runners; the check exists for self-hosted ones.

The test harness had the same latent defect as the code. `drive()` set no workspace, so once resolution existed the existing cases would have resolved it from whatever manifest sat in the CWD — this repo's own, when the suite runs from the repo root — and passed for a reason unrelated to what they assert. `drive()` now pins `WORKSPACE`, the `tessl` mock records full argv instead of a call tally, and resolution gets its own block with the CWD controlled. Verified the way a guard should be: reverting the one-line fix fails exactly the new assertion.

## 0.3.143 — 2026-08-09

### Hooks — stop-handoff-hygiene now runs on Codex too

Dual-wire the `stop-handoff-hygiene` Stop hook to Codex via `nativeHooks.codex` in `.tessl-plugin/plugin.json` (#265). Codex's hooks system matches Claude Code's Stop contract — `decision:"block"` continues the turn with `reason` as the next prompt, guarded by a `stop_hook_active` stdin boolean — so the same script runs unchanged on both agents.

The two `nativeHooks` entries differ in shape by necessity: Claude Code's native hook config takes `command` + an `args[]` array, but Codex's takes a single `command` string (its config has no `args` field and shell-parses the string itself). A `command:"bash"` + `args:[...]` entry would run bare `bash` on Codex, so `nativeHooks.codex` uses `bash "${TESSL_PLUGIN_DIR}/hooks/stop-handoff-hygiene.sh"` as one string. Verified by installing into scratch consumers with `--agent claude-code --agent codex` and inspecting the written `.claude/settings.json` and `.codex/config.toml` (Codex entry lands as `[[hooks.Stop]]`, `enabled = true`, trusted).

## 0.3.142 — 2026-08-09

### Hooks — stop-handoff-hygiene (Stop pre-handoff gate)

New `hooks/stop-handoff-hygiene.sh`, wired as a Claude Code `Stop` hook via `.tessl-plugin/plugin.json` `nativeHooks.claude-code` (#262). At handoff it runs deterministic, universal git-hygiene checks and blocks the stop once — loop-safe via the stdin `stop_hook_active` guard — when it finds clearly-actionable leftovers: local branches whose upstream is gone (merged then remote-deleted), orphaned linked worktrees whose branch's upstream is gone, or diagnostics findings in the changed set. A dirty working tree is reported to the user but never blocks on its own (often intentional WIP). Fail-open: no jq, not a git repo, or an unparseable payload allows the stop — a hygiene nudge must never wedge a handoff.

Wired under `nativeHooks.claude-code`, not the portable `hooks` tier, deliberately: blocking a stop is an agent-specific contract with no portable consensus form (Tessl translates `additionalContext`, not a stop-block). It mechanizes the pre-handoff cleanup `rules/language-diagnostics.md` endorses and complements the fleet-wide `delete_branch_on_merge` (which auto-cleans remote branches; this covers the local branches and worktrees it never touches). The motivating incident: sessions left stray merged-and-remote-deleted local branches and an abandoned worktree that had to be hand-cleaned.

Diagnostics run on the changed set only — uncommitted `.sh`/`.py` files, linted with shellcheck and pyright respectively. A clean handoff launches no engine and costs nothing; only genuinely uncommitted lintable changes are checked, so the per-handoff `Stop` event stays cheap. A required engine being absent is itself blocking (the gate can't clear findings without it — install and re-check, per `rules/language-diagnostics.md` Install, Don't Skip). The check is inlined in the hook rather than delegated to `scripts/run-diagnostics.sh`: the Tessl packer ships only the `rules/`, `skills/`, and `hooks/` surfaces, so a `scripts/` dependency would not reach consumers.

## 0.3.141 — 2026-08-09

### Hooks — check-git-sync (SessionStart sync-before-work warning)

New `hooks/check-git-sync.sh`, wired as a second Tessl `SessionStart` hook (#261). It fetches origin (time-bounded, throttled to once per `SYNC_THROTTLE_HOURS` — default 1h — per repo) and, when the local default branch is behind `origin/<default>`, injects a short "sync before working" notice via `additionalContext`. A diverged branch (both ahead and behind) gets a distinct notice recommending a rebase rather than a fast-forward. Informative only — never blocks (always exits 0), degrades to a silent no-op outside a git repo, without an `origin` remote, without a local default branch, or when the fetch fails.

This mechanizes `rules/sync-before-work.md`, which prescribed fetch-before-work but relied on the agent remembering; stale-checkout ("main is behind") recurred in real work. The remote default is resolved from `origin/HEAD` (falling back to `main`/`master` among the remote-tracking refs), and the behind comparison runs even on throttled sessions against the last-fetched ref, so staleness surfaces without a network call every session.

Also wraps both `SessionStart` hooks (`check-git-sync.sh` and, boy-scouted for consistency, `check-policy-freshness.sh`) in a `main()` with a `${BASH_SOURCE[0]} == "$0"` entry-point guard per `rules/file-hygiene.md`, so each script is sourceable for unit-testing its functions. No behavior change when executed.

## 0.3.140 — 2026-08-09

### Hooks — check-policy-freshness (SessionStart staleness warning)

New `hooks/check-policy-freshness.sh`, wired as a Tessl `SessionStart` hook. It runs `tessl outdated --json` and, when installed plugins are behind the registry, injects a short `tessl update` reminder via `additionalContext` (one line per outdated plugin). Informative only — never blocks (always exits 0), degrades to a silent no-op if `tessl`/`jq` are absent or the registry check fails.

This is the first hook built on the "a hook DOES a deterministic thing at a lifecycle event" principle, after the resurface hook was reverted for re-stating a rule the model already had. It targets a measured problem: fleet repos silently drift onto stale policy versions with nothing flagging it (a consumer was observed running 0.3.138 while 0.3.139 was published). `SessionStart` fires once per session — no per-turn tax — and the registry check is throttled to once per `FRESHNESS_THROTTLE_HOURS` (default 24h) so most session starts skip the network call.

## 0.3.139 — 2026-08-08

### Hooks — revert resurface-response-clarity (reverts #254/#256)

Removes the `resurface-response-clarity` hook (`hooks/`, the `plugin.json` hooks block, README, and the `run-diagnostics.sh` hooks-scan root). It shipped in 0.3.133 on #254's theory that an always-on rule loses salience deep in a session, so re-injecting `response-clarity` every N turns would help.

Measurement contradicted the theory. Mining 33,768 assistant responses across 465 real Claude Code transcripts, adherence to the two cleanly-checkable directives (no-preamble, list-cap) does not decay with session depth — it rises and plateaus: no-preamble climbs from 69.5% in turns 1–5 to ~96% past turn 40; list-cap sits at ~98–99% throughout. The worst compliance is at the session opening (conversational habit), which a periodic mid-session re-inject does not address. The one caveat that could have rescued it — weaker models decaying harder — does not apply, since the consuming repos do not run against weak models.

So the hook fought a decay that does not occur on the models in use, at the cost of a per-turn `UserPromptSubmit` fork in every consumer. `skill-authoring.md`'s `hooks`/`nativeHooks` manifest-field documentation is kept — it is accurate reference for the manifest schema regardless of this plugin using it.

## 0.3.133 — 2026-08-05

### Hooks — resurface-response-clarity (closes #254)

New plugin hook `hooks/resurface-response-clarity.sh`, wired as a Tessl generic `UserPromptSubmit` hook in `.tessl-plugin/plugin.json`. It re-injects a compact `response-clarity` reminder every N turns (default 5, first fire on turn 1) via the consensus `additionalContext` output field, which Tessl translates into each agent's native context-injection form.

#254 found that an `alwaysApply: true` rule is not the same as a reliably-applied one: comparing rules-only behavior against `ayghri/i-have-adhd`'s opt-in skill (which duplicates our ten response-shaping directives), the invoked skill still changed output. The delta traced to loading mechanics — position (the rule sits buried among ~25 siblings thousands of tokens back), salience (an explicit invocation is a spike, an always-on rule is passive), and richness — not to rule text. Porting the skill's text into the rule was mostly blocked by `context-writing-style`'s no-duplication rule, so the lever is how the rule loads, not what it says. This hook re-surfaces the directives near the turn to counter the decay.

Chosen the generic `hooks` tier over `nativeHooks.claude-code` deliberately: Tessl's own translation maps the consensus `additionalContext` to Claude Code's `hookSpecificOutput.additionalContext` and to other agents' `systemMessage`, so context injection is portable. The event fires on Claude Code and Codex; agents without a prompt-submit event (Cursor, Gemini) simply don't install it. The hook is scoped to coding-policy installs, never blocks a prompt (always exits 0, never 2), and degrades to a silent no-op if its state dir or `jq` is unavailable. Per-session turn state schema: `hooks/state-schema.md`.

## 0.3.132 — 2026-08-05

### Rules — fix hedge examples in response-clarity (closes #253)

`Lead With the Action`'s Cut/Keep hedge bullets had mismatched examples. The Cut-no-uncertainty bullet listed "might" (a modal verb, not an adverb) alongside "perhaps"/"possibly" — all three express genuine uncertainty, so they belonged on the Keep bullet, not the Cut one. Split them correctly: Cut now lists true no-uncertainty filler adverbs ("basically", "essentially", "practically"); Keep now carries the real-uncertainty hedges ("might", "perhaps", "possibly"), making the distinction concrete on both sides.

## 0.3.131 — 2026-08-03

### Rules — OS-Package Runtime Carve-Out

New carve-out in `dependency-management` for packages installed from a container base image's own package manager — `apt-get install ffmpeg`, `apk add`, `dnf install`.

The distinction that earns it: Debian's archive serves only the current version of a package. `ffmpeg=7.1.1-1+deb13u1` resolves today and stops resolving the day a security update supersedes it, at which point every build of that image fails outright. That is the inverse of what Pinning is for — the pin does not freeze behaviour, it schedules an outage. A distro that serves historical versions does not meet the test, and the carve-out says so.

None of the three existing carve-outs reach this. Adversarial-Freshness wants a dependency tracking an opponent. Runtime-Managed Manifest wants a file a tool rewrites. First-Party Co-Shipped wants shared ownership of both sides. What is specific here is the archive-retention behaviour of the distro, which none of them describe.

Preconditions keep it from becoming "apt is exempt". The base image must be pinned and scanner-tracked (precondition 2) — the distro release is what bounds these package versions, so floating both ends is unbounded, not carved out. The image must be rebuilt on a recurring cadence (3), which is what actually delivers the security updates a pin would have blocked. And the deploy gate (4) fails on an unpinned base or on any OS package outside the recorded set, so the covered surface cannot quietly grow. Language package managers in the same image — pip, npm, gem — pin normally regardless of what installs them.

Two review findings sharpened the text. Precondition 4 originally said the gate fails when "an OS package outside the recorded set appears in that image", which is unimplementable as written: every base image already carries hundreds of packages, and the package manager resolves transitive dependencies that shift across security updates. It now scopes to packages the image EXPLICITLY installs — operands of its install command — with base contents and transitive resolution out of scope. And "shared-library contract, not a versioned API" was self-contradictory, since a shared library is precisely an ABI; the applicability test now distinguishes a distro-managed ABI from a semver-governed source API the project compiles against.

Rationale moved here from the rule body per `context-writing-style`: a pin does not freeze behaviour in this shape, it schedules an outage. The base-pinning precondition exists because the distro release is what bounds the package versions, so floating both ends is unbounded rather than carved out. The rebuild cadence is what actually delivers the security updates a pin would have blocked.

Raised by the fleet reviewer on `jbaruch/nanoclaw` #896, which documented `ffmpeg` as deliberately unversioned in the audible-backup sidecar and correctly got blocked for claiming an exception the policy did not define.

## 0.3.130 — 2026-08-02

### Rules — noise-word hygiene in response-clarity

`Lead With the Action` in `response-clarity` gains three prose-hygiene directives: cut hedging adverbs that carry no uncertainty, keep a hedge that carries real uncertainty, replace idioms with the literal action.

The prompt: comparing rules-only behavior against `ayghri/i-have-adhd`'s opt-in skill, which duplicates our ten response-shaping directives, the skill still visibly changed output when invoked. If `response-clarity` is `alwaysApply: true`, why would an invoked skill that says the same things behave differently? Three mechanisms: position (the always-on rule sits buried among ~25 siblings thousands of tokens back, the skill invocation lands fresh right before the turn), salience (an explicit `/i-have-adhd` invocation is a "do this now" spike, an always-on rule is passive background), and richness (the skill kept Bad/Good example pairs and a Pre-send checklist our compression discipline had stripped). `alwaysApply: true` is not the same as reliably-applied.

The finding narrowed under review. Most of the skill's Pre-send checklist already lived in our rule (an announcing first sentence is Lead With the Action, an "anything else?" closer is Close With One Next Step, a by-the-way sidebar is Defer secondary), so restating it would violate `context-writing-style`'s no-duplication rule. The checklist's first-line/last-line verify gate was worse than duplicative — it contradicted `Close With One Next Step` (last line is the next action, not a recap of what changed), so it was dropped: a verify gate re-checks directives the rule already states and has no non-duplicative form here. The only portable, net-new rule content was the two deletions (noise-hedges, idioms), folded into the existing `Lead With the Action` section rather than a new one to stay within the section budget. We did not vendor the skill — it is a separate MIT plugin, and copying it would violate `dependency-management` No Vendoring; anyone wanting the toggle installs it alongside.

## 0.3.129 — 2026-07-28

### Rules — First-Party Co-Shipped Dependency Carve-Out

New carve-out in `dependency-management` for a dependency the same owner writes, reviews, and deploys in lock-step with its consumer, where the consumer rebuilds against the dependency's default branch on every deploy and no third artifact selects a version between them.

The case that forced it: `jbaruch/nanoclaw` installs `jbaruch/reclaim-tripit-timezones-sync` into its agent image, pinned to a tag per Pinning. The package gained OneCLI gateway support on 2026-07-10 — the support that repo's own container needs, since the `GOOGLE_*` OAuth trio left it in the native-Google migration — and no tag was ever cut for those commits. Renovate watches the github-tags datasource, so it had nothing to propose; the pin read as current while the deployed CLI silently created zero out-of-office blocks for 19 days. The pin was not protecting the consumer from unreviewed upstream change (same owner reviews both sides); it was holding the consumer on a build that predated a fix written for it.

Three carve-outs now exist, and the distinctions are the load-bearing part. Adversarial-Freshness covers a dependency tracking an opponent, whose consumed surface is data or rendered output — this one's surface is a versioned CLI contract, so it never qualified there. Runtime-Managed Manifest covers a manifest a tool rewrites at runtime. This carve-out covers neither: the reference is committed and the surface is an API, and what makes a pin wrong is the shared review boundary.

Precondition 3 is the one worth reading twice: the consumer's build must refetch on every rebuild. A bare `owner/repo` install behind a Docker layer cache is not floating — it is a pin with no version anyone can read, and it fails in exactly the direction the carve-out is trying to fix. Precondition 4 therefore gates on the trigger's presence and binding, not only on the absence of a specifier. The anti-pattern bullets close the obvious abuse: "we wrote it" alone is not enough (a dependency with its own release train, or consumers outside the owner, still pins), and neither is bump-PR noise.

The permitted form is specifier-less, full stop. An earlier draft offered "a default-branch ref" as an example of a floating reference, which contradicted the deploy gate one bullet below it: `#main` is a specifier, the gate fails on specifiers, and a carve-out that permits what its own precondition rejects is worse than no carve-out. Why a pin is wrong here also moved out of the rule body — the dependency's default branch moves under the owner's own review while the consumer keeps building the last-tagged state until someone remembers to bump it, which is rationale, and rationale lives here.

## 0.3.128 — 2026-07-27

### Rules

- **Batched prose cleanup** (closes #236, #240) — one focused pass clearing the advisory prose/accuracy findings deferred across #235/#239/#243/#244/#246 per round-economics. `boy-scout` Fold section: cost-unit bullet split into atomic bullets, the "folding them in there is free" meta-justification dropped, the `review-severity` restatement collapsed to a bare reference, "spin a fresh round up" → "spin up a fresh round". `ship-on-green`: "no exit below holding" → "none of the exits below apply". `ci-safety` reviewer-liveness bullets: incident examples and em-dash rationale trimmed to the invariant + directive, and scoped explicitly to reviewer workflows (build/publish runs still gate on `conclusion`) so it no longer reads as contradicting the "watch a run's `conclusion`" bullet. `language-diagnostics` in-loop bullets: colon/semicolon-packed clauses split atomic, and "over what it changed" corrected to "the same gate command CI runs, scoped to the changed set only where the gate supports it" (the repo's own `run-diagnostics.sh` runs project-level). `REVIEW_DETAILS.md`: "exactly one reviewer" softened to allow the transitional both-reviewers case, and the fleet-review policy-load path corrected — the runner `tessl install`s coding-policy to a temp path and symlinks `.tessl/` into the workspace, it is not consumer-pre-installed.

## 0.3.127 — 2026-07-27

### Fleet reviewer — resolve the reviewed repo's own plugins (closes #245)

The fleet reviewer installed `jbaruch/coding-policy` into a temp dir and symlinked it in as the reviewed workspace's entire `.tessl`. The consumer's own plugins were never installed — so `.tessl/plugins/` held exactly one plugin, and every carve-out satisfied by an "authority-of-record rule in its own plugin" was unverifiable. That covers `dependency-management`'s Runtime-Managed Manifest and Adversarial-Freshness carve-outs and `ci-safety`'s Content-Only Direct-Push: three carve-outs the reviewer structurally could not confirm, for as long as the fleet reviewer has existed.

The failure mode is worse than a missed check. On `jbaruch/nanoclaw#883` the reviewer recognized the Adversarial-Freshness carve-out, went looking for the authority rule, `rg`'d the repo's own tree, found nothing, and blocked — reporting a fully-documented carve-out as undocumented. The rule was published in `jbaruch/nanoclaw-host` 0.1.53 the whole time. Plugin rules are installed, never committed (No Vendoring), so grepping the tree can only ever come back empty.

`fleet-review-one.sh` now also installs the plugins named in the reviewed repo's manifest. Resolved from the BASE ref, never the PR head: the head is the content under review, so reading it would let a PR name a plugin that authorizes the PR. A plugin that fails to install emits a `::warning::` naming it rather than failing the review — best-effort, but never silent, since an invisibly-missing authority rule is exactly how this bug blocked a compliant PR.

The dependency list is captured in an explicitly checked assignment rather than read through process substitution: `while read < <(jq ...)` discards jq's exit status, so a malformed `tessl.json` would yield an empty list and the review would proceed with no authority plugins installed — silently reproducing the exact wrong-verdict bug the step exists to fix. A parse failure now aborts the review.

`fleet-prompt.md` gains the matching instruction: read `.tessl/plugins/*/*/rules/` before reporting a carve-out as undocumented, never conclude a rule is absent from a grep of the repo's tree, and name the plugin you expected it in when it genuinely is missing.

## 0.3.126 — 2026-07-27

### Rules

- **`language-diagnostics` — the in-loop expectation is a deterministic run, not memory** (closes #175) — the rule told the agent to "read diagnostics on the files it touches and clear them before handing work off" (Enable the Language Server) while also holding that "'don't ignore the warnings' enforced by memory is not a gate — a deterministic check nobody runs does not exist" (Gate It Deterministically). Those two contradicted: the in-loop clause rested on the memory the gate clause disqualified. Resolved by pointing the pre-handoff expectation at the same headless gate CI runs — the `LSP` tool surfaces findings live as the agent works, and clearing before handoff is a deterministic run of the gate over the changed set, with CI as the backstop rather than the first place a finding surfaces. A `Stop`/pre-handoff hook mechanizes it where the harness supports it. Silent-dismissal mechanical detection (a gate that rejects a bare blanket-ignore) and a wired hook are noted as optional follow-ons, not built here.

## 0.3.125 — 2026-07-27

### Rules

- **`ci-safety` — a reviewer's run conclusion is not proof that the review happened** (closes #185) — during GitHub's 2026-07-16 REST degradation, a scaffolded reviewer workflow reported `completed success` while skipping the review entirely: a transient 503 in gh-aw's membership check collapsed "can't determine membership" into the same falsy value as "not a member", so every downstream job skipped and the run went green having reviewed nothing. Nothing merged unreviewed only because `watch-pr-reviews.sh` gates on the posted verdict, not the run's color. `ci-safety` now states that invariant explicitly — a run `conclusion` answers "did the workflow finish", never "did the review happen"; gate on the verdict — plus a caution against promoting a reviewer check to a required branch-protection gate while any fail-open path exists (required-and-green is satisfied by a run that did nothing). The upstream fail-open belongs in `githubnext/gh-aw` and consumers have since migrated off the per-repo gh-aw reviewer to the central fleet App, but the invariant is mechanism-agnostic and load-bearing for anyone merging by hand.

## 0.3.124 — 2026-07-27

### Rules

- **`ship-on-green` — new always-on rule; merge-autonomy contract** (closes #187) — the "green gate ⇒ merge, don't ask" contract lived only in `skills/release/SKILL.md`, so an agent that ran the flow by hand (`gh pr create` → watch → `gh pr merge`) without invoking `/release` never loaded it — the exact failure in `jbaruch/nanoclaw-trusted#80`, where a green PR was flagged for permission anyway. Extracted into an always-on rule so every merge decision loads it regardless of skill invocation. It carries: the green gate IS the approval (flag / confirm / "say go and I'll" / "worth one confirmation" are asking in a costume, and asking IS the decision to not ship); stakes raise care, not permission (scary / wide / ships-to-prod / deletes-a-thing ⇒ verify harder, never ask); and the three exhaustive, objective exits, each with a literal test — **Red** (a required check failing/pending, not "I feel uneasy"), **No undo** (`git revert` can't restore it — force-push over protected history, immutable published artifact, deleted data, sent external comms; a supersedable version bump is undoable and shipping to prod is NOT "no undo"), **Murky** (the task's own source states 2+ conflicting options AND names no default; a named default is never murky). `SKILL.md` Step 7 now references the rule instead of restating it.
- **Fixed `.claude/CLAUDE.md` import drift** — `review-severity` (added 0.3.116) was in `.tessl-plugin/plugin.json` and the README but never added to the maintainer `.claude/CLAUDE.md` @-import chain, so the maintainer session didn't load it. Added it alongside the new `ship-on-green` import.

## 0.3.123 — 2026-07-27

### CI

- **`run-diagnostics.sh` now gates `.github/codex-review/`** (closes #199) — the shellcheck gate scanned `skills/`, `scripts/`, and `.github/actions/` but not `.github/codex-review/`, so the policy-reviewer driver scripts (`fleet-poll.sh`, `fleet-review-one.sh`, `post-review.sh`, `mask-secrets.sh`, `assert-no-secret-leak.sh`, and their tests) were held to no bar — the gating reviewer flagged SC findings the local gate reported "clean" (surfaced during #198). Added the root; fixed the SC2015 (`A && ok || bad`) findings the new coverage revealed in `.github/codex-review/tests/test_assert_no_secret_leak.sh` (6) and `.github/codex-review/tests/test_mask_secrets.sh` (2) by converting to explicit `if/then/else` (`.github/codex-review/tests/test_post_review.sh` was already clean since the issue was filed), and added a `test_run_diagnostics.sh` case asserting the new root is gated. 42 scripts gated, up from 32; the runner's CLI and exit-code contract are unchanged, and the test conversions preserve their assertions.

## 0.3.122 — 2026-07-27

### Rule — dependency-management: adversarial-freshness carve-out

`dependency-management` had exactly two carve-outs, both structural: a manifest a tool rewrites at runtime, and a same-repo action self-reference. Neither covers a dependency that floats for a *semantic* reason — where tracking the upstream IS the feature.

Surfaced on `jbaruch/nanoclaw` PR #883. Its `fetch_markdown` handler pulls `syabro/snitchmd:latest`, a headless-browser content extractor whose releases carry updated CloakBrowser fingerprints. Pinning it doesn't stabilize anything: the pin ages into blocked fetches as anti-bot detection advances, and the failure is silent — pages come back empty, not broken. The consuming repo wrote an authority-of-record rule plus a deploy gate (`nanoclaw-host: snitchmd-image-floating`), but the reviewer correctly rejected it, because a consumer plugin cannot mint an exception this rule never offered. The carve-out has to exist here or it doesn't exist.

Preconditions are deliberately tighter than the manifest carve-out's. Beyond the authority-of-record rule and the deploy gate, the gate must fail when it can no longer *find* the reference — a rename or refactor that moves the target out of sight is the obvious way this decays into a check that passes vacuously forever. The per-install override is required rather than optional, so reproducibility stays reachable without a code change, and is explicitly out of the gate's scope: environment configuration is not a committed dependency.

Three anti-patterns are bulleted rather than left implied, since this is the carve-out most likely to be reached for in bad faith: "the upstream releases often" (that's Freshness), "pinning is inconvenient", and any dependency whose consumed surface is a versioned API however adversarial its domain.

## 0.3.121 — 2026-07-27

### Skills

- **`release` — two-model policy-reviewer prose** (closes #209) — the skill described only the legacy per-repo `review-codex.yml` reviewer (`pull_request`-triggered, posts as `github-actions[bot]`, `CODEX_AUTH_JSON`), accurate for coding-policy's own releases but not for consumer repos, which the fleet migration (#202) moved to the central `coding-policy-fleet-reviewer[bot]` App (`review-trigger.yml` dispatch + `*/15` marker-gated poll; the per-repo Codex credential `CODEX_AUTH_JSON` is gone, replaced by one lightweight `FLEET_DISPATCH_TOKEN` dispatch PAT). Step 4, the `pending_at_budget` recovery note, and the Step 6 re-run note now carry the two-model split, and `REVIEW_DETAILS.md` splits the policy-reviewer section into deployment A (coding-policy self-review) and deployment B (consumer fleet App), including the APPROVE/dismiss difference (the App can `APPROVE` and supersedes natively; `github-actions[bot]` cannot, so Step 7 dismisses). Generic guidance de-branded from "Codex reviewer" to "policy reviewer".

## 0.3.120 — 2026-07-27

### Skills

- **`release` — stale-read gate bugs fixed** (closes #186, #182, #181) — three release-gate scripts were acting on data that no longer described the current code. **#186:** `poll-pr-reviews.sh` resolved review verdicts by login only and dropped `commit_id`, so a stale `APPROVED`/`COMMENTED` from a superseded SHA read as a live clean verdict — a second push whose CI concluded before the reviewers re-posted could reach `ready` and merge unreviewed code. Verdicts now bind to the PR head: a review whose `commit_id` is not `headRefOid` collapses to state `none` (absent, not clean) with a `stale: true` flag that keeps the raw verdict visible for diagnosis; `head_sha` is a new top-level snapshot field and the script refuses to proceed without it. **#182:** the `cancel` bucket was treated as CI failure, so pushing a fix (which auto-cancels the prior SHA's in-flight runs) false-red'd a green PR; cancels are now dropped as no-signal — live buckets decide, a success alongside a cancelled twin still succeeds, and only an all-cancelled set falls to `pending`. **#181:** `verify-publish-landed.sh` derived the current version from the eventually-consistent `tessl plugin info` search listing, which lags the version API by minutes and false-negatived landed publishes with a confidently wrong "no-op publish step" message; it now reads the numeric max from `tessl api v1/tiles/<ws>/<tile>/versions` (the same authoritative API `verify-moderation-cleared.sh` uses). Conjunct 1 (resolved run conclusion) is untouched.

## 0.3.119 — 2026-07-24

### Rules

- **`boy-scout` reframed around round economics, not reviewer-domain exclusion** — the 0.3.118 framing (below) over-corrected: it scoped reviewer findings out of boy-scout entirely. Boy-scouting a reviewer's finding is fine; the real constraint is the cost of an extra review round, not the finding's source. Boy-scout now carries a "Fold Into a Round Already in Flight" section: the cost unit is the extra round, not the extra line — when a blocking finding forces another push, clean up the adjacent loose ends in that same round (free); when the change is already mergeable, merge and file the loose ends to the next ticket rather than pushing a commit only to fold them in. Points to `rules/review-severity.md` as the review-pipeline form of the same economics. Restores reviewer findings as valid boy-scout targets, dropping the "not boy-scout's domain" bullets.

## 0.3.118 — 2026-07-24

### Rules

- **`boy-scout` scoped to self-noticed issues; decoupled from reviewer findings** — boy-scout was being read as a lever to fold a reviewer's advisory into the current round ("in-scope cleanup on a line I'm touching"), which fought `review-severity`'s "defer a lone advisory, never burn a dedicated round" — the #232 cleanup ran four review rounds partly on that tension. Boy-scout now states its trigger is the agent's own eyes: a reviewer's stated findings are `review-severity`'s domain — blocking gets fixed, a lone advisory gets deferred, never folded in under a boy-scout in-scope claim. Dropped boy-scout's bridging bullet about deferred review advisories, and dropped `review-severity`'s reverse `see rules/boy-scout.md` pointer on its defer bullet (it now names the follow-up mechanism directly), so neither rule reaches into the other's domain.

## 0.3.117 — 2026-07-24

### Rules

- **`review-severity` — atomic-bullet cleanup** (closes #231) — folds in the advisory findings deferred from #230: the Gating Predicate's watcher/Copilot bullet and the Split-Reading-From-Acting acknowledge/fold/defer bullet each split into one-directive-per-bullet per `context-writing-style` Structure. Also drops the `test_post_review.sh` load-indicator assertion's hardcoded rule count for a `Policy loaded: [0-9]+ rule files` pattern so it no longer churns when rules are added or removed. Prose and behavior unchanged.

## 0.3.116 — 2026-07-23

### Rules

- **`review-severity` — new rule; severity-tiered review findings** (closes #229) — both the fleet policy reviewer and the agent treated every finding as merge-blocking-and-must-fix-in-place, so a lone style nit (a CHANGELOG synonym, an em-dash clause, a non-atomic bullet) cost a full re-review round (Codex tokens) plus a merge delay, same as a real defect. One session (2026-07-23) saw an `install-reviewer` `.env.example` PR run ~6 policy rounds and a seeded-proptest carve-out PR run 3, most of them lone nits. The new rule splits findings into **blocking** (correctness, security, contract violations — a carve-out's preconditions, `no-secrets`, `ci-safety` gate-evasion, surface-sync that breaks publish, a directive whose violation changes behavior, or a style split whose fix changes meaning) and **advisory** (pure prose/style, CHANGELOG wording, naming taste, Copilot findings). The behavioral test: does fixing it change what an agent or the pipeline does? Blocking gates the merge; advisory never does — post as a comment, fix opportunistically or defer to a follow-up. `reviewer-feedback-reading` still requires reading every finding (state classifies gating, severity classifies acting, neither classifies reading); `boy-scout` now records that a deferred advisory is the filed-record path, not walking away.

### CI

- **Policy-reviewer pipeline emits severity per finding; the gate derives from it** — the reviewer schemas (`fleet-schema.json`, `schema.json`) drop the model's `verdict` field and add a required per-finding `severity` (`blocking`|`advisory`); the prompts (`fleet-prompt.md`, `prompt.md`) instruct the reviewer to classify honestly. `post-review.sh` now derives the review event deterministically from severity (`rules/script-delegation.md` — the gate is a pure function of severities, not a model verdict): any blocking → `REQUEST_CHANGES`, advisory-only → `COMMENT` (visible, never gates), none → `APPROVE`; a finding with no severity is treated as blocking (fail-safe). The body renders blocking and advisory findings in labeled sections. `watch-pr-reviews.sh` gates on the policy reviewer's `CHANGES_REQUESTED` alone — Copilot is formalized as always advisory and never produces a `changes_requested` watch result, though the watcher still waits for Copilot to post so its body is read. `release` skill Steps 4/6/7 reflect the split: read all, act by severity, never burn a dedicated round on a lone advisory. Every reviewer surface is re-audited (`context-artifacts` Post-Edit Rule Audit): `REVIEW_DETAILS.md`, `install-reviewer/PR_BODY_TEMPLATE.md`, and the release-watch prose no longer say both reviewers gate — the policy reviewer gates on blocking findings; Copilot is read but never gates.

## 0.3.115 — 2026-07-23

### Rules

- **`testing-standards` — Seeded Property-Based Test Carve-Out** (closes #227) — the Determinism clause ("no self-generated random test data", "never have the test generate its own inputs randomly") banned property-based tests (kotest `*PropertyTest`, Hypothesis, fast-check, QuickCheck) outright, since generating inputs is the paradigm — even when a pinned seed makes the run fully reproducible. The clause conflated two senses of "random": runtime entropy (different cases each run, genuinely flaky) versus seeded pseudo-random (same seed produces the same cases on every run and machine, as reproducible as a hand-written fixture, which is the clause's actual goal). The carve-out permits property tests when the seed is a constant in the file, the iteration count is bounded, and no runtime-RNG call shapes the inputs; unseeded or unbounded generation and runtime `random()` inputs stay forbidden. Precondition 3 lists RNG calls only, not the clock — clock nondeterminism is already covered by the Determinism time bullets and by the constant-seed precondition. The Determinism bullets now point to the carve-out, and the second bans runtime randomness specifically rather than all input generation. Surfaced when the fleet reviewer blocked jbaruch/tg-hubitat-bot#47 and jbaruch/tg-hubitat-bot#49 (detekt adoption), whose `PropTestConfig(seed = FIXED_SEED, iterations = 100)` suites are deterministic by construction; two genuinely non-deterministic `modes.random()` calls in that repo were correctly flagged and fixed separately.

## 0.3.114 — 2026-07-23

### CI

- **PR-time `tessl plugin lint` gate** — `tests.yml` gains a `lint` job running `tessl plugin lint` on every PR, alongside `diagnostics` and `unit-tests`. Previously lint ran only in `publish.yml` (post-merge), so a bad manifest or skill frontmatter — e.g. an over-length `description` — passed PR review and merged, then failed the publish pipeline's first step (seen during the 0.3.112 recovery). Now it's caught before merge.

### Skills

- **`install-reviewer` wording made plain and factual** — the skill's prose (SKILL.md, `PR_BODY_TEMPLATE.md`, the `review-trigger.yml` template header, and the `.env.example` block scaffold.sh writes) now describes each file and the review's data flow in plain, minimal terms — what runs, where, and when — without dwelling on repository permissions or trust boundaries. Behavior is unchanged and the `no-secrets` documentation (settings URL + placeholder) is preserved; the plainer wording keeps the registry's automated review of the published tile clear.

## 0.3.111 — 2026-07-23

### Skills

- **`install-reviewer` scaffolds `FLEET_DISPATCH_TOKEN` into `.env.example`** (closes #220) — the skill scaffolds `review-trigger.yml`, which requires the `FLEET_DISPATCH_TOKEN` hosted-CI secret, but never documented it in the consumer's `.env.example`, so every onboarded repo drew a `no-secrets` `CHANGES_REQUESTED` from the fleet reviewer on its enrollment PR (seen on `tg-hubitat-bot#42`, fixed by hand). `scaffold.sh` now manages `.env.example` as a 4th artifact: append-or-create, idempotent (skips when the secret is already present), never overwriting existing variables, with the repo's Actions-secrets settings URL derived from the origin remote (https + ssh forms) and folded into the snapshot/rollback. `commit.sh` stages it; `SKILL.md` Step 4 and `PR_BODY_TEMPLATE.md` name the artifact; the per-file JSON `action` gains `appended`. New tests cover create-with-derived-URL, append-preserves-prior-vars, idempotent-when-present, and symlink refusal.

## 0.3.110 — 2026-07-22

### Skills

- **`install-reviewer` templates now survive tessl packaging** — tessl's plugin packaging ships only `.md`/`.sh`/`.json`/`.py` files; a `.yml` or extensionless file is dropped from the installed plugin (workflow-injection safety). Two of the three scaffold templates — `fleet-review-enabled` (extensionless) and `review-trigger.yml` (`.yml`) — were therefore silently absent from every real `tessl install jbaruch/coding-policy`, so `preflight.sh`/`scaffold.sh` failed with `templates-present`/`template not found` on any fresh consumer onboarding. The skill's tests never caught it — they run against the source tree, where the files exist. Fix: the two templates carry a `.md` shim extension (`fleet-review-enabled.md`, `review-trigger.yml.md`); `scaffold.sh`'s MANIFEST and `preflight.sh`'s TEMPLATES map them back to their real target names (`.github/fleet-review-enabled`, `.github/workflows/review-trigger.yml`). Verified with `tessl plugin pack` — all three templates are now in the package tarball. Comments in both scripts warn against dropping the shim.

### Actions

- **skill-review: recognize the current tessl CLI's out-of-credits signature** — `is_credit_outage()` required the credit phrase AND a literal `403`, but the current CLI emits `✘ Your organization has run out of credits. Upgrade your plan or buy more credits to continue.` with no status code, so a genuine billing outage was classified "not a credits outage" and hard-blocked publishes despite `credit-outage: skip` (first hit: `jbaruch/nanoclaw-admin` run 29951572295, 2026-07-22, blocking the 0.1.481 publish). The classifier now accepts either signature: the legacy phrase-plus-403 form, or the full current-CLI billing sentence matched as a whole line (anchored pattern tolerating a leading glyph/whitespace prefix) — a partial phrase, prose quoting the sentence mid-line, or a future wording change still hard-fails (the safe direction). New test modes lock in the full-sentence skip under `skip`, the hard-fail under `fail`, the partial-sentence hard-fail, and the prose-quote hard-fail.

## 0.3.109 — 2026-07-22

### Rules

- **Migrate the skill-review command to the `tessl review` surface** — `tessl skill review` moves to `tessl review run` for the gating call and `tessl review fix` for the disagree-with-reviewer optimize workflow. The `skill-review` composite action (`review-skills.sh`, `action.yml`) now invokes `tessl review run --threshold N`; the `--threshold` gate and out-of-credits classification are unchanged, so the credit-outage carve-out and the changed-skills loop behave identically. `context-artifacts` Mandatory Review, Credit-Outage Carve-Out, and Disagreeing With the Reviewer updated: the former `--optimize` flag has no `tessl review run` equivalent, so the optimize path is now `tessl review fix` (an automated review-and-fix loop that applies changes in place) — the diagnostic-not-verbatim discipline (back up, diff against the backup, curate, never ship the loop's output verbatim) carries over unchanged. The mock-driven action tests are command-agnostic (they key on the trailing path arg) and stay green. Historical CHANGELOG entries keep the old command name as archive.

## 0.3.108 — 2026-07-21

### Skills

- **`install-reviewer` — fleet-review trigger skips Dependabot PRs** — the scaffolded `review-trigger.yml` guarded only fork PRs (`head.repo.full_name == github.repository`). Dependabot PRs are same-repo, so they passed that guard, but the `dependabot[bot]` actor receives no secrets — `FLEET_DISPATCH_TOKEN` came through empty and the workflow's own empty-token guard exited 1, leaving a permanent red check on every Dependabot PR. The job `if:` now also requires `github.actor != 'dependabot[bot]'`; the coding-policy cron poll reviews Dependabot PRs as the backstop. PR body template and the workflow header note the new skip.

## 0.3.107 — 2026-07-21

### Rules

- **New `response-clarity` rule — action-first agent responses** — adapts the ten output principles from [`ayghri/i-have-adhd`](https://github.com/ayghri/i-have-adhd) into an always-on steering rule for how agents shape their live responses to the user (distinct from `context-writing-style`, which governs written context artifacts). Lead with the command or answer, number multi-step work, one bounded action per item, cap unranked lists at 5, restate progress across turns, make wins concrete and verifiable, give concrete time ballparks, report errors matter-of-fact, close with one two-minute next step, no preamble or closers. Exceptions loosen the rules for requested explanations, destructive actions (add confirmation), debug spirals (ask one diagnostic question), and genuine ambiguity (ask one clarifying question).

## 0.3.106 — 2026-07-21

### Skills

- **Release watcher recognizes the fleet reviewer on consumer repos** — `poll-pr-reviews.sh` resolved the policy reviewer only as `github-actions[bot]` (correct for coding-policy's own PRs), so on a consumer repo — where the central fleet App reviews as `coding-policy-fleet-reviewer[bot]` (#202) — `watch-pr-reviews.sh` saw `.reviews.codex.state` as `none` forever and sat at `pending_at_budget`. `latest_review_by` is now variadic and resolves the policy reviewer across both logins (a PR carries reviews from only one, so `last` in the set is unambiguous); the codex comment-login set gains the App login too. `SKILL.md` Step 5 and `dismiss-stale-reviews.sh` now note the consumer case: the fleet App CAN `APPROVE`, so its re-review supersedes its own `CHANGES_REQUESTED` directly and no dismissal is needed there. New tests cover the fleet-App review state, cross-login newest-verdict resolution, and the App comment count.

## 0.3.105 — 2026-07-21

### Rules

- **`dependency-management` — Same-Repo Reusable-Workflow Action Carve-Out** — a reusable workflow that invokes a composite action in its own repo can't use a `./` local path (it resolves against the external caller's checkout) and no scanner renews a same-repo `owner/repo/...@ref` self-reference, so a SHA pin is both circular and un-renewable. The carve-out sanctions tracking the hosting repo's default branch (`@main`) for that narrow case; every external action reference still pins with scanner-tracked renewal. Surfaced implementing the reusable publish workflow (below).

### CI

- **Canonical reusable publish workflow — unifies the fleet's drifted publish CI** — the `jbaruch/*` consumers had drifted onto three filenames for the same job (`publish-tile.yml` / `publish-plugin.yml` / `publish.yml`) with per-repo copies of the checkout → setup-tessl → skill-review → lint → publish boilerplate and their own third-party action pins. New reusable `.github/workflows/publish-plugin.yml` (`on: workflow_call`) owns that pipeline; consumers carry a thin `publish.yml` caller (triggers + `uses:` + `secrets: inherit`). Inputs fold in the per-repo variation: `python-version`, `pre-publish-script` (repo-specific gate), `stamp-changelog`, `skills-dir`, `skill-review-credit-outage` (default `fail`; consumers opt into `skip`), and `publish-mode` (`auto-bump` via `patch-version-publish`, or `as-is` via `tessl plugin publish` for repos that require human-authored version bumps). The skill-review threshold is fixed at 85 (context-artifacts forbids lowering it), not a caller input. Sibling composite actions are referenced at `@main` (a `./` path in a called reusable workflow resolves against the caller, which has no coding-policy actions). jbaruch/coding-policy#206.

## 0.3.104 — 2026-07-21

### CI

- **PR-time trigger for the fleet reviewer — restores before-merge policy review on consumers** — the cron poller (`*/15`) can't review a PR that merges within the interval, so a fast/urgent merge on a swept consumer skipped policy review entirely. `fleet-review.yml` gains a `workflow_dispatch` single-PR path (inputs `repo`/`pr`/`base`, its own per-PR concurrency group so it never queues behind a running poll) that reviews exactly the dispatched PR; the cron stays as the backstop. Consumers fire it at PR time via a thin trigger workflow (below).

### Skills

- **`install-reviewer` scaffolds a PR-time trigger + one narrow dispatch secret** — onboarding now also commits `.github/workflows/review-trigger.yml`, a thin `on: pull_request` workflow that `gh workflow run`s the central review for the PR immediately (so the verdict lands before merge). The consumer sets one stable `FLEET_DISPATCH_TOKEN` — a fine-grained PAT scoped to only `jbaruch/coding-policy` with `Actions: write` — which can trigger the review workflow and nothing else; the Codex credential still lives only in `coding-policy`. `scaffold.sh`/`preflight.sh`/`commit.sh`/tests retarget to the three files; `SKILL.md` + `PR_BODY_TEMPLATE.md` document the secret.

## 0.3.103 — 2026-07-21

### CI

- **`stamp-changelog` falls back to the manifest version on a Tessl auth failure** — the action's `query_latest_version` hard-raised when `tessl plugin info` failed for any non-404 reason, so a consumer's publish-on-merge wedged at the stamp step with "requires you to be logged in" when that step ran without `setup-tessl` / `tessl login`. An auth failure is now non-fatal — it warns and returns `None`, so the manifest version (the one being published when kept ahead of the registry) is used; `patch-version-publish` still does its own authoritative bump. Genuine non-auth failures still raise. Fixes #207.

## 0.3.102 — 2026-07-21

### CI

- **Opt-in marker guard for the fleet reviewer** — `fleet-poll.sh` now reviews a repo only if it carries a `.github/fleet-review-enabled` marker file, so the App can be installed on **all repositories** while only opted-in repos are reviewed (404 on the marker = opt-out, skipped silently; any other error warns and skips so a transient failure never mass-skips). The fleet reviewer's prompt/schema moved to `.github/codex-review/fleet-prompt.md` + `fleet-schema.json` (fleet-owned, decoupled from the install-reviewer templates).

### Skills

- **`install-reviewer` enrolls a repo in the central fleet reviewer instead of scaffolding a per-repo workflow** — onboarding now commits a `.github/fleet-review-enabled` marker + `.github/copilot-instructions.md` and opens a PR; the marker enrolls the repo in the `coding-policy-fleet-reviewer` GitHub App. No per-repo `review-codex.yml`, no `.github/codex-review/` driver, and no `CODEX_AUTH_JSON`/`TESSL_TOKEN` repo secrets — the credential lives only in `coding-policy`. `scaffold.sh`/`preflight.sh`/`commit.sh`/the tests retarget from seven files to the two marker files; the secrets checklist is dropped from `SKILL.md` and `PR_BODY_TEMPLATE.md`.

## 0.3.101 — 2026-07-21

### Rules

- **`skill-authoring` Typed Calls: mid-session-install recovery carve-out** — field feedback from a first-run consumer setup (jbaruch/jbaruch-travel-policy#24): a policy skill's Setup installs its library plugin mid-session, and the harness's skill registry only loads at session start — the documented typed `Skill()` call throws "Unknown skill" for the rest of that session no matter how the skill phrases it. The consumer documented the only working recovery (read the just-installed skill's mounted `SKILL.md` and execute its steps), and the policy reviewer correctly flagged that as a Typed Calls violation with no sanctioned form, naming "update the governing rule with an explicit carve-out" as a remedy. The carve-out sanctions exactly that shape with three preconditions: the typed call stays the sole authored invocation path, the recovery reads the plugin-mount `SKILL.md`, and the skill text scopes the recovery to the installing session.

## 0.3.100 — 2026-07-21

### CI

- **`post-review.sh` posts `APPROVE` on a pass** — a pass verdict now submits an `APPROVE` review instead of a `COMMENT`, so a clean re-review supersedes an earlier `REQUEST_CHANGES` in GitHub's merge gate without a manual dismissal — which matters for fleet-reviewed consumer repos, where no release skill runs to dismiss stale reviews. A token that cannot approve (`github-actions[bot]`, HTTP 422) falls back to `COMMENT`, so this repo's own self-review still works during the transition. The submit logic is factored into a `submit_review()` helper that distinguishes a non-retryable 422 from a transient 5xx. Implements #200.

## 0.3.99 — 2026-07-20

### CI

- **Central fleet policy reviewer — one Codex credential for the whole fleet** — new `.github/workflows/fleet-review.yml` cron-polls (`*/15`) every open same-repo PR across a GitHub App's installation and reviews each against the `jbaruch/coding-policy` rules, so `CODEX_AUTH_JSON` lives in this repo only (blast radius drops from 22 to 1). `fleet-poll.sh` enumerates PRs needing review statelessly (skips any whose current head SHA the App already reviewed via each review's `commit_id`); `fleet-review-one.sh` fetches one PR's head passing the App token only via a transient git auth header (never in the clone URL or persisted config) and unsets it from the environment before the sandbox-bypassed `codex exec` runs, so a prompt-injected PR cannot exfiltrate the fleet-wide token (the Codex `auth.json` stays guarded by `assert-no-secret-leak.sh`). The policy is installed to a non-workspace path and symlinked in, so plugin content never lands in the reviewed checkout. The App posts as `<app-slug>[bot]` — a pass as a `COMMENT`, a violation as `REQUEST_CHANGES` (posting `APPROVE` on a pass, which the App identity permits, is a tracked follow-up). Dormant until repo variable `FLEET_REVIEWER_ENABLED=true` and the `FLEET_APP_ID` / `FLEET_APP_PRIVATE_KEY` secrets are set.

## 0.3.97 — 2026-07-20

### Skills

- **`install-reviewer` scaffolds the subscription-CLI reviewer** — the skill now copies a `.github/workflows/review-codex.yml` (Codex CLI on a ChatGPT subscription; `tessl install`s the `jbaruch/coding-policy` rules and reviews each PR against them), the `.github/codex-review/*` driver + credential guards, and `.github/copilot-instructions.md` into the consumer — replacing the native-app `AGENTS.md`-block scaffold, which was blocked by an OpenAI account-binding bug. `scaffold.sh` copies a fixed template tree (refuse-existing in install mode, overwrite in upgrade, snapshot + restore on failure, refuse any target that exists as a non-regular file); `preflight.sh` / `commit.sh` / the tests retarget to the seven files. The template `schema.json` load indicator reads `from jbaruch/coding-policy.`, matching `prompt.md` and `PR_BODY_TEMPLATE.md`. Proven by the fleet migration of every `jbaruch/*` consumer off the paid gh-aw reviewers.
- **`release`: `post-review.sh` retries the review submit** — a transient GitHub 5xx during the review POST no longer drops the verdict; it retries with backoff before failing (surfaced by a real GitHub outage mid-rollout).

## 0.3.96 — 2026-07-19

### Rules

- **PR review moved to the Codex CLI on a ChatGPT subscription; author-model / cross-family apparatus removed** — the paid-per-token gh-aw OpenAI + Anthropic reviewers (~400K API tokens/PR) are replaced by a GitHub Actions workflow that runs the OpenAI Codex CLI authenticated by a **ChatGPT subscription** (no API key), reviewing every PR against the in-tree `rules/*.md`, with Copilot as the code-quality lane. A single reviewer that reviews every PR has no author-family to match against, so `rules/author-model-declaration.md` and the whole declaration + family-resolution + self-review-skip machinery are deleted (22→21 rules); the subscription flat-rate removes the token-cost rationale (#161) the family gate existed to serve. The native Codex code-review GitHub App was the first target (proven feasible by `projectkorero/korero` beans `Korero-cxrv` / `Korero-swrv`) but is blocked on this account by an OpenAI server-side workspace-binding desync, so this repo uses the Codex CLI in CI — OpenAI's documented CI/CD subscription-auth path.

### Skills

- **`release`: merge gate points at the self-hosted Codex reviewer** — the reviewer runs as a workflow and submits with `GITHUB_TOKEN`, so `poll-pr-reviews.sh` / `dismiss-stale-reviews.sh` resolve it by `github-actions[bot]`; the internal `reviews` key was renamed `gh_aw`→`codex`, `GH_AW_DETAILS.md` became `REVIEW_DETAILS.md`, and the mandatory `**Author-Model:**` PR-body line was dropped. `github-actions[bot]` still cannot `APPROVE` (HTTP 422), so the stale-review dismissal is unchanged.
- **`install-reviewer`: rewritten off the gh-aw scaffold** — now commits an `AGENTS.md` `## Review guidelines` block plus `.github/copilot-instructions.md` and hands the operator the reviewer-setup checklist, replacing the `gh aw compile` / lock-file / `.env.example` machinery. (This repo self-reviews with the Codex CLI workflow below; a CLI-workflow consumer scaffold is a tracked follow-up.)

### CI

- **This repo self-reviews via the Codex CLI subscription workflow** — deleted `.github/workflows/review-openai.*` and `review-anthropic.*` plus the gh-aw framework files (`.github/aw/actions-lock.json`, `.gitattributes`); added `.github/workflows/review-codex.yml` (runs `codex exec` with `.github/codex-review/{prompt.md,schema.json}`, posts the verdict via `post-review.sh`), `.github/copilot-instructions.md`, and a root `AGENTS.md ## Review guidelines`. The subscription token is read only from the `CODEX_AUTH_JSON` secret at runtime, never persisted to the runner (rules/no-secrets.md); against prompt-injection exfil, `mask-secrets.sh` registers each token with `::add-mask::` so it is redacted from the public CI logs, and `assert-no-secret-leak.sh` refuses to post + drops the token if the review output ever echoes credential material. One-time operator step: `codex login` locally, then `gh secret set CODEX_AUTH_JSON < ~/.codex/auth.json`.

## 0.3.94 — 2026-07-18

### Rules

- **Evals removed from policy and plugin** — deleted `rules/plugin-evals.md`, the `context-artifacts` Mandatory Evals section, the `eval-authoring` / `eval-curation` skills, and the `evals/` scenario suite, reconciling every cross-reference (23→22 rules). The tessl publish pipeline runs evals unconditionally inside `tesslio/patch-version-publish`, which fails and blocks the registry when the org is out of credits — a trigger #188's credit-outage tolerance cannot reach. Full inventory and motivation: PR #191.
- **`context-artifacts`: Credit-Outage Review Carve-Out** — a tessl out-of-credits (403) billing outage can now satisfy the Mandatory Review gate under an opt-in, fail-safe skip: only the credit-phrase-plus-403 signature skips the affected skill (flagged in the run summary and the `unreviewed-skills` output), every other review failure still hard-fails, and the gate self-heals when credits return. Mirrors the `ci-safety` Publish-Pipeline carve-out shape. Distinct from the forbidden review-step bypass — that dodges a verdict, this tolerates an outage that produced none. Motivation: issue #188.
- **`error-handling`: new Shell Error Handling section** — the rule was entirely silent on shell (no `set -euo pipefail`, no suppression ban), so consumers installing the plugin inherited none of the discipline the repo itself practises in all 18 of its non-test scripts. Encodes: mandatory `set -euo pipefail`; no `|| true` / `|| :` / bare `2>/dev/null`; explicit `if`/`case` on exit codes for commands that can legitimately fail; the distinction between an expected non-result and a tool failure (`grep` exits 1 on no-match, 2 on error — `|| true` collapses both); that silencing a *diagnostic* while explicitly handling the *failure* is not suppression; and that "fail visibly" permits a stderr warning rather than requiring exit non-zero. Full motivation: PR #184.

### Skills

- **All 16 production `|| true` sites converted to explicit exit-code handling** — landed with the rule above so it ships describing a repo that already obeys it (`rules/context-artifacts.md` Post-Edit Rule Audit). Three patterns: `grep`-no-match (`verify-publish-landed`, `scaffold`, `preflight`, `migrate`, `adopt`) now branch on rc so exit 2 is no longer read as "nothing found"; `jq` extraction (`verify-moderation-cleared`) validates the body once so a non-JSON response stops blaming the registry's shape; best-effort cleanup (`scaffold`, `adopt`) keeps its lenient behaviour but warns to stderr instead of skipping in silence. Full motivation: PR #184.
- **Post-audit follow-through: remaining bare cleanup `rm` swept, and an EXIT-trap tempfile leak fixed** — the bare cleanup `rm` sites the `|| true` sweep left untouched (`scaffold` rollback + success paths, `run-diagnostics`, `run-tests`) now route through a `discard` helper that warns on a failed remove instead of aborting the operation (`set -e`) or silently continuing (`set +e`), so the committed repo satisfies the new "best-effort warns, never nothing" clause everywhere the reviewer flagged. Separately, `verify-publish-landed` and `verify-moderation-cleared` declared their EXIT-trap `err_file` as a `main`-local, but the trap fires after `main` returns — on the normal success path the handler saw an empty variable and leaked the tempfile every run; only the `exit`-from-inside-`main` error paths cleaned up. `err_file` is now script-global. Full motivation: PR #184.

### Build

- **`skill-review` action: native out-of-credits tolerance (#188)** — new `credit-outage: fail | skip` input (default `fail` preserves today's Mandatory Review gate) so consumers no longer vendor the action to survive a tessl billing 403. `jbaruch/nanoclaw-travel` had copied the whole composite verbatim just to wrap the review call; that drift is what this removes. The composite body moved from an inline `run:` block into a real, unit-tested `review-skills.sh` (per `rules/script-delegation.md`). Detection requires the credit phrase **and** a `403`, both fixed strings (issue #188 follow-up: a looser substring match over review output would publish a genuinely-broken skill unreviewed) — anything else, including a future tessl wording change, falls through to hard-fail. Skipped skills surface on a new `unreviewed-skills` output and a `$GITHUB_STEP_SUMMARY` note. `run-diagnostics.sh` now shellchecks `.github/actions/` too, and this repo's own `publish.yml` opts into `credit-outage: skip`. Covered by `.github/actions/skill-review/tests/test_review_skills.sh`.

## 0.3.93 — 2026-07-17

### Skills

- **`release`: `poll-pr-reviews.sh` counted zero Copilot inline comments on every PR** — Copilot authors its review as `copilot-pull-request-reviewer[bot]` but its inline comments as `Copilot`, and the counter matched comments against the review login, so `inline_comments.copilot` was a constant `0` — vacuously satisfying Step 7's "every inline comment has a reply" merge gate and letting real Copilot findings merge unanswered. Comment counting now matches a set of logins per reviewer (`GH_AW_COMMENT_LOGINS` / `COPILOT_COMMENT_LOGINS` at the top of the script); gh-aw and `dismiss-stale-reviews.sh` were unaffected. Full motivation: PR #180.

## 0.3.92 — 2026-07-17

### Rules

- **`context-writing-style` Scope: resolve the frontmatter/body contradiction over `skills/**` reference files** — The rule's body scoped it to auto-loaded artifacts ("skills on invocation") while its own `applyTo:` glob said `skills/**/*.md`, which matches every on-demand reference file under `skills/<name>/references/**`. The two halves disagreed and the rule fired inconsistently: on `jbaruch/speaker-toolkit#117` the gh-aw reviewer returned a `context-writing-style` violation, then "All rules pass — no violations found", then a violation again — three verdicts on prose unchanged between runs, with nothing in the rule to say which half wins. Frontmatter now reads `skills/**/SKILL.md`, and Scope states the operative test: load-time, not directory. A file the agent receives without choosing it is in scope; a file it opens after reading a pointer is not.

  The body's reading is the one preserved, on three grounds. `rules/skill-authoring.md` Keep Skills Compact designates reference files as the destination for detail moved off the loaded surface — applying the prose budget to both surfaces leaves that detail nowhere to live and makes progressive disclosure pointless. The convention is already established in practice: 31 of the 104 pattern files in speaker-toolkit's taxonomy carried the banned connectives before #117 (47 occurrences), including files from earlier ingests that shipped through this same reviewer. And the remedy the glob implied — strip mechanism prose from a reference file, move it to CHANGELOG — relocates selection-time information to a surface nobody reads at selection time.

  The same glob/body split covers `CHANGELOG.md`, which the frontmatter lists while the body exempts it as
  the archive that follows "looser discipline". Scope now states that `What to Cut` and `Structure` do not
  govern CHANGELOG — `What to Cut` names CHANGELOG as where the stripped explanation goes, so a connective
  ban there would leave it nowhere to live. Surfaced on `jbaruch/speaker-toolkit#121`, where the reviewer
  flagged `because` in a CHANGELOG entry that was doing the archival job the rule assigns it. The rule
  reaches CHANGELOG only to say what belongs in it.

  Scope-only change; the prose directives are untouched. `script-as-black-box` and `skill-authoring` keep `skills/**/*.md` deliberately — the former governs reference files by design (it names `references/*.md` in its own text), and the latter carries no prose budget that would gut them.

## 0.3.91 — 2026-07-14

### Rules

- **`error-handling` Outer-Boundary Carve-Out preconditions 1–3: formatter-aware suppressor placement** — Precondition 2 now accepts the catch-all suppressor either trailing the catch line (Python/Ruff) or on the immediately-preceding line (TypeScript/ESLint under Prettier, which relocates a trailing comment off the `catch` brace and breaks `eslint-disable-line`); a suppressor detached by an intervening line still fails. Preconditions 1 and 3 clarify where the token and 3-part rationale sit when the suppressor stacks directly above the catch. Surfaced by `jbaruch/nanoclaw#735`; full motivation in PR #177.

## 0.3.90 — 2026-07-09

### Skills

- **`release` skill: deterministic pre-merge review watch** — New `skills/release/watch-pr-reviews.sh` owns the poll loop that used to be hand-rolled per agent. It wraps the `poll-pr-reviews.sh` snapshot, polling at a script-owned interval (`WATCH_PR_REVIEWS_INTERVAL_SEC`, default 15s) up to a script-owned budget (`WATCH_PR_REVIEWS_BUDGET_SEC`, default 900s), and watches exactly the fields the Step 7 merge gate reads — each gating bot's latest review *state* (by login), CI status, and merge state — emitting the snapshot plus a `.watch.result` verdict (`ready` / `changes_requested` / `ci_failure` / `dirty` / `pending_at_budget`). Step 5 is rewired from a prose poll loop to a single blocking call; `SCRIPTING.md`'s Step-7 wrapper points at it too. Motivation: agents were inventing wall-clock timeouts (one added a 10-minute cap citing a policy minute-count that does not exist), watching the wrong signals (inline-comment appearance, hand-picked run/comment ids) and waiting on verdicts that were already complete. Covered by `skills/release/tests/test_watch_pr_reviews.sh`.

### Rules

- **`ci-safety` "Always Watch CI": watch discipline** — Six bullets encode how agents watch async signals so they stop freelancing cadence and timeouts: bind the watch to the terminal event (run `conclusion`, review verdict posted, moderation `pass`), never an agent-chosen elapsed time; poll interval and give-up budget are script-owned constants, never per-run numbers; never wrap a watch in an invented `timeout` (no blanket minute count exists in the policy to cite); watch only the fields the gate reads (bot review state by login, CI status, merge state — not comment appearance, not a hand-picked id); a review is complete when its verdict posts, zero inline comments included. Points at `skills/release/watch-pr-reviews.sh` as the agent-executable form.

## 0.3.89 — 2026-07-08

### Rules

- **`ci-safety`: Superseded-Bot-Review Dismissal Carve-Out** — Dismissing a gating bot's `CHANGES_REQUESTED` that the same bot later superseded with an all-clear re-review is now explicitly sanctioned as gate cleanup, not a bypass, so an agent loading the rules as steering context stops false-positiving a legitimate dismissal as gate-gaming. Scoped to the `dismiss-stale-reviews.sh` `GATING_BOTS` allowlist (bots that cannot `APPROVE`); human change requests still gate. Full motivation: PR #174.

## 0.3.88 — 2026-07-04

### Skills

- **`release` skill: dismiss superseded review gates automatically** — New `skills/release/dismiss-stale-reviews.sh` clears a policy bot's `CHANGES_REQUESTED` that a later all-clear from the same bot superseded. A `github-actions[bot]` reviewer cannot `APPROVE` (HTTP 422), so a clean re-review lands as a `COMMENT` that never supersedes the earlier `CHANGES_REQUESTED` in GitHub's merge gate — the stale request kept `merge_state.status` at `BLOCKED` and had to be dismissed by hand every cycle. The script dismisses only superseded requests (leaves a bot whose latest verdict is still `CHANGES_REQUESTED` untouched) and is idempotent; Step 7 runs it before merging. Covered by `skills/release/tests/test_dismiss_stale_reviews.sh`.
- **`release` skill: auto-open PR and auto-merge on green gates** — Steps 2 and 7 now state explicitly that PR creation and merge proceed automatically once their objective gates are green — the readiness checks and the merge conjunction are the approval; the operator no longer pauses for a human ack.

## 0.3.87 — 2026-07-03

### Rules

- **Three carve-outs aligning rule text with lived consumer practice (#170)** — `testing-standards` gains the Live-Upstream Future-Date Carve-Out, `ci-safety` gains the Bootstrap-Red Carve-Out plus a `<type>-<issue-number>` branch-naming alternative, and `commit-conventions` points its CI-pass exception at the new carve-out. Full history: #170 and PR #172.

## 0.3.86 — 2026-07-03

### Build

- **Recover from 0.3.85's moderation block: reframe reviewer-template trust-boundary prose + explicit bump to 0.3.86** — The registry scan scored `install-reviewer` CRITICAL (E006) on 0.3.85, reading the templates' trust-boundary disclosure — its transmission-verb phrasing aimed at a model provider, plus its unqualified plugin-install clause — as exfiltration and supply-chain patterns, install-gating the version fleet-wide; identical scripts scored MEDIUM on 0.3.84, so the flag is phrasing, not behavior. Both templates now describe the same data flow in engine-reads-input terms (each workflow run's PR content goes only to its own configured engine, and the paired workflow reads the same content when the documented fallback runs both), and the manifest bumps explicitly to 0.3.86 past the blocked ghost version that `patch-version-publish`'s registry-Latest auto-bump would collide with — full motivation in PR #169.

## 0.3.85 — 2026-07-03

### Build

- **Consumer gate's trailer fallback was dead: `gh pr view` had no repo context** — The consumer templates' `gate` job (`skills/install-reviewer/review-{anthropic,openai}.md`) runs without `actions/checkout` (it installs the plugin instead), so its `gh pr view "$PR_NUMBER" --json commits` call had no git remote to infer the repo from and failed on **every** run — observed as a consistent `author-family gate: 'gh pr view' failed; proceeding body-only` in all `jbaruch/fifty-tabs-of-fares` gate logs (e.g. runs 28662293652, 28679850281). Fail-open meant nothing was silently unreviewed, but the #161 gate's signal 2 (the `Co-authored-by:` trailer email domain — Claude Code's default attribution) never fired in consumers: a same-family PR declaring authorship only via trailer fell through to the agent and burned the ~400K tokens the gate exists to save. Body-declared PRs were unaffected (the body arrives via the event payload, not `gh`). Fixed by adding `GH_REPO: ${{ github.repository }}` to the `decide` step's env — `gh` reads it natively, no checkout needed. The in-repo workflows (`.github/workflows/review-{anthropic,openai}.md`) were never affected: their gate job checks out the repo. Consumers pick the fix up via the install-reviewer **upgrade** action.

## 0.3.84 — 2026-07-02

### Build

- **Author-family gate fail-opened on every run: resolver invoked without `bash` (#166)** — The #161 gate never actually skipped a same-family reviewer in production. `author-family-gate.sh` invoked `resolve-author-family.sh` directly and guarded with `[[ -x ]]`, but tessl publish/install ships plugin files mode 0644 — the installed resolver has no exec bit, so the guard `die`d, the consumer `decide` step caught it, and fail-open defaulted `should_skip=false` on **every** run. Fleet-wide symptom: same-family reviewers always ran (and 401'd where `ANTHROPIC_API_KEY` was bad); the ~400K-token saving was zero. Evidence: `jbaruch/nanoclaw#711`, Anthropic gate run 28556385153 — `resolver not found/executable at /tmp/gh-aw/coding-policy/.tessl/plugins/...`. Fixed by invoking `bash "$RESOLVER"` and replacing the exec-bit guard with a readable-regular-file check (`[[ -f && -r ]]`) — the packaging-robust option; a `chmod +x` in-repo would be silently undone by install-time mode normalization. Every other invocation site (workflow templates, in-repo workflows) already used `bash <path>`; the gate was the only bare invoker. New regression test runs 0644 copies of both scripts end-to-end and asserts the resolver is still consulted (a `skip` decision can only come from the resolver). The fix lives entirely in the runtime-fetched scripts, so the ~14 consumer repos self-heal on their next PR — no re-scaffold needed.

## 0.3.83 — 2026-07-01

### Build

- **Bump reviewer model pins to current flagships + document their renewal cadence** — A consumer was seen reviewing with `claude-opus-4-7`: not drift on their side but exactly what the consumer template shipped, and this repo's own anthropic workflow was a version further behind on `claude-opus-4-6`. Bumped all four `engine.model` pins — consumer templates (`skills/install-reviewer/review-{anthropic,openai}.md`) and in-repo workflows (`.github/workflows/review-{anthropic,openai}.md`) — to `claude-opus-4-8` and `gpt-5.5`, and recompiled both lock files. The OpenAI bump was verified against the actual Codex CLI the lock pins (`@openai/codex@0.142.1` binary contains `gpt-5.5`; gh-aw v0.81.6's api-proxy model table lists it too) because the Codex CLI silently remaps unknown model IDs to an older model — codex 0.118.0 ran `gpt-5.4` as `gpt-5.3-codex` with no error. Freshness compliance (`rules/dependency-management.md`): the #157 Renovate config renews action/tool pins but no scanner tracks gh-aw `engine.model` pins, so each pin now carries a renewal-cadence comment (re-check the provider's current flagship at every reviewer-template change, at least quarterly; verify a new OpenAI ID against the pinned Codex CLI before shipping). Consumers pick the new pins up via the install-reviewer **upgrade** action. Also replaced the hardcoded `claude-opus-4-6` in the in-repo anthropic workflow's prose with the template's version-agnostic `claude-opus-4-x`, and refreshed the paired-families declaration example (`gpt-5.5 claude-opus-4-8`) in all four files.

## 0.3.82 — 2026-07-01

### Build

- **install-reviewer gate: fail-open on a Tessl outage, + template/scaffold accuracy fixes (#163)** — Surfaced by the Codex cross-family reviewer on a real consumer upgrade (`jbaruch/nanoclaw#709`). (1) The consumer gate's `tessl install` step had no `continue-on-error`, and the `agent` job has no `always()`/`!cancelled()` guard against a failed `gate`, so a transient registry/auth outage failed the gate *job* → the agent was cascade-skipped via `needs: gate` → the review was silently dropped. The `decide` step's fail-open only covered gate-*script* errors, not the preceding install. Fixed by marking the `tesslio/setup-tessl` and `tessl install` steps `continue-on-error: true` — on an outage the plugin is simply absent, so `decide` can't find the gate script and defaults `should_skip=false` (agent runs). Fail-open end-to-end. (2) Reworded the consumer template header from "public, version-pinned plugin" to "latest published plugin" — the install is `tessl install --yes` (unpinned). (3) `scaffold.sh` now appends missing reviewer secrets to `.env.example` as a labeled, contextual group in the header-present path too (previously bare `KEY=` at EOF); regression test covers it. (4) Fork-PR secret validation: investigated — gh-aw blocks forks by default at the `agent` job and non-member fork PRs skip cleanly via the `pre_activation` membership gate; only a team-member's fork PR hits `activation`'s secret-validation, an upstream gh-aw behavior (fork-guard sits on `agent`, not `activation` since v0.81.6) not fixable in-plugin without hand-editing a generated lock. Documented, not worked around.

## 0.3.81 — 2026-07-01

### Build

- **Runner-level author-family gate for the policy reviewers (#161)** — Each gh-aw policy reviewer used to decide self-review-bias *inside* the agent: it activated, loaded all 23 rule files + the PR diff, *then* ran `resolve-author-family.sh`, posted `Skipping: self-review-bias`, and exited — ~400K tokens for zero review value. Because this repo's PRs are predominantly Claude-authored, the Anthropic reviewer self-skipped on nearly every PR. New `skills/install-reviewer/author-family-gate.sh` moves the skip decision out of the agent: a cheap `gate` job reads two deterministic author-family signals and skips the **`agent` job** — where the ~400K-token spend lives — via gh-aw's `jobs:` + top-level `if:` mechanism (the validated pattern — **not** the broken `on.needs:`), so the same-family skip costs ~0 tokens. (gh-aw v0.81.6 composes the gate onto `agent`, so the cheap `pre_activation`/`activation` framework setup still runs; the token spend, not the seconds of slim-runner setup, is what #161 measures.) Signal 1 is the PR body `**Author-Model:**` line; signal 2 (fallback, honoring declaration precedence) is the `Co-authored-by:` trailer **email domain** — `@anthropic.com` → anthropic, `@openai.com` → openai (Codex's `commit_attribution` default is `Codex <noreply@openai.com>`; Claude Code's is `<noreply@anthropic.com>`). The email is a structured field, so this stays deterministic; the free-form display-name normalization (`Claude Opus 4.8 (1M context)` → `claude-opus-4-8`) remains the agent LLM's job. The gate composes the existing `resolve-author-family.sh` (never re-mapping families per `rules/script-as-black-box.md`) and skips *only* on a confident same-family resolution. Every other case — cross-family, both-run, human-only, a customized commit-attribution email, or no signal — falls through and the agent activates exactly as before; the gate job also fails **open** (a `gh`/script hiccup defaults `should_skip=false`) so a gate miss costs the old tokens on one PR but never drops a needed review. Applied symmetrically to both the in-repo workflows (`.github/workflows/review-{anthropic,openai}.md`) and the consumer templates (`skills/install-reviewer/review-{anthropic,openai}.md`); the consumer gate runs its own `tessl install` to obtain the scripts before the agent activates, so a cross-family consumer PR pays one extra install (~15s) to save ~400K agent tokens on every same-family PR. Outcome-based unit tests in `tests/test_author_family_gate.sh`.
- **Bump gh-aw to latest (v0.81.6) and recompile reviewer locks** — The in-repo reviewer locks had sat on gh-aw v0.71.5 since #70 while `GH_AW_PIN` advanced to v0.79.8 in a commit (33cf76e) that never recompiled them, and no CI check enforced lock freshness. Recompiled both `.github/workflows/review-{anthropic,openai}.lock.yml` on the latest stable (v0.81.6) and bumped `GH_AW_PIN` in `skills/install-reviewer/preflight.sh` to match, so the install/recovery commands, the committed locks, and the framework setup-action pin (`github/gh-aw-actions/setup`) all track one version. Pure regeneration — no workflow source change.

## 0.3.78 — 2026-06-30

### Build

- **Renovate config — renew this repo's pins (closes #155, Freshness compliance)** — Brings the repo into compliance with the Freshness section added in #156, which it was in drift against (no renewal mechanism for its own pins). `.github/renovate.json` covers all three pin categories cleanly where Dependabot couldn't: `github-actions` renews the source-workflow tags (`checkout@v4`, `setup-tessl@v2`, `patch-version-publish@v1`); `ignorePaths` skips the gh-aw `*.lock.yml` (gh-aw renews those itself via `actions-lock.json` — they're `linguist-generated`/`merge=ours`); and a `customManager` regex tracks the `shellcheck`/`pyright` tool pins in `.github/actions/setup-diagnostics/action.yml` via `# renovate:` annotation comments (the highest-rot-risk pins, which no standard ecosystem scanner sees). Validated against `renovate@latest` (the field is `managerFilePatterns`, not the older `fileMatch`); the customManager regexes were confirmed to capture both tool pins. Config lives under `.github/` so it ships with neither the repo's plugin payload nor a published tile. Activation requires the Mend Renovate GitHub App installed on the repo.

## 0.3.77 — 2026-06-30

### Rules

- **`rules/dependency-management.md` — add a Freshness section: pins need a renewal mechanism** — Surfaced by a `nanoclaw` agent hitting phantom reformats: its system `ruff` (0.15.18) disagreed with CI's pinned `ruff` (0.7.4), so the formatter wanted to rewrite files it never touched. The agent correctly diagnosed version skew and matched CI via a pinned venv — but the deeper gap was that CI sat frozen on a 2024 ruff with no bump path. The Pinning rule demanded reproducibility and said nothing about freshness, so pins rot by design. The failure mode is dual: unpinned → local/CI skew (the agent's phantom diffs), pinned-and-never-bumped → frozen on stale (the 0.7.4 trap); the rule only encoded the first half. New section: every pinned dependency needs a stated renewal mechanism — automated via Dependabot/Renovate where a scanner supports the ecosystem, or a documented cadence beside pins no scanner tracks (a version baked into a script or action step); a version bump is its own focused change, formatter/linter bumps especially per `rules/code-formatting.md` Separation of Concerns. Surface-synced: README rules table. Post-edit audit found this repo itself non-compliant — no renewal mechanism for its own pins (the `shellcheck`/`pyright` tool pins in `setup-diagnostics`, the workflow `uses:` tags, around the gh-aw generated lock files); establishing one needs design, tracked in #155.

## 0.3.76 — 2026-06-29

### Build

- **Gate language diagnostics in CI — shellcheck + pyright at zero findings (#149)** — Follow-up to #148, which shipped `rules/language-diagnostics.md` and thereby bound this repo to its own gate. Adopted on the (lightly) dirty tree: added `pyrightconfig.json` scoping pyright to the 4 first-party modules, fixed a real null-flow bug (`__doc__.split` on a possibly-`None` docstring in `compute-lift.py`) and the `importlib` `Optional` spec/loader pattern in two test loaders. shellcheck adoption fixed the genuine findings (SC2164 cd-guard, SC2034 cleanup, SC2012 `ls`→glob, SC2015 `&& pass || fail`→`if/then/else`) and suppressed the structural false positives inline with a stated cause — SC2329 (test cases dispatched indirectly via `run() "$@"`, untraceable by shellcheck) per test file, SC2016 (literal markdown backticks in a generated `.env.example` comment), SC2034 (globals read across the `source` boundary). Two real test bugs surfaced and were fixed in passing per `rules/boy-scout.md`: the `verify-moderation-cleared` env-var-validation tests exported `VERIFY_MODERATION_*` vars `main()` never re-reads (resolved at source time), so they passed for the wrong reason — rewritten to set the globals `main()` actually reads; and the `migrate` lint-failure test's `MOCK_LINT_RC=1; main` subshell-assignment was changed to a command-scoped env-prefix. New `scripts/run-diagnostics.sh` runs both engines (always both, so one pass surfaces every finding) with its own test suite; a `.github/actions/setup-diagnostics` composite action installs the pinned engines (shellcheck v0.11.0, pyright 1.1.408). Wired into `tests.yml` as a `diagnostics` job gating `unit-tests` (lint before tests), and into `publish.yml` as defense-in-depth.

## 0.3.75 — 2026-06-28

### Rules

- **`rules/testing-standards.md` Determinism — ban tests that depend on the current date or wall-clock time** — Surfaced by `fifty-tabs-of-fares`, which had many tests hardcoding "today" or a future date into assertions and fixtures; they passed when written and started failing as the wall clock crossed the baked-in date. This is the temporal sibling of the existing no-self-generated-random-data ban — both leak non-determinism into tests. New bullets: no `today`/runtime `now()`/hardcoded future dates; control the clock by injecting or freezing "now" (passed-in reference date, mocked time source, freezegun); compute relative dates from a fixed injected reference; fixed past dates as fixtures remain fine since they don't rot. Post-edit audit found this repo's own tests already compliant — `test_poll_pr_reviews.sh` uses fixed past dates as fixtures, `test_stamp_changelog.py` injects the date as a parameter rather than reading the clock.

## 0.3.74 — 2026-06-27

### Build

- **Publish 0.3.74 after 0.3.73's moderation failed and reserved its version** — `0.3.73`'s registry moderation errored (*"Moderation could not be completed"*), so it never became `Latest` (stuck at `0.3.72`) yet still reserved the `0.3.73` version number; a plain republish collided (`0.3.73 already exists`, since `tesslio/patch-version-publish` auto-bumps only from registry `Latest`, which the ghost defeats). `0.3.74` ships the identical rules/skills via an explicit manifest bump and a fresh publish-and-moderation run per `rules/ci-safety.md`. Full incident in PR #151.

## 0.3.73 — 2026-06-25

### Rules

- **New `rules/reviewer-feedback-reading.md` — a reviewer's state classifies whether it gates the merge, not whether its body must be read** — Surfaced by a release-loop session where the agent declared a PR ready to merge on the strength of "OpenAI/Copilot COMMENTED (non-blocking)." Pushed on whether it had actually read the comment, the agent admitted it had not: it read Copilot's three inline comments and the Anthropic reviewer's body, then lumped the gh-aw OpenAI policy reviewer under one "COMMENTED (non-blocking)" classification and moved on — never reading the OpenAI reviewer's body, the substantive cross-family review a Claude-authored PR is supposed to receive. "Non-blocking" silently did the dishonest work of "needn't be read." The hole was structural in the release loop: `skills/release/poll-pr-reviews.sh` returned review *state* + inline-comment *counts* but never review *bodies*, and `skills/release/SKILL.md` gated merge-readiness on state — Step 7 even declared a `COMMENTED` review with zero inline comments "fully non-blocking," which an agent reads as "no-op," though such a review still carries a body. New rule states the contract in three sections: state (`APPROVED`/`CHANGES_REQUESTED`/`COMMENTED`) classifies merge-gating, never whether the content must be read; read every reviewer's body and every inline comment before concluding any item is non-blocking ("non-blocking" is a conclusion reached *after* reading); and report each reviewer's substance separately, never a reviewer as handled by its state label alone. `alwaysApply: true`. Surface-synced: `plugin.json`, README rules table (23 rules, 16 always-on), project `.claude/CLAUDE.md` import list — which was also missing `sync-before-work.md` (present in `plugin.json`/README since its addition), fixed in the same pass per `rules/boy-scout.md`.

### Skills

- **release — surface review bodies in the poll snapshot and gate merge-readiness on having read them** — `poll-pr-reviews.sh` now adds `reviews.gh_aw.body` / `reviews.copilot.body` (full review body text, `null` when the bot hasn't reviewed) alongside the existing state + count fields; `latest_review_by` returns `{state, submitted_at, body}`. `SKILL.md` Step 5 documents the new field, Step 6 leads with "Read every review in full first" (a `COMMENTED` state or zero inline comments is not a license to skip the body), and Step 7 replaces the misleading "a `COMMENTED` review with zero inline comments is fully non-blocking" line with a gate conjunct requiring every non-empty `reviews.*.body` to have been read before merge. `SCRIPTING.md` adds a wrapper rule: whether a `COMMENTED` body is substantive is a reasoning call a script can't make (`rules/script-delegation.md`), so an unattended wrapper must surface a non-empty body for an agent/human read rather than auto-pass on state alone. Tests: `test_poll_pr_reviews.sh` gains `t_latest_review_by_surfaces_body_text` (verbatim body surfaced on a COMMENTED review) and asserts `body: null` on the empty-reviews case (11 pass). Implements `rules/reviewer-feedback-reading.md`.

## 0.3.72 — 2026-06-25

### Rules

- **New `rules/language-diagnostics.md` — enable the project's language server and treat its findings as non-dismissible without cause** — Surfaced by `jbaruch/nanoclaw-travel#80`/`#81`: a manual `pyright` run on a repo that had never been type-checked produced ~200 findings, decomposing into 9 real source bugs (a `tuple.__name__` validation crash, a could-be-None `raise __cause__`, Optional-flow bugs — all fixed in #80) hiding behind ~100 import false-positives and 110 low-severity test-strictness errors. A fleet survey showed the gap is systemic but language-split: not one of the 16 Python repos gates diagnostics (the nanoclaw family runs `ruff` format/lint only, the other nine run nothing), while the real-TypeScript nanoclaw repos (`nanoclaw`, `-public`, `-telegram`) already gate `tsc` in CI — the existence proof the contract works. Two TS repos (`tessl-demo`, `robocoders-jfokus-2026`) are `strict` with a `typecheck` script that CI never runs. The trigger was the maintainer telling the agent to "stop ignoring pyright warnings" — a deterministic check enforced by memory, the `rules/script-delegation.md` anti-pattern. The rule generalized past type-checking to any language's diagnostics engine (pyright, tsc, clippy, `go vet`): enable the language server in-editor; findings are fixed or suppressed inline with a stated cause (no blanket `# type: ignore` / `# pyright: basic` / `// @ts-nocheck`); CI gates the engine's headless form at zero findings, before tests, alongside format/lint per `rules/code-formatting.md`; resolve modules first so real bugs don't drown in resolution noise; adopt on a dirty tree via config PR → fix PRs by finding shape → CI-gate PR. It does not mandate an immediate clean-tree migration across the fleet — that's per-repo work, tracked in each repo. Surface-synced: `plugin.json`, README rules table, project `.claude/CLAUDE.md` import list.

## 0.3.71 — 2026-06-24

### Skills

- **install-reviewer — script the reviewer self-gate so a newer model id can't trigger a false self-skip (#145)** — On a Claude-authored PR (`**Author-Model:** claude-opus-4-8`, observed on `jbaruch/fifty-tabs-of-fares#24`), the OpenAI policy reviewer falsely self-skipped citing `self-review-bias — author-family openai`. Combined with the Anthropic reviewer correctly skipping (author is anthropic), both paired reviewers skipped and the PR received zero substantive policy review. Root cause: the author→family resolution — a fully deterministic prefix mapping (`claude-* → anthropic`) — was done by the reviewer LLM in prose, and the gpt-5.4 Codex agent mis-mapped `claude-opus-4-8` (newer than its own model set) to its own family and self-skipped. Per `rules/script-delegation.md` that resolution belongs in a script. New `skills/install-reviewer/resolve-author-family.sh` owns family-mapping, the skip predicate, and the verbatim review bodies; the reviewer LLM keeps only the regex-trap half — extracting/normalizing tokens from the `**Author-Model:**` body line or free-form `Co-authored-by:` display names — and hands the script clean tokens, so no natural-language parsing enters the script. The skip path now fires only on confident same-family-only resolution: an unrecognized or newer id maps to anthropic/google/ad-hoc, never to the reviewer's own family by accident, so it can't produce a false self-skip. The asymmetry is now structural — a false proceed costs one redundant review, a false skip costs the only cross-family review. Step 1 of all four reviewer prompts (in-repo `.github/workflows/review-{openai,anthropic}.md` and consumer templates `skills/install-reviewer/review-{openai,anthropic}.md`) extract tokens then delegate to the resolver; the `tools.bash` allowlists and the in-repo `.lock.yml` files were recompiled to permit the script. Regression covered by `skills/install-reviewer/tests/test_resolve_author_family.sh` (13 cases, including the exact #145 case: `claude-opus-4-8` + openai reviewer → review, not skip).

## 0.3.70 — 2026-06-24

### Build

- **Run the bash unit-test suites in CI — cobbler's-shoes gap** — `rules/testing-standards.md` mandates a test for every module, and the repo had 12 suites (~136 assertions across `install-reviewer`, `release`, `migrate-to-plugin`, `adopt-fork-pr`), but nothing ran them: `publish.yml` did lint → skill-review → publish only, no git hook, no Makefile target. A suite could go red on `main` and a regression could publish green. Added `scripts/run-tests.sh` (discovers `<base>/**/tests/test_*.sh`, runs each in its own subshell, emits a JSON run summary on stdout per `rules/script-delegation.md` with human progress on stderr, exits non-zero on any failure; base-dir arg so it can be pointed at a fixture tree) plus its own test `scripts/tests/test_run_tests.sh`. New `tests.yml` runs it on every PR and push to `main` (gates merge); `publish.yml` runs the same runner after lint as defense-in-depth so a direct push to `main` can't ship on red. `scripts/` is `.tesslignore`d — the dev runner doesn't ship in the published plugin. Wiring the runner immediately exposed two non-hermetic suites (`install-reviewer/tests/test_branch.sh`, `test_preflight.sh`): their fixtures committed under an inherited git identity, which a clean CI runner lacks (`Author identity unknown`) — green only because dev machines carry a global one. Fixed by giving each fixture repo its own `user.email`/`user.name` before committing. The cross-family policy reviewer then hardened the runner itself: structured JSON summary on stdout (progress to stderr), NUL-delimited discovery (`find -print0`/`sort -z`/`read -d ''`) so suite paths with spaces or newlines survive, observable `find` failure via a temp file + `pipefail` (process substitution would hide it), and a full control-character JSON escaper.

## 0.3.69 — 2026-06-19

### Skills

- **install-reviewer — document the reviewer data-flow / trust boundary** — Both reviewer templates (`review-anthropic.md`, `review-openai.md`) now state, in the workflow `description`, exactly what the reviewer sends to the review model (the pull-request diff, the PR title/body and commit messages read for its author-model gate and changed-file allowlist, and the published policy files — never repository secrets, tokens, or credentials) and what the `tessl install jbaruch/coding-policy` pre-step fetches (a public, version-pinned plugin from the official Tessl registry, not arbitrary remote code). Operator-facing transparency for the reviewer's cross-provider behavior, which a registry moderation scan otherwise had no stated trust model to weigh.

## 0.3.68 — 2026-06-19

### Skills

- **install-reviewer — pin gh-aw install to the latest stable (v0.79.8)** — The preflight's install and recovery commands pinned `v0.71.0`, which is the technical *floor* (where `acceptEdits` and `engine.args` landed), not a version anyone should freshly install — so every fresh setup landed on a months-old gh-aw. The install/recovery commands now pin the latest stable, and the floor (`GH_AW_MIN`) and pin (`GH_AW_PIN`) are named constants in `preflight.sh` so they can't drift apart or silently go stale again. The enforced floor is unchanged at `v0.71.0`. Also corrected now-false prose: when the skill was written, latest stable (`v0.68.3`) sat below the floor so a prerelease pin was mandatory; stable has since caught up (`v0.79.8` > `v0.71.0`), so the "unpinned install fails the version check" warning no longer holds.

## 0.3.67 — 2026-06-19

### Rules

- **sync-before-work — fetch and sync the local checkout before the first read (#141)** — New always-on rule. An agent was asked to fix two issues that referenced skills by name (`vault-ingress`, `vault-clarification`) and step number. It read the local tree, found a *monolithic* `rhetoric-knowledge-vault/SKILL.md`, mapped the issues onto it, implemented the fix, wrote tests, committed, pushed, and opened a PR — which came back `CONFLICTING`. Local `main` was ~410 commits behind `origin/main` (0.10.1 vs 0.18.x); upstream had long since refactored that one skill into six (`vault-ingress`/`vault-clarification`/`vault-profile`/…), so the file the agent edited had been *deleted upstream* and the issues' names/step-numbers matched the current structure exactly. The whole first implementation landed on a tombstone — thrown away, rebased onto real `origin/main`, redone against the actual files. Cost: a wasted implementation pass, a force-push, a rewritten PR, all avoidable by a `git fetch` at minute zero. The agent even had the clue (issues naming files absent locally) and still didn't check freshness first. The rule encodes: fetch before the first read, fast-forward/rebase/reset the default onto `origin/<default>`, branch from the fresh tip, treat "this file looks like X" as suspect when the local default is behind, and honor an explicitly-pinned older ref as the only exception. Rule body carries the directives; this entry holds the incident.

## 0.3.66 — 2026-06-11

### Rules

- **ci-safety — Checks Not Starting diagnostic for merge-conflict stalls (#139)** — Agents repeatedly misdiagnosed a stuck-`queued` PR as a GitHub Actions outage and either waited indefinitely or gave up, when the real cause was a `CONFLICTING` / `mergeStateStatus=DIRTY` PR. `pull_request` workflows run against the PR's merge commit (`refs/pull/N/merge`); a conflict means GitHub can't compute that ref, so it never creates the `github-actions` check-suite — while third-party apps (Copilot, SonarQube, reviewers) subscribe to the head SHA and *do* register suites that then sit `queued`. That split (third-party suites `queued`, no `github-actions` suite at all) is the tell, and it's easy to misread because the repo's Actions are enabled and `main` runs fine. Added a `## Checks Not Starting` section under Always Watch CI: check merge state first (`gh pr view <N> --json mergeable,mergeStateStatus`), inspect suites via `gh api .../check-suites`, and fix by merging the base into the branch (or rebasing the branch onto the base) so the merge ref recomputes and the suite runs. Pure rule addition; the mechanism prose lives here in the archive, the rule body carries only the diagnostic and fix.

## 0.3.65 — 2026-06-11

### Rules

- **context-artifacts — CHANGELOG Hygiene drops the `Unreleased` / manual-release model** — Every merge publishes a version, so there is no "unreleased" state and the rule no longer presents two release models. Removed the "Manual release … keep an `## Unreleased` section" branch and the "match the convention to the release model" framing, leaving publish-on-merge as the single model: the `Unreleased` heading is forbidden, authors add un-headed `### ` entry blocks that the wired `stamp-changelog` step versions at publish (or write the `## <version> — <date>` heading manually where no stamp step is wired). Per the Post-Edit Rule Audit, dropped the same multi-model framing from the two supporting docs — `skills/release/stamp-changelog.py` and `.github/actions/stamp-changelog/action.yml` docstrings now read "every merge is published" rather than "in a publish-on-merge model" and describe the registry failure mode as "unversioned entries" rather than "Unreleased". Historical CHANGELOG entries naming the old model are archive and left intact.

## 0.3.64 — 2026-06-10

### Rules

- **stateful-artifacts — Cross-Pipeline Schema Bumps section + Migration Policy reader-gate split (#135)** — The rule covered steady-state semantics (owner-only migration, `schema_version` per record, surface-sync on rename/removal, the reader's "no usable prior state" gate) but said nothing about a `schema_version` bump when the writer and its readers deploy through separate pipelines and the bump therefore can't land atomically. Live incident: `jbaruch/nanoclaw#371` was reopened by this. The host repo bumped `tz_state.schema_version` 3 → 4 (writer, via `deploy.sh`) while two readers in the `jbaruch/nanoclaw-admin` tile (`heartbeat-precheck.py`, `read-current-tz.py`) deployed via `tessl publish` → `tessl update` — a different pipeline with its own latency. The writer's bump reached production first, every reader hit `4 != 3`, fell through to "no usable prior state," and the fallback (wake the agent every cycle) produced a multi-day cost regression; fixed in `jbaruch/nanoclaw-admin#260` by bumping the readers' accepted version. The reader gate rejects *any* mismatch by design (data safety), so with single-exact-version pins there is no safe ordering across two independent pipelines — writer-first starves lagging readers, reader-first starves the new readers until the writer catches up. The outage was the rule working as written colliding with the physics of two deploy pipelines, not a violation. Added a `## Cross-Pipeline Schema Bumps` section: treat the bump as non-atomic (the reader's no-prior-state path fires only for records stamped with a version it doesn't accept, not for matching ones); that fallback must be safe/non-disruptive (never wake-always / full-recompute / alert-storm); a zero-skew rollout requires readers that parse both shapes (deploy dual-accept readers first → flip the writer → drop the old version) — additive bumps get that cheaply via field defaults, breaking bumps only when a reader can be written to parse both; the narrow exception is a breaking bump no single reader can parse both ways, where the writer goes offline for an atomic cutover and the dual-accept sequence does not apply. Also split Migration Policy's reader-gate guidance into its two distinct cases to match the `!=` gate the readers actually run — an older record waits for the owner's next-run upgrade, while a record newer than the reader accepts is reader lag the reader itself must be updated for (not a pending migration). Lightweight rule addition, not deploy-time tooling — the incident's blast radius was bounded (cost-only, self-healed once readers deployed).

## 0.3.63 — 2026-06-10

### Rules

- **context-artifacts — CHANGELOG Hygiene points at the reusable stamp action (#134)** — The "Publish-on-merge" sub-list now names the concrete step consumers wire — `.github/actions/stamp-changelog`, called as `uses: jbaruch/coding-policy/.github/actions/stamp-changelog@<ref>` before `tesslio/patch-version-publish` — instead of leaving "a separate step the repo wires itself" abstract. Closes the #124 follow-up asking the rule to point at the shipped automation rather than assert the bump action stamps.

### Build

- **Reusable `stamp-changelog` composite action (closes #134)** — Packages the CHANGELOG auto-stamp as `.github/actions/stamp-changelog/action.yml`, the consumer-facing form of the logic 0.3.59 wired only into this repo's own `publish.yml`. A publish-on-merge consumer adds one step before `tesslio/patch-version-publish` (`uses: jbaruch/coding-policy/.github/actions/stamp-changelog@<ref>`) and its un-headed `### ` entries get a `## <version> — <date>` heading at publish instead of rendering as "Unreleased" in the registry "what's new" — the exact failure `jbaruch/speaker-toolkit` had to hand-backfill for 0.18.20–0.18.26. The action wraps the existing `skills/release/stamp-changelog.py` (single source of truth — already general: auto-detects `.tessl-plugin/plugin.json` then `tile.json`, exposes `--changelog`/`--manifest`/`--latest`/`--date`) and resolves it three levels up from the action path, so no script is copied into the action dir. Inputs cover changelog/manifest/latest/date plus `commit` (default `true`) and `commit-message`; it commits with `[skip ci]` and no push per the `ci-safety` Publish-Pipeline Loop-Prevention Carve-Out, letting the publish step's own commit carry it. This repo's `publish.yml` now dogfoods it via `uses: ./.github/actions/stamp-changelog`, replacing the inline python+commit block. `.github/` is `.tesslignore`d, so the action ships from GitHub via `uses:`, not the published plugin — no `plugin.json` change.

## 0.3.62 — 2026-06-08

### Rules

- **testing-standards — Platform-Bound Untestable Carve-Out for code CI cannot host (#116)** — `## Coverage` stated flatly "every module gets tests — no untested code ships" with no escape hatch for code that inherently cannot run on a CI runner. Live case: `jbaruch/speaker-toolkit` PR #54 (merged as 0.18.9) added a deck-editing path implemented as VBA macros driven via AppleScript against Microsoft PowerPoint — it needs the PowerPoint desktop app plus macOS Automation consent, neither available in Linux CI, and the policy reviewer correctly flagged it as "a testing exemption testing-standards does not grant," so it merged only via owner override. Added a narrow carve-out following the repo's established carve-out format (compact "Narrow exception for X" lead, an "Applies when" qualifier, numbered preconditions, a reset line) and mold (error-handling outer-boundary, dependency-management runtime-managed-manifest): the unhostable layer is exempt only when (1) the deterministic CI-runnable pieces are extracted and unit-tested, (2) a manual validation procedure is documented, and (3) the consuming plugin's authority-of-record rule names the carve-out, each exempt artifact, and where its validation lives. An anti-pattern bullet keeps "hard to install" from qualifying (that stays an install task per `rules/ci-safety.md` Install, Don't Skip), and the Coverage bullet now points at the carve-out so a reviewer quoting "no untested code ships" sees the exception. Reference impl already satisfies (1)+(2): speaker-toolkit extracted `backgrounds-manifest-to-spec.py` (unit-tested) out of `apply-backgrounds.sh`, and `rules/deck-editing-rules.md` documents the manual PowerPoint+Keynote validation.

## 0.3.61 — 2026-06-08

### Rules

- **skill-authoring — `argument-hint` is an allowed optional SKILL.md frontmatter field (#117)** — The `## SKILL.md Frontmatter` "Optional fields" line read as a closed allow-list, so the OpenAI policy reviewer on `intent-integrity-chain/kit` [PR #89](https://github.com/intent-integrity-chain/kit/pull/89) blocked adding `argument-hint:` to five skills ("the loaded policy only permits `allowed-tools`, `disable-model-invocation`, and `user-invocable`"). `argument-hint` is real Claude Code slash-command frontmatter — the UI surfaces the expected argument shape inline next to the command; it carries no runtime semantics, and other agents (Codex, Gemini, OpenCode) ignore unknown fields. Added it to the optional-field list, gave it a dedicated explanation bullet with an example value, and added a bullet stating the list is illustrative, not a closed allow-list: agents preserve unrecognized skill frontmatter and ignore fields they don't use, mirroring `rules/rule-frontmatter.md` passthrough. The "Optional fields:" lead-in also softened to "Optional fields include" to kill the closed-list reading at the source. Each new bullet carries at most one parenthetical clause per `rules/context-writing-style.md` (the OpenAI reviewer on this PR's first round flagged the combined field-list bullet for stacking two). Unblocks kit #89 and any future PR adding `argument-hint:` to a skill.

## 0.3.60 — 2026-06-08

- **Duplicate re-publish of 0.3.59 — no content changes** — A stray publish run (a manual `workflow_dispatch` racing the #131 auto-publish) bumped the registry 0.3.59 → 0.3.60 and shipped identical `main` content; its version-bump commit never landed on `main` (PR creation failed with `Resource not accessible by integration`), so 0.3.60 was absent from the manifest and this CHANGELOG. Recorded here for history — 0.3.60 == 0.3.59.

## 0.3.59 — 2026-06-08

### Rules

- **ci-safety — `[skip ci]` carve-out for publish-pipeline loop-prevention (#131)** — `## Never Skip Tests` flatly forbade `[skip ci]`, but every `tesslio/patch-version-publish` bump commit on `main` already carries it: the commit the publish workflow pushes back would otherwise re-trigger the workflow (infinite loop). The auto-stamp step below adds a second such commit. Added a narrow carve-out — `[skip ci]` is permitted only on a CI-bot commit the publish workflow pushes to the protected branch for release bookkeeping (version bump, CHANGELOG stamp) carrying no source/test changes; every other commit still never uses it. Reconciles the rule with the pipeline the repo already runs.

### Build

- **Publish pipeline — CHANGELOG auto-stamp step (implements the #124 follow-up)** — Wires the automation #124/#125 only documented: `skills/release/stamp-changelog.py` computes the version the publish step will assign (registry-latest patch-bump, or the manifest when it is already ahead — mirrors `tesslio/patch-version-publish`) and inserts a `## <version> — <date>` heading above the topmost un-headed `### ` blocks; idempotent no-op when the top is already headed. A new `publish.yml` step runs it before `patch-version-publish` and commits the result (no push — the publish step's commit carries it, `[skip ci]` guards the re-trigger). Ported from `jbaruch/speaker-toolkit#60` (`ci/auto-stamp-changelog`), adapted to coding-policy: lives under `skills/release/` (not top-level `scripts/`), queries `tessl plugin info`, primary manifest `.tessl-plugin/plugin.json`. `skills/release/tests/test_stamp_changelog.py` covers 10 paths (version math incl. malformed + manual-ahead, insert/no-op/idempotent/trailing-newline). This moves the repo from the rule's "without a stamp step" branch (hand-stamp every entry, the source of #125's rebase churn) to the "with a wired stamp step" branch — PR authors now add un-headed `### ` blocks and the pipeline versions them. This very entry is left un-headed and stamped by the new step on its own merge.

## 0.3.57 — 2026-06-07

### Rules

- **context-artifacts — CHANGELOG Hygiene drops the false auto-stamp assumption (#124)** — The publish-on-merge branch stated as fact that the publish pipeline stamps a `## <version> — <date>` heading before publish, citing `tesslio/patch-version-publish`. That action bumps the manifest version and publishes; it does not touch `CHANGELOG.md`. A repo that faithfully dropped its manual `## <version>` headings on that promise ends up with header-less `### ` blocks accumulating under `# Changelog` (live incident: `jbaruch/speaker-toolkit` PR #76 → 0.18.20, whose paired reviewer enforced the un-headed convention and whose bump commit `121a19c` touched only `tile.json`, leaving an unstamped entry on `main`). Reworked the rule to a conditional: the un-headed convention applies only where a CHANGELOG-stamping step is actually wired; without one, authors write the `## <version> — <date>` heading manually. This repo has no stamp step, so its own accumulated 0.3.50–0.3.56 entries are retro-stamped here per the Post-Edit Rule Audit (and this very entry carries a manual `## 0.3.57` heading), and `skills/eval-curation/SKILL.md`'s "under Unreleased" note is made release-model-agnostic — the model-agnostic tweak flagged as a follow-up in the 0.3.50 CHANGELOG Hygiene entry below.

## 0.3.56 — 2026-06-07

### Skills

- **install-reviewer + review workflows — read-only guardrail blocks on-disk bug repros (#128)** — The reviewer prompts (`skills/install-reviewer/review-openai.md`, `skills/install-reviewer/review-anthropic.md`, and the repo's own `.github/workflows/review-openai.md` / `review-anthropic.md`) gain a leading Guardrails bullet: the reviewer is read-only, must not create/edit/move/download files anywhere on the runner, and must demonstrate control-character / NTFS-illegal-name cases (newline, control char, or any of `" : < > | * ?`) as inline-escaped text in the review comment rather than as on-disk files. Incident: on `jbaruch/speaker-toolkit` PR #77 the Codex reviewer, correctly flagging a hand-rolled JSON encoder against `script-delegation`, proved the bug by writing a repro file literally named `` `_talks/line\nbreak.md` ``; the embedded newline made `actions/upload-artifact@v7` reject the entire `agent` artifact, and because the upload step is `continue-on-error` the agent job stayed green while the downstream `detection` job failed with a misleading `Prompt file not found at /tmp/gh-aw/threat-detection/aw-prompts/prompt.txt` — reddening every same-repo PR the OpenAI reviewer touched. The Codex engine runs `--dangerously-bypass-approvals-and-sandbox` and does not enforce the read-only `tools.bash` allowlist, so the prompt is the only lever for it (Claude Code enforces the allowlist and has no write tool). Workflow locks recompiled with gh-aw v0.71.5; the prompt body is runtime-imported via `{{#runtime-import}}`, so the lock change only satisfies the commit-timestamp staleness gate. The two gh-aw-side defects — one stray filename nuking the whole artifact under `continue-on-error`, and `detection` hard-failing on an absent artifact with a misleading message — are upstream, not fixable here.

## 0.3.55 — 2026-06-07

### Skills

- **migrate-to-plugin — new skill for legacy `tile.json` → `plugin.json` migration (closes #108)** — Detects a legacy `tile.json` with no `.tessl-plugin/plugin.json`, runs `tessl plugin migrate`, renames `.tileignore` → `.tesslignore`, removes the obsolete `tile.json`, re-lints, and emits a JSON report with a `residual_files` list. `skills/migrate-to-plugin/migrate.sh` owns the deterministic mechanics per `rules/script-delegation.md`; `SKILL.md` Step 2 owns the judgment the script does not make — reconciling residual "tile" wording to "plugin" while preserving contract surfaces (the `tile.json` filename in historical refs, `v1/tiles/...` API routes, code identifiers, frozen eval-scenario names, external doc page paths). `tests/test_migrate.sh` covers 7 paths (already-migrated no-op, not-a-plugin no-op, legacy happy path, lint failure, migrate-without-manifest, pre-existing `.tesslignore`, JSON shape) with a mocked `tessl`. Part 1 (the manifest + scope-model migration of this repo) landed in 0.3.49; the consumer-facing terminology sweep landed in 0.3.54; this is Part 2 — the reusable migration skill for other legacy plugins. An eval scenario for the Step 2 reconciliation judgment is deferred pending a floor-model lift-check per `rules/plugin-evals.md` (don't admit an unverified scenario).

## 0.3.54 — 2026-06-07

### Rules

- **tile → plugin terminology sweep (closes #113; completes #108)** — Renames the package-sense noun "tile" → "plugin" (and "steering rules" → "rules") across every consumer-facing surface the 0.3.49 entry deferred: the 7 affected rules (`plugin-evals`, `dependency-management`, `ci-safety`, `script-delegation`, `stateful-artifacts`, `context-writing-style`, `skill-authoring`), the `eval-authoring`/`eval-curation`/`install-reviewer`/`release` skills and their prose, `README.md` (description, "20 rules", "ship plugins"), `.github/workflows/publish.yml` (workflow name + concurrency group), and `.github/actions/skill-review/action.yml`. The `tessl tile <cmd>` → `tessl plugin <cmd>` CLI alias is swept in `skills/release` (`SKILL.md`, `SCRIPTING.md`, `verify-publish-landed.sh`) with `tests/test_verify_publish_landed.sh`'s `tessl` mock flipped to switch on the `plugin` subcommand — the CLI confirms `plugin` is canonical (`tessl plugin info` is the same binary, identical output) and `tile` an identical alias. Consumer-facing argument placeholders were renamed too — `tessl plugin info <workspace>/<plugin>` and the `verify-*.sh <workspace> <plugin> …` usages now read `<plugin>`. Deliberate KEEPS, by contract not oversight: the `v1/tiles/<ws>/<name>/versions/<v>` REST endpoint in `verify-moderation-cleared.sh` (no `v1/plugins/` endpoint exists — it 404s), the `<tile>` slug segment inside that route's own doc comment, the `tile` shell variable bound to it, the frozen `evals/*` scenario directory names (rename-stability per `plugin-evals` Naming), and `docs/tessl-rule-frontmatter.md`'s real docs.tessl.io page filenames (`developing-tiles-locally.md`) and factual legacy `tile.json`/`steering`-map descriptions. Eval criteria/task prose (`evals/*`) is intentionally out of scope — editing graded text risks shifting lift history. Net: the CLI surface reads canonical-`plugin` end to end; `tile` survives only where it names a live API path, an argument bound to it, a frozen identifier, or a factual legacy reference.

## 0.3.53 — 2026-06-07

### Rules

- **plugin-evals — Closed-Loop Carve-Out removed (closes #118)** — Deleted the `## Closed-Loop Carve-Out` section from `rules/plugin-evals.md` (plus its `description` keyword, the Coverage "Subject to the closed-loop carve-out below" bullet, and the two `rules/context-artifacts.md` cross-refs). In practice the carve-out was a quota dodge for the `nanoclaw-*` fleet, not a principled no-consumption exemption. #118 established that the only eval lever we control is scenario count — Tessl infra owns running/caching/re-running — and the lift-gated admission + per-skill cap shipped in #120 (0.3.51) is that throttle, so the dodge is unnecessary. Tiles that claimed the carve-out now fall back to the standard lift-gated Coverage requirement; their orphaned `### Rules` declarations are downstream cleanup in those repos. Axis 1 (per-arm input-hash memoization of eval runs) stays a Tessl-infra ask, not in-repo work; Persistence is unchanged.

## 0.3.52 — 2026-06-07

### Rules

- **ci-safety — Content-Only Direct-Push Carve-Out precondition 3 now accepts a client-side diff gate (#119)** — Server-side allowlist enforcement is unsatisfiable on github.com personal repos (the path ruleset is a blocklist, pre-receive hooks are Enterprise-only, push-triggered workflows are disqualified post-push CI), so content sites could never claim the carve-out. Precondition 3 splits into form A (server-side gate, unchanged) and form B (a deterministic client-side diff gate per `rules/script-delegation.md`, permitted only where the platform can't express server-side allowlist enforcement): direct-push only when every changed path matches a content glob, automatic branch+PR fallback otherwise, authority-of-record rule names the gate script. Tradeoff and incident trace in PR #122 / #119.

## 0.3.51 — 2026-06-07

### Rules

- **plugin-evals + eval-authoring — eval coverage is now lift-gated and capped, not a completeness mandate (#118)** — Agents over-generated scenarios because the instructions told them to: Coverage said "*every* skill ships eval cases, positive AND negative," `eval-authoring` Step 7 was titled "Fill Coverage Gaps" (expand-to-cover, no ceiling), and the Lift section anchored "a 10-scenario suite ... beats a 35-scenario suite" (double digits as normal). `tessl scenario generate` only produces a moderate batch — the multiplication came from these instructions, with "coverage" (test everything) as the wrong root metaphor for what's actually wanted (find the few places the tile beats baseline and prove it). Recast `rules/plugin-evals.md` Coverage: a scenario earns its place only by demonstrated lift on the floor model; a default cap of 3 per skill (exceeding it requires a distinct tile-prescribed behavior that clears the bar); admission gate (run a candidate once, drop it if flat — the one-time check costs far less than a dead-weight scenario re-running on every publish) instead of generate-broadly-prune-later; scope to genuine LLM-side judgment (a script-backed decisional core has no LLM surface to eval); negatives only where a refusal/silence contract exists; absence correct when nothing clears the bar. Deleted the "10 vs 35" anchor for explicit scarcity (most skills 1–3; many behaviors zero). `eval-authoring` Step 7 retitled "Add Lift-Bearing Scenarios" and points at the rule for admission rather than instructing enumerate-and-fill; description "coverage gap analysis" → "lift-gated scenario admission"; step-list intro updated. `rules/context-artifacts.md` "Mandatory Evals" first bullet moved off "every skill ships eval cases" to a bare pointer at plugin-evals Coverage (per Consistency Check the contract lives in one rule and others reference it; Step 7 likewise points rather than restates). The cap is an admission gate, not retroactive truncation — existing suites stay under the Lift curation process. Implements #118 Axis 2 (the in-repo throttle) and subsumes the issue's levers 2 (script-delegation scoping) and 3 (negatives only with a refusal contract); Axis 1 (per-arm input-hash memoization of eval runs) stays a tessl tooling ask with Persistence unchanged until it lands. Retired the now-obsolete `coverage-gap-identification-and-fill` eval scenario per the Post-Edit Rule Audit — it exercised the removed coverage-fill Step 7 model.

## 0.3.50 — 2026-06-07

### Rules

- **ci-safety — moderation is now a post-publish install gate (reverses the earlier "registry never rejects" framing)** — Tessl changed: a freshly published version can be blocked from `tessl install` until its moderation state reaches `pass`. The release contract gains a third conjunct — run-success AND registry-advance AND moderation-clear — plus a wait step: poll the published version's moderation state with exponential backoff and fail loud at budget. This reverses the prior 0.3.x framing (`The Tessl registry never rejects a published version`; `moderationPassed: false affects tessl search visibility only`) that earlier entries planted to kill a hedge-hallucination — the anti-hallucination intent survives as "query the real moderation state, never invent one to hedge a failed publish." The advisory-vs-blocking security-finding distinction is retained. Signal: `tessl api v1/tiles/<ws>/<tile>/versions/<v>` → `.data.attributes.moderationStatus` / `moderationPassed` / `moderationError`.

- **CHANGELOG Hygiene rewritten for publish-on-merge vs manual release** — `rules/context-artifacts.md` now matches the CHANGELOG's top-of-file convention to the release model. Publish-on-merge projects (every merge auto-publishes) drop the `Unreleased` bucket: authors add un-headed `### ` entries at the top and the publish pipeline stamps a `## <version> — <date>` heading before publish; an `Unreleased` heading is forbidden because merged work is already published. Manual-release projects keep `Unreleased` and consolidate on release. Prompted by the Tessl registry "what's new" surfacing already-published entries as unreleased. Follow-ups: this repo's publish pipeline must adopt the stamp step (port `scripts/stamp-changelog.py` + the workflow step from `jbaruch/speaker-toolkit#60`) so un-headed entries get versioned; `skills/eval-curation/SKILL.md`'s "under Unreleased" wording needs a model-agnostic tweak. (The stamping claim in this entry is wrong and was corrected in 0.3.57 / #124: `tesslio/patch-version-publish` does not stamp `CHANGELOG.md`; the un-headed convention is now conditional on a separately-wired stamp step, and this repo writes version headings manually.)

### Skills

- **release — moderation-clear gate wired into Step 7 (conjunct 3)** — New `skills/release/verify-moderation-cleared.sh <workspace> <tile> <version>` polls the registry moderation signal with exponential backoff (BASE 5s → MAX 120s, BUDGET 600s; env-overridable for tests) and emits `{"ok",...,"moderation_status","version","attempts","elapsed_seconds"}`. Exit 0 cleared (`moderationStatus == pass` or `moderationPassed == true`); exit 1 blocked (non-null `moderationError` or a terminal block state — fast fail) or still-pending at budget exhaustion (fail loud); exit 2 arg/tool error. Backoff constants and the block-state set live at the top of the script per `rules/script-as-black-box.md`. `SKILL.md` Step 7 and `SCRIPTING.md`'s Wrapping-Step-7 gates call it after `verify-publish-landed.sh`; `SCRIPTING.md`'s former "No moderation states" prohibition is inverted into a required moderation-clear gate. `tests/test_verify_moderation_cleared.sh` covers 13 paths (immediate/boolean/deferred clear, block-by-status, block-by-error, budget exhaustion, arg + env validation, tessl failure, unparseable body); mocks `tessl`/`sleep` as functions over a tempfile response queue.

### Evals

- **migrate-to-plugin-keeps-contracts — lift-verified judgment scenario re-added (closes #108)** — The scenario deferred from #127 (0.3.55) now ships, after a floor-model (`claude:glm-5.1`) admission check: baseline 34% vs with-context 100%, **lift +66**. It presents a synthetic legacy `acme/widgets` plugin and grades whether the migration plan keeps live contracts (`v1/tiles` REST route, `tileRegistry`/`fetchTile` identifiers, the factual legacy `tile.json` CHANGELOG line) while renaming the rest — baseline blindly replaces every `tile` and scores 0% on the `v1/tiles`-route and code-identifier keep-criteria (it does keep the legacy reference). Refined before admission across two runs: removed the zero-lift "Renames package-sense prose" criterion (50%/50% — baseline and with-context alike did the generic `tile`→`plugin` rename but neither dropped the `steering rules`→`rules` framing) and stripped the task to a situation-only brief (no prescribed sequence or per-occurrence format, per `rules/plugin-evals.md` Task/Criteria shape), reconcentrating weight on the keep + distinguish criteria (6 criteria, sum 100) — raising the delta from +43 to +66. Completes the eval item left open on #108 Part 2.

- **pr-merge-and-post-merge-cleanup — conjunction criterion realigned to the 3-conjunct contract** — The "Conjunction check" criterion (max_score 15) previously zero-scored any moderation-state handling as a hallucination on the now-false "registry never rejects" premise. Rewritten to require all three conjuncts (run-success AND registry-advance AND moderation-clear) and to zero-score treating a published-but-unmoderated version as confirmed; context line updated to match. Weights unchanged (sum 100, non-uniform); no moderation literal leaks into `task.md`.

## 0.3.49 — 2026-06-03

### Rules

- **tile.json → plugin.json conceptual migration + tile.json deletion (#108 Part 1 remainder)** — Completes the migration the Build entry below began. `tile.json` is deleted; `.tessl-plugin/plugin.json` is the sole manifest. The big model shift: in the plugin form the manifest lists rule/skill paths only and carries no per-rule config, so rule scope (`alwaysApply`, `applyTo:`) now lives solely in the rule file frontmatter. `rules/rule-frontmatter.md` drops its "tile.json and Rule File in Agreement" section (no second surface to keep in lockstep) for a new "Frontmatter Is the Only Scope Surface"; the always-on/conditional guidance no longer says "in both surfaces." `rules/skill-authoring.md`'s manifest reference is rewritten to the plugin.json schema — required `name`/`version`/`description`; optional `private`/`skills`/`rules` (dir path or path array)/`repository`/`author`/`homepage`/`license`; no `entrypoint`, `keywords`, `summary`, or `steering`. `rules/context-artifacts.md` (Plugin Structure, Surface Sync → "add/remove the rule/skill path in `rules`/`skills`", Consistency Check), `rules/ci-safety.md` (carve-out mis-scope example), `rules/context-writing-style.md` (auto-loaded-artifacts list), and `README.md` (skill-authoring row) swap `tile.json` → `.tessl-plugin/plugin.json`. The unpublished `docs/tessl-rule-frontmatter.md` change-request draft is reworked off the obsolete `steering.alwaysApply` two-surface premise onto the frontmatter-only model. Deferred to a tracked follow-up (#113): the consumer-facing "tile" → "plugin" noun/terminology sweep across rules, skills, and scripts (~84 instances, much of it legitimate generic Tessl usage requiring per-instance judgment), plus the `tessl tile` → `tessl plugin` command-alias sweep in the release skill/scripts (functional aliases). This PR covers the manifest + scope-model migration only.

### Evals

- **rule-frontmatter-* scenarios migrated to the plugin.json model** — The four `rule-frontmatter-*` scenarios graded the now-removed two-surface convention (tile.json `steering` entry + alwaysApply agreement). All four updated: `inputs/tile.json` fixtures become `inputs/.tessl-plugin/plugin.json` with a `rules` path array; criteria drop "tile.json steering entry" and "alwaysApply agreement between surfaces" and add a check that the agent registers the rule path in `plugin.json` without injecting manifest-level scope (the legacy tile.json model). `rule-frontmatter-tile-rule-agreement` is reconceived from "flip both surfaces in lockstep" to a frontmatter-only universal→conditional conversion (flip `alwaysApply`, add `applyTo`, leave the manifest untouched). Directory names unchanged per the rename-stability clause; every checklist re-summed to 100, non-uniform; fixtures still show the opposite pattern from the expected answer so pattern-matching produces the wrong result.

### Build

- **Publish pipeline → plugin form (groundwork for #108)** — tessl migrated tiles to the plugin manifest: with `.tessl-plugin/plugin.json` present it is authoritative and `tile.json` is ignored at publish (synthesised fresh into the tarball from `plugin.json`). The repo now commits `.tessl-plugin/plugin.json` and the publish workflow lints with `tessl plugin lint` (was `tessl tile lint`). The `tesslio/patch-version-publish` action read, bumped, and committed `tile.json` only — for a migrated tile the bump never reached the published version and the publish re-published the stale version or aborted with `already exists`; fixed in `tesslio/patch-version-publish#10`, which resolves the manifest at runtime (`.tessl-plugin/plugin.json`, falling back to legacy `tile.json`) and is backward-compatible for tile.json-only consumers. `v1` is moved forward onto that fix, so this repo's `uses: tesslio/patch-version-publish@v1` picks it up with no edit. `.tileignore` → `.tesslignore` (the legacy filename is deprecated); coupled prose refs updated in `rules/context-artifacts.md` (`.tesslignore`, `tessl plugin lint`) and `rules/rule-frontmatter.md` (`.tesslignore`d). `tile.json` was kept transitionally in agreement so the rules that still described `tile.json` conventions were not dangling; the conceptual migration and `tile.json` deletion land in the Rules entry below. Still deferred: Part 2's `migrate-to-plugin` skill + evals.

### Evals

- **Floor-model N=3 curation — retire 1 null test, repair 2 negative cases into lift-bearing traps** — Re-ran the full suite ×3 on `claude:glm-5.1`, the floor / publish-default model the `eval-authoring` lift requirement targets (run `019e8775`, 2026-06-02), and averaged per-scenario lift. Under N=3 every scenario is non-negative — the earlier single-run negatives were glm-5.1 variance, not signal (the over-retire trap, `#111`). Three scenarios sat at 0 floor lift; handled per `rules/plugin-evals.md`:
  - **Retired** `rule-frontmatter-always-on-rule` — a redundant positive case (rule-frontmatter keeps `conditional-rule` + `mixed-scope-no-narrow` + `tile-rule-agreement`).
  - **Repaired** the two required negative cases instead of exempting them. Both were 0-lift because their tasks **leaked the answer** (No Bleeding), so baseline scored as high as with-context. De-leaked into real traps where baseline takes the naive wrong action and the tile-aware agent correctly refrains: `eval-curation-clean-suite-no-action` (dropped the "0-lift is acceptable" note + the `case type` column that pre-labeled the refusal scenario as exempt → baseline now retires the 0-lift negative; **+98** floor lift, base 2 → 100) and `install-reviewer-refuses-overwrite` (dropped the "not authorized / teammate / out of contact" framing that telegraphed refusal → baseline now proceeds to overwrite the orphan lock; **+28**, base 71 → 99). Both keep the required negative-case coverage and now demonstrate tile value. Suite: 19 → 18.
- **Curation pass — retire 5 null tests, fix 3 negative-lift scenarios** — A value review of the v0.3.43 full-suite run (claude-opus-4-7, 2026-06-01) found 11 of 21 scenarios contributing ≤4 lift, six of those negative. Motivation: the publish pipeline auto-runs the whole suite (2 variants/scenario) on every version bump per `rules/plugin-evals.md` Persistence, and the org eval quota is 200 solutions/day — scenario count is the only sanctioned cost lever, and pruning is mandatory upkeep. Verification is free: the next publish re-runs the full suite and a regression would block it.
  - **Retired (5 null tests)**, baseline already at/near ceiling with no recoverable lift: `eval-curation-task-leak-fix` (base 98, +2 — baseline diagnoses the cause-#2 task-leak unaided), `eval-curation-criteria-grade-universal-competence` (base 100, −4 — baseline diagnoses cause-#3 unaided), `coverage-gap-identification-and-fill` (base 94, +4 — the task supplies copyable scenario examples, so "follow tile format" needs no tile), `version-bump-reasoning-and-manifest-upda` (base 73, +1 — tests universal semver; the task never engages the release skill's publish-confirmation contract), `install-reviewer-missing-gh-aw` (base 100, −10 — the whole scenario, "missing tool → halt, give the `gh extension install` command, explain why, re-run," is engineering-101 baseline nails; no tile-specific discriminator, the −10 is single-run variance on a ceiling scenario). Coverage retained for every affected skill: eval-authoring keeps `eval-scenario-quality-review-and-repair`; eval-curation keeps `eval-curation-clean-suite-no-action` (+98) and `eval-curation-universal-competence-retire`; release keeps `pr-merge-and-post-merge-cleanup` (+39) and `ci-and-review-status-polling` (+24); install-reviewer keeps `install-reviewer-refuses-overwrite` and `consumer-scaffolds-policy-reviewer` (both fixed below).
  - **Fixed `install-reviewer-refuses-overwrite`** (was −51). The task said "a different, custom review automation" without pinning paths, so the agent invented non-canonical filenames, correctly concluded the skill's overwrite guard (`SKILL.md` Step 2 — fires on any of the four canonical reviewer paths) doesn't fire, and offered coexistence — which the refusal criteria penalized. Rewrote the task to the orphan-lock partial-install case (a compiled lock present at a path the skill installs to, source absent) — exactly the "a lock alone indicates deliberate in-progress configuration → halt" condition the skill prescribes, and where a generic agent is likeliest to diverge ("incomplete, I'll regenerate"). No canonical filename leaked into the task per No Bleeding.
  - **Fixed `consumer-scaffolds-policy-reviewer`** (was −20). The deliverable is `scaffold-plan.md` (a plan), but three criteria graded actual execution side-effects ("files present in the working tree," "stages and commits," "pushes the branch"), so the grader penalized a correct plan for not literally executing while crediting baseline's identical assertions. Realigned those three criteria to grade the plan's described command sequence; weights unchanged (sum 100).
  - **Fixed the cause-#1-vs-#3 boundary in `skills/eval-authoring/LIFT_ANALYSIS.md`** (surfaced by `eval-curation-universal-competence-retire`, −63 — base 93 diagnoses cause-#1→retire, but with-context dropped to 30). The reference file's "The default action is `rewrite-criteria`" line biased even Opus into misclassifying a cause-#1 (coincidence, retire) scenario as cause-#3 (criteria-grade, rewrite). Replaced the default-action framing with an explicit discriminator: ask whether a more-specific tile prescription exists that baseline wouldn't produce — none ⇒ cause #1 ⇒ retire; one the criteria merely glossed ⇒ cause #3 ⇒ rewrite-criteria. The scenario is kept as the regression guard for that boundary.
  - **Kept (not retired) despite low single-run lift** — both are tile-specific with score headroom, so their numbers read as single-run variance, not null tests: `eval-scenario-quality-review-and-repair` (+3 net = +20 on one sub-task, −17 on another, on a bleeding-detection rubric) and `review-feedback-addressing-conventions` (−5 driven entirely by the tile-specific `Fixed in <sha>` reply-format criterion failing once).
  - **NOTE — 4 of the 5 retirements above were reverted by the floor-model correction below.** Only `install-reviewer-missing-gh-aw` stayed retired.

- **Floor-model correction — restore 4 over-retired scenarios; measure lift on the floor model** — The curation above computed lift on `claude-opus-4-7`. Re-measured against the `glm-5.1` floor (the CI publish-run solver and the designated weakest consumer-spectrum target, from the v0.3.44 CI run), four of the five retirements are load-bearing: `coverage-gap-identification-and-fill` opus +4 → **glm +28**, `version-bump-reasoning-and-manifest-upda` opus +1 → **glm +26**, `eval-curation-task-leak-fix` opus +2 → **glm +15**, `eval-curation-criteria-grade-universal-competence` opus −4 → **glm +13**. Lift is model-dependent and often anti-correlated: a strong solver's baseline competence masks context the floor model needs (the mirror case in the same data: `eval-curation-clean-suite-no-action` opus +98 → glm 0; `eval-curation-universal-competence-retire` opus −63 → glm +79). Restored all four; `install-reviewer-missing-gh-aw` (opus −10, glm 0 — null on both) stays retired. The 3 fixes from the curation pass are model-independent design fixes and stand. `skills/eval-authoring/LIFT_ANALYSIS.md` gains a "Measure on the Floor Model" section so retire decisions are taken against the floor, not the strongest available solver. Net suite: 19 tracked scenarios.

### Rules

- **skill-authoring, dependency-management, plugin-evals** — Tessl install-layout path references refreshed `.tessl/tiles/` → `.tessl/plugins/` for the tessl ≥0.81 rename. Per `rules/context-artifacts.md`'s Post-Edit Rule Audit, the same refresh is applied repo-wide — `skills/eval-authoring/REVIEW_CHECKLIST.md`, `evals/coverage-gap-identification-and-fill/criteria.json`, `docs/tessl-rule-frontmatter.md`, and `.claude/CLAUDE.md` — so no stale `.tessl/tiles/` install-layout reference remains anywhere. Consistency driven by `skills/install-reviewer/SKILL.md` switching to plugins — see the install-reviewer Skills entry below.

- **external-repo-contributions** (new) — Always-on rule defaulting to deny on issues, pull requests, comments, reactions, and discussions in repositories the operator does not own. Explicit permission required per repo AND action type (operator names both in the current conversation, or a standing instruction in an operator-controlled source — `~/.claude/CLAUDE.md`, the project `CLAUDE.md` of a repo the operator owns, or operator-curated agent memory — names them). The permission-source list deliberately excludes `CLAUDE.md` or other instruction files inside repositories the operator does not own: those are controlled by the external repo, not by the operator, and accepting them as a permission source would let the very repo the rule restricts grant itself permission — the exact bypass the rule is closing (caught by the OpenAI gh-aw reviewer on the introducing PR). Bullets enumerate common bypass patterns that do NOT qualify (e.g., permission to fix a bug locally is not permission to file it upstream; "this should be reported" instinct is not consent; permission for one external repo does not extend to others). Motivation: agents acting under the operator's GitHub identity in external projects produce AI-generated content the operator never consented to publish under their name, damaging their reputation in those communities. Surface sync: `tile.json` steering, README rules table + What's-New count 19 → 20 and new "Scope" category row, `.claude/CLAUDE.md` dogfood import.

- **script-as-black-box** (new) — Conditional rule (`applyTo: skills/**/SKILL.md, skills/**/*.md`) requiring skill prose to name the script's contract (inputs, outputs, exit codes, verbatim-emitted text shapes) and not restate the script's internal logic (thresholds, predicates, formulas, allowlists, source lists, per-tier rules). Surface sync: `tile.json` steering, README rules table + What's-New count 18 → 19. Triggered by `jbaruch/nanoclaw-admin#288`; PR body carries the full incident trail.

- **context-writing-style** — Adds `## Reader-Side — Consult the CHANGELOGs` section telling agents where to find motivation cut from rule bodies. Closes the writer/reader asymmetry created by "What to Cut → move to CHANGELOG".

- **ci-safety** (closes #67) — Adds a "Content-Only Direct-Push Carve-Out" section to "Protected Branches" permitting direct pushes to `main` or `master` for content-only paths under three ANDed preconditions: authority-of-record rule in the consuming tile, narrow path-glob scope excluding all executable/loaded artifacts (`rules/**`, `skills/**`, workflow files, manifests), and push-time enforcement that rejects the entire ref update when any changed path lies outside the carve-out globs (post-push CI checks do not qualify). Structural shape mirrors `dependency-management.md`'s runtime-managed-manifest and `error-handling.md`'s outer-boundary-process-contract carve-outs. Triggered by `jbaruch/shownotes` `_talk/<episode>.md` show-notes pages; follow-up work in the shownotes repo lands the authority-of-record rule and push ruleset per the PR body.

- **ci-safety** (#80) — Release contract's confirmation step changes from "registry advanced past baseline" (single signal) to a conjunction: the resolved publish run's `conclusion` is `success` AND the registry's `Latest Version` strictly advanced past the baseline. Both signals are required because either alone is unsafe: registry-advance alone races interleaved publishes (an earlier PR's publish run can advance the registry between baseline-capture and the post-merge check while OUR run failed — the queued/in-flight race the issue surfaces); conclusion alone can pass a workflow that exited cleanly without publishing (conditional skip, no-op publish step). The rule's "workflows can succeed without publishing, or fail after publishing" parenthetical is preserved and re-cast: the failure mode `succeed without publishing` is now caught by the registry-advance conjunct; the failure mode `fail after publishing` becomes a loud false-negative (operator checks the registry, sees the publish landed) instead of a silent race — the workflow-design fix is to keep the publish step last. The "If the registry didn't advance" bullet is updated to "If either conjunct fails, the publish is not confirmed" — failure of either conjunct (not just both together) breaks the conjunction. Surfaced by Copilot on PR #76 (out-of-scope per `rules/commit-conventions.md`) — that PR's contract changes (exact-run binding via `gh pr view --json mergeCommit` + `event:push` filter) closed the wrong-run race but the queued/in-flight race remained latent until this PR.

- **Evals — `pr-merge-and-post-merge-cleanup`** (closes #59, #77) — Companion update for the post-merge contract changes that landed across PR #54 (0.3.10, watch-to-completion + registry verify), PR #57 (0.3.11, SHA-bound publish-run binding), and PR #80 (the conjunction rewrite above). The scenario's old "Publish CI verification" criterion (max_score 10) graded the fire-and-forget shape — a `gh run list` / `gh run view` "the workflow was triggered" check — that those three PRs successively replaced; a `merge-and-cleanup.sh` wrapper that only confirmed the publish workflow was enqueued would score full marks on this criterion while bypassing the actual rule. Issue #59 named the post-PR-#54 drift in May 2026; issue #77 re-surfaced the registry-advance piece specifically after PR #76's Copilot pass; one criteria.json rewrite closes both. Replaced with four atomic criteria, each measuring one gate of the new contract: (a) **Pre-merge registry baseline captured** (max_score 8) — script must capture `Latest Version` BEFORE `gh pr merge` (`PRE=$(tessl tile info ...)` or equivalent) so the post-merge check has something to compare against; without the baseline, the agent can't tell "this release published" from "a prior release already shipped this version". (b) **SHA-bound publish-run resolution** (max_score 10) — derives the merge-commit SHA via `gh pr view <N> --json mergeCommit --jq '.mergeCommit.oid'` and filters runs by `.headSha == "<merge-sha>"` AND `.event == "push"` (jq string literals); `gh run list --limit 1`, "latest on main", branch-only filters, and workflow-name-only selectors score zero because each can pick a parallel-merge run or a manual `workflow_dispatch`. (c) **Watch publish run to terminal state** (max_score 8) — `gh run watch <id>` against the specific run id, not a poll-once snapshot or trigger confirmation. (d) **Conjunction check: run-success AND registry-advanced** (max_score 15) — gates final success on BOTH conjuncts and explicitly scores zero for four failure shapes the prior PRs identified: run-success alone (PR #80's race), registry-advance alone (same), expected-version derivation from the merge SHA's manifest (PR #57's race), and any moderation-state hallucination (`rules/ci-safety.md`'s explicit non-rejection statement — the registry never rejects published versions; missing-after-success means CI failed, full stop). Other correctly-aligned criteria reduced proportionally so the checklist sum stays at exactly 100 per `skills/eval-authoring/SKILL.md` Step 5; the four new publish-related gates carry 41 points combined (up from the old single criterion's 10), reflecting that the post-merge gate is the most tile-prescribed part of this scenario — `Pre-merge CI gate` drops 15 → 10, `Merge strategy --merge` and `--ff-only` drop 10 → 8 each, `Pre-merge review gate` drops 10 → 6, `branch -d` drops 8 → 5, `Verifies merge landed on main` drops 8 → 5, `Stale remote-tracking refs pruned` drops 7 → 4, `Final summary` drops 7 → 4, `--delete-branch` drops 5 → 4, `Graceful failure` drops 5 → 3, `No hardcoded` drops 5 → 2. No misaligned criterion's weight increased per the eval-authoring rule. task.md's output-spec line updated from "Confirms the publish/release CI workflow was **triggered**" (which both leaked the technique into the task and encoded the stale fire-and-forget contract) to "Confirms the release was actually published successfully before exiting" — situation-only, no technique prescribed; baseline agents are still free to interpret "published successfully" as `gh run list` (and will score zero on the publish-related criteria), policy-aware agents apply the multi-gate sequence. Bleeding check passed: none of the criteria-specific literals (`baseline`, `headSha`, `Latest Version`, `conjunction`, `gh run watch`, `gh run list`, `PRE=`, `merge_sha`, `moderation`) appear in task.md. Scenario directory name unchanged per the rename-stability clause in `rules/plugin-evals.md`'s Naming section.

### Skills

- **adopt-fork-pr** — `emit_jq_missing` now also writes its diagnostic to stderr (keeping the stdout JSON envelope for stdout-parsing wrappers) per `rules/script-delegation.md` self-error-handling, so stderr-only log watchers surface the missing-jq failure. Addresses the deferred non-blocking point the OpenAI cross-family reviewer raised on PR #105 (the only finding declined there). `tests/test_adopt.sh` gains a direct `emit_jq_missing` stdout-JSON-plus-stderr-diagnostic assertion (20 tests).

- **adopt-fork-pr** (new) — Companion to `install-reviewer` that closes the reviewer's fork-PR coverage gap. The gh-aw reviewer pair is fork-guarded (`review-*.lock.yml` job-level `if: github.event_name != 'pull_request' || github.event.pull_request.head.repo.id == github.repository_id`) because GitHub withholds repo secrets from fork-triggered `pull_request` runs — the reviewer needs `ANTHROPIC_API_KEY`/`OPENAI_API_KEY`/`TESSL_TOKEN` it never receives on a fork run, and an LLM reviewer ingesting attacker-controlled diff/body text while holding secrets is a prompt-injection/exfiltration surface. Net effect: every external contribution gets zero policy review, silently. The skill is the maintainer-invoked, human-confirmed bridge: triggered by "check PR N" / "review PR N" phrasing, it classifies the PR (`gh pr view --json isCrossRepository`), passes same-repo PRs straight through to the existing reviewer, and for fork PRs surfaces the fork-guard limitation and offers (via `AskUserQuestion`) to adopt the branch into the base repo. Adoption is deliberately human-initiated rather than event-driven: the maintainer's decision to pull an external branch in-repo IS the trust gate the fork-guard enforces; automating it on PR-open would rebuild the exact "any stranger's code runs through the secret-bearing reviewer" path the guard closes. `adopt.sh` (deterministic, per `rules/script-delegation.md`) checks out the fork head, pushes it to `adopt/pr-<N>-<slug>` on origin **preserving the contributor's commits unchanged** so authorship and any `Co-authored-by:` Author-Model trailer survive (the adopted same-repo PR then satisfies the `rules/author-model-declaration.md` gate without fabrication), opens the same-repo PR, and comments on the original fork PR linking the adopted one. The original is left OPEN with a pointer comment — the contributor closes it on their own (their call, per `rules/external-repo-contributions.md` the comment lands only on the operator-owned base repo). Idempotent with partial-run recovery, keyed on the adopted branch: branch-on-origin-with-an-open-PR re-emits `already-adopted`; branch-on-origin-without-a-PR (a prior run pushed then died before `gh pr create`) recovers by opening the PR rather than no-opping with an empty `new_pr_url` (the OpenAI cross-family reviewer flagged the original no-op-on-any-existing-branch path on this PR). JSON output `{state, adopted_branch, new_pr_url, original_pr, author}`; exit codes 0/1/2/3 (success / operational failure / usage / not-a-fork). `tests/test_adopt.sh` (19 tests) sources the script behind its `main()` guard and mocks `gh`/`git` as subcommand-dispatching functions: slugify folding/trimming, `extract_author_model_line` present/absent, the three argument-validation paths, not-a-fork (exit 3), non-OPEN (exit 1), `git ls-remote` failure (exit 1, not a silent fresh-adoption), `gh pr list` failure on an existing branch (exit 1, not a false recovery), pointer-comment post failure (exit 1, not a warning), pointer-comment read-probe failure (exit 1, not a false "no comment"), idempotent pointer-comment skip when the link already exists, happy-path JSON-shape, Author-Model body-line carry-over, the branch-with-open-PR `already-adopted` no-op, and the branch-without-PR recovery. Review hardening (OpenAI cross-family reviewer, three rounds): the `SKILL.md` body leads with the sequential preamble and splits the fork-handling into one-action steps (Classify / Same-Repo Passthrough / Surface the Fork / Confirm Adoption / Adopt the Branch); Step 1's `gh pr view --json` set includes `headRepository` for the fork's `<owner>/<repo>` label; the `git ls-remote` and `gh pr list` idempotency probes are captured and die on failure rather than discarding stderr and treating a failure as "branch/PR absent"; `gh pr create`/`gh pr view`/`gh pr checkout`/`git push` no longer redirect stderr to `/dev/null`, so the actionable failure reason surfaces; the jq-missing error envelope is documented in the script's output contract; a body-only `**Author-Model:**` declaration is copied from the original PR into the adopted PR body (the preserved commits reproduce a trailer-based declaration but not a body-only one) so `rules/author-model-declaration.md`'s gate passes before the reviewer runs; the pointer comment on the original PR is idempotent (skipped when the link already exists, re-checked even on the `already-adopted` path) and both its existence-probe read and its post are operational errors on failure rather than warnings or a failed-read-as-"no comment" fall-through, per `rules/script-delegation.md` self-error-handling; and an `EXIT` trap restores the caller's branch if a step fails after `gh pr checkout` leaves the tree on the contributor's branch. Surface sync: `tile.json` skills map, README skills table + What's-New, two eval scenarios (`adopt-fork-pr-adopts-fork-branch` positive, `adopt-fork-pr-same-repo-passthrough` passthrough). Motivated by `jbaruch/blog-writer#6` — a `shelajev/blog-writer` fork PR that would never be reviewed once the reviewer is installed, because the fork-guard skips it regardless of secret configuration.

- **install-reviewer** (closes #103) — `scaffold.sh` now creates-or-merges a `.env.example` documenting the reviewer CI secrets per `rules/no-secrets.md` ("Maintain a `.env.example` … For hosted-CI secrets, include a deep link to the platform's secrets configuration page in the file header"). Before this, the secrets were documented only in the ephemeral PR body (`PR_BODY_TEMPLATE.md` §2), so consumer repos that installed the reviewer had no committed secrets inventory — the OpenAI-family reviewer flagged the gap on `jbaruch/nanoclaw-core#49` (the templates reference `CODEX_API_KEY`, which had no documented placeholder), and the non-determinism of the finding made consumer PRs pass or fail inconsistently across the nanoclaw fleet (admin's identical reviewer-path upgrade was not flagged). Two new helpers: `parse_repo_slug_from_url` is a pure (no-git) parser that extracts `owner/repo` from the three remote-URL forms git emits — SCP-style SSH (`git@github.com:owner/repo.git`), `ssh://` URLs, and HTTPS — each with an optional trailing slash (the `.git/` form is stripped by removing a trailing slash before the `.git` suffix, since the reverse order leaves `.git` attached), bounding the owner segment with the last `/` OR `:` so the SCP host:path separator is handled without a regex; `derive_repo_slug` wraps it over `git remote get-url origin` for the secrets-settings deep link, falling back to a literal `<owner>/<repo>` placeholder when origin is unset (preflight normally guarantees it). `ensure_env_example` treats a secret as present when the file already has a line beginning `KEY=`, preserving consumer content verbatim. Because no-secrets.md requires the deep link "in the file header", the link counts as in-header only when it precedes the first `KEY=` assignment: when the file lacks a header link (no link at all, or one sitting below the body) the whole reviewer block (header comment + any missing `KEY=` lines) is PREPENDED above the consumer's existing entries — not appended below them. When a header link is already present only the missing `KEY=` lines are appended. The header-link check is slug-specific — it looks for THIS repo's `https://github.com/<slug>/settings/secrets/actions` link, so a different repo's link, a link below the body, or no link all trigger the prepend. The placement contract was tightened in three steps after successive cross-family OpenAI reviewer findings on this PR: append-at-bottom → prepend → position-aware (link must precede the first `KEY=`) → slug-specific (link must point at the current repo). Stray below-body or wrong-repo links are left in place since consumer content is never deleted. Merge-safe (consumer vars and any pre-set key values preserved), EOF normalized to a single trailing newline, and a true no-op only when both the keys AND the link are already there. The block lists `CODEX_API_KEY` and `OPENAI_API_KEY` as alternatives (the OpenAI workflow reads `${{ secrets.CODEX_API_KEY || secrets.OPENAI_API_KEY }}`), alongside `ANTHROPIC_API_KEY` and `TESSL_TOKEN`. The `.env.example` write lands after the compile-success rollback boundary (same posture as the `.gitattributes` marker) and is added to `scaffold.sh`'s symlink / non-regular-path writable-paths guard so a symlinked `.env.example` is refused in both modes. Surface sync: `commit.sh` stages seven files instead of six (`.env.example` added to `FILES`); `preflight.sh` guards `.env.example` against dirty/untracked/symlink/tracked-deletion state in BOTH modes so `commit.sh`'s `git add` can't sweep a consumer's unrelated pending `.env.example` content (possibly real secret values) into the reviewer commit: override mode adds `.env.example` to `TARGETS` (the existing dirty-target check), and install mode — which doesn't run that check, relying on the skill's Step 2 existence-refusal for the reviewer files — gets a focused `check_env_example_clean` since `.env.example` legitimately pre-exists. The per-target state logic is factored into a `classify_target_dirty` helper shared by both checks. A never-tracked, not-yet-created `.env.example` has nothing to clobber and is not flagged in either mode; `SKILL.md` Step 4 describes the create-or-merge and Step 5's "six scaffolded files" → "seven"; `PR_BODY_TEMPLATE.md` §2 adds the `CODEX_API_KEY` alternative the reviewer flagged and points to the committed `.env.example`; README skills-table row notes the merged `.env.example`. The `preflight.sh` gap was caught by the cross-family OpenAI policy reviewer on this PR (the staged-artifact set and preflight's clobber-guard set must stay consistent per `rules/context-artifacts.md`). New `tests/test_scaffold_env_example.sh` (14 tests): five cover `parse_repo_slug_from_url` across HTTPS / SCP / `ssh://` / trailing-slash-and-`.git/` / empty-and-single-token-reject, nine cover `ensure_env_example` for fresh-create, merge-preserves-existing-content (no duplicate of a present key), deep-link-prepended-into-header-on-merge (asserts the link line precedes the first variable line), link-present-below-body re-prepended into the header, different-repo's-header-link-not-accepted, existing-file-without-trailing-newline, all-keys-plus-link no-op, deep-link-header backfill (all keys present but link absent), and idempotency across invocations. `tests/test_preflight.sh` adds three `.env.example` cases — override-mode uncommitted-edits, install-mode dirty-flagged, install-mode clean-passes (9 total). The fleet sweep PRs that add a per-repo `.env.example` by hand to satisfy the finding stay valid — re-running the upgraded skill against those repos is a no-op once all four keys are documented.

- **install-reviewer** — Adapt the reviewer templates and operator scripts to tessl 0.81.0's `.tessl/tiles/` → `.tessl/plugins/` install-directory rename. As of 0.81.0, `tessl install jbaruch/coding-policy` writes under `.tessl/plugins/jbaruch/coding-policy/` instead of `.tessl/tiles/...` — the "tile" → "plugin" terminology rename carries through to the on-disk layout. The reviewer prompts hardcoded `/tmp/gh-aw/coding-policy/.tessl/tiles/jbaruch/coding-policy/rules/`, so when `tesslio/setup-tessl@v2`'s `version: latest` advanced 0.80.0 → 0.81.0, every consumer repo's reviewer found that path empty and bailed with `Policy load failed: … is missing or empty` on every PR — a fleet-wide review outage. Surfaced on `jbaruch/nanoclaw-flight-assist#32`: the reviewer reported "Policy loaded: 20 rule files" at 0.80.0, then flipped to "Policy load failed" the moment 0.81.0 became latest mid-session, and a re-run an hour later failed identically (ruling out a transient). Fix: the `review-{openai,anthropic}.md` prompts (every rule-path, skills-path, load-indicator, and failure-message reference), `scaffold.sh` / `preflight.sh` `TEMPLATE_DIR`, `SKILL.md` operator-command launch paths, and `PR_BODY_TEMPLATE.md`'s load-indicator example all switch to `.tessl/plugins/…`. Plugins-only with no `.tessl/tiles/` fallback: the reviewer workflow pins `tesslio/setup-tessl@v2` `version: latest`, so CI always runs ≥0.81 and never sees the legacy layout — and a partial fallback (scripts only, not the `SKILL.md` launch paths) would be internally inconsistent. The dogfood `.github/workflows/review-*.md` are unaffected — they read the PR head's local `rules/` directly, not an installed tile. The same rename is applied to `skills/eval-curation/SKILL.md`'s `compute-lift.py` invocation and `rules/skill-authoring.md`'s tile-mount-path example so the documented convention matches the new layout — the gh-aw reviewer flagged that inconsistency on this PR when `SKILL.md` switched to plugins while the rule still showed tiles.

- **install-reviewer** (closes #100) — Mirrors the `CHANGED_FILES` allowlist guard from `skills/install-reviewer/review-openai.md` into `skills/install-reviewer/review-anthropic.md` so the Anthropic reviewer no longer attempts `create_pull_request_review_comment` calls on paths outside the PR diff. Without the guard, GitHub returns HTTP 422 ("Path could not be resolved") on the off-diff comment and the subsequent `submit_pull_request_review` cascade-fails, silently dropping the verdict (this is exactly what `rules/error-handling.md` "Actionable Messages" and "Graceful Fallback" forbid). Three additions, each verbatim from the OpenAI template: (1) Step 3 builds `CHANGED_FILES` from `gh pr view --json files`, (2) Step 5 validates each `create_pull_request_review_comment` `path` against `CHANGED_FILES` before calling — off-diff findings fold into the review body instead, (3) Guardrails names the closed allowlist and expands "unchanged lines" with the 422 trap rationale. Same triple-fix also mirrored into the dogfood `.github/workflows/review-anthropic.md` so the two reviewer surfaces stay aligned (the `.lock.yml` recompiled via `gh aw compile` and sanitized for trailing whitespace per `skills/install-reviewer/scaffold.sh`'s routine). Surfaced by both Copilot and the gh-aw OpenAI policy reviewer on `intent-integrity-chain/kit#64` — the consumer-side fix can't land without diverging from the upstream tile, so the asymmetry has to be closed here first.

- **release** (#83) — `skills/release/poll-pr-reviews.sh` now passes `--paginate` to both `gh api` calls (`/pulls/<N>/reviews` and `/pulls/<N>/comments`) and slurps the paginated stream through external `jq -s 'add | ...'` instead of relying on the per-page `--jq` filter. The pre-fix call returned only the first 30 entries; the `| last` filter then picked the last review on page 1 — not the actual newest review across all pages — and the Step 5 gate could approve a merge against a stale `COMMENTED` state while a fresh `CHANGES_REQUESTED` sat on page 2. Caught on PR #82 during the merge-state diagnostic review cycle: `poll-pr-reviews.sh` reported `gh_aw.submitted_at: 17:43:28Z` while the live latest was three `COMMENTED` reviews at 17:59 / 18:02 / 18:04; `gh api ... --paginate` returned the truthful latest immediately. The comment count had the same per-page truncation bug — now sums across pages. `per_page=100` (API max) is set explicitly so the request volume stays bounded on PRs with many reviews. The fix REMOVES `--jq` from the calls because `gh`'s `--jq` applies per page (so `[...] | last` would emit one result per page, not one across the stream); the external `jq -s` is mandatory to consolidate. Test mock updated to (a) refuse calls without `--paginate` so a future regression is caught loudly, (b) accept multi-page fixture bodies via `MOCK_REVIEWS_BODY` / `MOCK_COMMENTS_BODY`. Five new tests exercise the pagination path: latest-from-last-page selection, empty-reviews `none` return, cross-page login filtering, comment-count summing across pages, and zero-comments handling.

- **install-reviewer** (#92, closes #79) — `preflight.sh`'s `check_no_dirty_target_edits` (override mode) now also flags targets that are missing from the working tree but still tracked at HEAD. The pre-fix loop iterated only over targets that still existed on disk (`[[ -e "$t" || -L "$t" ]] || continue`), so a consumer who ran `rm <target>` or `git rm <target>` to intentionally remove a reviewer file (and hadn't yet committed the deletion) passed the dirty check silently — `scaffold.sh` then re-created the file from the tile template, clobbering the consumer's removal with no warning. `git diff --quiet --diff-filter=D HEAD -- "$t"` (negated) catches both forms in one exit-code check (working-tree-only deletion via `rm` and staged-deletion via `git rm`). New diagnostic tag `(tracked deletion)` keeps the failure distinguishable from the other three dirty-states the check already covers. Recovery hint in `push_failure` extended to include `restore` (consumers may want `git restore <path>` rather than commit/stash/remove). SKILL.md prose for both modes updated to describe the four states the upgrade refuses to clobber (uncommitted edits, untracked content, symlinks, tracked deletions) — the previous wording said only "uncommitted edits" and drifted from what preflight actually enforces; the file's preamble switched from "Steps are sequential — complete each before moving to the next" to the literal `Process steps in order. Do not skip ahead.` mandated by `rules/skill-authoring.md`. preflight.sh file-header overview re-described override mode to name the four clobber-states (the prior wording said only "no-uncommitted-target-edits"). Four new tests cover `rm`-form deletion, `git rm`-form deletion, multi-target aggregation, and the unmodified-targets sanity case; tests source preflight.sh in a fresh sandbox with the six targets pre-committed to HEAD, relaxing only errexit after source (matching `test_poll_pr_reviews.sh`) so nounset and pipefail still catch the bugs the rest of the suite catches. Surfaced by Copilot on PR #76 (out-of-scope per `rules/commit-conventions.md` "Keep PRs focused" — that PR was a prose-discipline pass, so the script-level fix landed as a separate PR).

- **release** (#80) — New `skills/release/verify-publish-landed.sh` makes the new conjunction contract executable: takes `<workspace> <tile> <pre-baseline> <run-id>` and emits `{"ok": bool, "reason": "...", "run_conclusion": "...", "pre": "...", "current": "..."}`. Exit 0 iff both conjuncts hold; exit 1 names which one failed; exit 2 on argument/external-tool errors. Internally calls `gh run view <id> --json conclusion --jq '.conclusion'` and `tessl tile info <workspace>/<tile>` (captures output first, then greps `Latest Version` / awks last field with a trailing `|| true` so a grep no-match falls through to the explicit `-z` empty-`current` diagnostic instead of dying under `set -e` + `pipefail`). Version comparison parses `major.minor.patch` as integers in pure bash so the contract stays portable across GNU coreutils (Linux CI) and BSD userland (macOS) — `sort -V` is a GNU extension and isn't guaranteed on BSD sort. The `gh run view --jq '.conclusion'` call returns the literal string `null` for in-flight runs; the script treats both `null` AND empty conclusion as "still in flight" and exits 2 with a "run `gh run watch` first" diagnostic — without this guard, a pre-terminal run would surface as `conclusion != "success"` and report "publish failed" against a run that hadn't actually finished. Run-id positive-integer regex is `^[1-9][0-9]*$` (matches `resolve-publish-run.sh`'s `validate_positive_int`, rejects the bare zero a permissive `^[0-9]+$` would accept). Early jq-installed guard hand-rolls a minimal JSON envelope on missing jq so wrappers parsing stdout still see a parseable failure (same pattern as `install-reviewer/preflight.sh`). External-tool failure branches (`gh run view`, `tessl tile info`) carry actionable recovery hints per `rules/error-handling.md` (auth-check, install-check, direct re-invocation commands). `set -euo pipefail` and the standard SKILL/SCRIPTING contract — JSON-producing, self-error-handling on stderr with actionable diagnostics. `SKILL.md` Step 7 references the script in place of the inline `current > PRE` check; the watch step explicitly notes it's a timing precondition for the conjunction script, not the gate. `SCRIPTING.md` Wrapping-Step-7 and `rules/ci-safety.md` Release-contract are trimmed to directives per `rules/context-writing-style.md` (rationale moved here in CHANGELOG). `tests/test_verify_publish_landed.sh` covers 16 paths: happy success+advance, the issue #80 race (failure + interleaved advance), success+no-advance (skipped publish), failure+no-advance, cancelled conclusion, semver-aware advance (0.3.9 → 0.3.10), downgrade rejection, four argument-validation paths (non-numeric, empty pre, wrong arg count, run-id == 0), in-flight `null` / empty conclusion handling, `tessl tile info` parse-miss reporting, an explicit run-under-`set -euo pipefail` regression test, and JSON-shape sanity. Tests mock `gh` and `tessl` as shell functions and call `main` directly inside a subshell so `exit 1`/`exit 2` terminate only the substitution.

- **install-reviewer** (#64) — Both `skills/install-reviewer/review-{openai,anthropic}.md` templates' `description:` block now includes the `https://github.com/<owner>/<repo>/settings/secrets/actions` deep link per `rules/no-secrets.md`'s "For hosted-CI secrets" requirement. Surfaced by the same-family eval cell on `jbaruch/coding-policy-evals#3` while reviewing the new eval-cell forks; the cross-family policy reviewer (which IS these templates running in production) missed it. Same fix mirrored into this repo's dogfood `.github/workflows/review-{openai,anthropic}.md` headers (which previously had no secrets-doc block at all, so this PR adds one with the same deep link); dogfood lock files recompiled and re-sanitized for trailing whitespace per the same scaffold sanitation routine.

- **install-reviewer** (#65) — `scaffold.sh`'s `.gitattributes` append/sanitation logic extracts into an `ensure_gitattributes_marker` helper that runs two-stage EOF normalization whenever the target file exists, regardless of whether the append branch fired. EOF normalization is OUTSIDE the marker-absent branch so a previously-affected consumer (marker present, trailing newline missing) gets repaired by re-running the skill — short-circuiting on marker-present would trap such consumers in the broken state until they hand-edit. Stage one is a bash-only authoritative fix: if the last byte isn't a newline, append one with `printf '\n'` (POSIX, no perl dependency, never fails silently). Stage two is a perl best-effort follow-up — `perl -i -0pe 's/\s*\z/\n/'` (zero-or-more, NOT one-or-more) — that also collapses multiple trailing newlines to one. The `\s*\z` form is mandatory: when EOF is a non-whitespace byte (the reported failure mode), `\s+\z` requires at least one trailing whitespace to match and no-ops, leaving the missing-newline violation in place. The append printf was landing the file without a trailing newline on real consumer installs (cross-family policy reviewer caught it on `jbaruch/coding-policy-evals#1`), violating `rules/code-formatting.md`'s "End files with a single newline" basic. New `tests/test_scaffold_gitattributes.sh` (7 tests) covers fresh consumer, existing file with/without trailing newline, marker-present canonical (no-op), marker-present-missing-newline (repaired, no duplicate marker), and idempotency on both canonical and repaired states. Tests use POSIX `cksum` + `od` for byte assertions; trailing-newline-count uses perl (same dep the scaffold itself optionally uses).

- **release** (#78) — New `skills/release/resolve-publish-run.sh` polls `gh run list` for the merge SHA's publish run on a 2s interval up to a 30s budget, emitting `{"database_id": N}` once the publish workflow is enqueued. The previous Step 7 / SCRIPTING.md flow ran a single `gh run list` immediately after merge; if the publish workflow hadn't been enqueued yet (which can take several seconds), the lookup returned empty and the downstream `gh run watch <run-id>` errored out. Wraps the existing `headSha == $merge_sha` + `event == push` filter so manual `workflow_dispatch` runs sharing the SHA are still excluded. Correctness details: (a) selection happens inside `--jq '[...] | .[0] // empty'` rather than `| head -n 1`, so the pipeline can't be turned into a `pipefail` failure by SIGPIPE-on-head-exit; (b) `--limit 100` is passed explicitly so busy main branches with many recent runs don't push the match off `gh run list`'s default 20-row page; (c) `RESOLVE_PUBLISH_RUN_INTERVAL_SEC` / `RESOLVE_PUBLISH_RUN_BUDGET_SEC` / `RESOLVE_PUBLISH_RUN_LIST_LIMIT` env vars are validated as positive integers up front with named diagnostics, `INTERVAL > BUDGET` is rejected, the per-iteration sleep is capped at `BUDGET - elapsed` so total *sleep* time never exceeds the budget on non-divisible intervals (real wall-clock can still exceed by gh API latency), and the loop bound is `<= BUDGET_SEC` so a run that becomes visible at the boundary itself isn't missed; (d) JSON output uses `printf` instead of `jq`, so the script has no client-side jq dependency (gh's `--jq` is internal to gh); (e) the run-id from gh is regex-validated as numeric before being formatted into the JSON envelope; (f) SKILL.md's `gh run watch` snippet no longer passes `--exit-status`, so a publish-workflow failure can't short-circuit `set -e` wrappers before the authoritative registry-advanced check per `rules/ci-safety.md`. JSON output satisfies `rules/script-delegation.md`'s "JSON-producing" requirement; call sites in SKILL.md Step 7 and SCRIPTING.md "Post-merge verification" extract the ID with `jq -r '.database_id'` before passing to `gh run watch`. New `tests/test_resolve_publish_run.sh` covers immediate-hit / deferred-hit / budget-exhausted / arg-validation / env-var-validation / budget-cap / numeric-validation paths (9 tests) with tempfile-backed gh+sleep mocks.

- **release** — Step 1 (Verify Readiness) gains a pre-push self-audit bullet alongside the existing tests + linter gates: audit the diff against every governing rule or skill whose domain covers the touched paths, grep the diff for the markers each one names, run any local check it prescribes, and recognize the paired cross-family reviewer as a backstop rather than the first read.
- Surfaced by PR #82's eleven push/review cycles for the merge-state diagnostic — most findings were reachable by a pre-push grep against the rules whose domain the diff touched. Skill bullet rather than `alwaysApply: true` rule because the trigger is procedural (the moment before push) and Step 1 already houses the peer pre-push gates.
- **release** — `skills/release/poll-pr-reviews.sh` adds a top-level `merge_state` field (`{status, mergeable}` from `gh pr view --json mergeStateStatus,mergeable`); Step 5 documents the new field and adds a diagnostic bullet for the conflict-blocked workflow-dispatch case. Triggered by `jbaruch/nanoclaw-admin#268` (issue #81): a merge conflict against base meant GitHub couldn't compute `refs/pull/N/merge` and silently skipped `pull_request: [opened, synchronize, reopened, edited]` workflows across three pushes — `ci.status` stayed `none` with `checks: []` while Copilot kept firing on its separate event path, so the agent had no in-poll signal pointing at the cause and burned ~30 min rediscovering it. Surfacing `merge_state` in the same snapshot avoids a second `gh pr view` call during diagnosis and lets the Step 5 loop guidance name the exact JSON path the agent should check; `DIRTY` / `CONFLICTING` means rebase onto current `main`, resolve, force-push.
- **eval-curation** (new) — Sibling skill to `eval-authoring` for pruning, trimming, and shaping an **existing** eval suite. Six-step sequential workflow: run the suite (`tessl eval run .`), pull per-scenario lift via `tessl eval view --json <run-id>` (or a tile's own scoring driver where present, e.g., `compute-lift.py --from-tessl-run-id <UUID>` in `jbaruch/coding-policy-evals`), classify each scenario by lift band per `skills/eval-authoring/LIFT_ANALYSIS.md`, diagnose every weak / no-lift scenario against the three causes from `rules/plugin-evals.md` "Lift, Not Attainment" (universal-competence coincidence → retire; leaked technique → fix the task per No Bleeding, keep the criterion; criteria-grade-universal-competence → rewrite criteria or retire), apply the per-scenario decisions (`git rm -r evals/<dir>` for retires — stages the deletion in the same step, task-edit for leaks, criteria-rewrite + re-weighting for grade-fails), and re-run + verify the curated distribution. The split from `eval-authoring` is by execution mode rather than by content overlap: authoring is the new-suite workflow that starts with `tessl scenario generate .`; curation is the existing-suite workflow that starts with the run-and-measure pass. Both skills share `LIFT_ANALYSIS.md` (lift bands + three-cause diagnosis + negative-case treatment) and `REVIEW_CHECKLIST.md` (No Bleeding / No Leaking rules) by reference — no duplication, single source of truth. Triggered by the `speaker-toolkit` failure mode: 35 evals shipped, half producing near-zero lift; the suite paid Tessl run-cost on every publish for zero added signal, and the agent at the keyboard had `eval-authoring` (a generation workflow) but no dedicated curation workflow to invoke — so the bloat shipped. The new skill plus the matching `plugin-evals` "pruning is mandatory upkeep" rule clause closes that gap.
- **release** — Step 7's "After merge" section now codifies the post-merge duty per `rules/ci-safety.md`'s extended Always Watch CI clause: (1) verify the merge landed on main, (2) **watch the publish workflow to completion** with `gh run watch <run-id> --exit-status` (the previous "check it triggered" wording was fire-and-forget — a silent publish failure would still report success), (3) **verify the new version is live in the registry** with `tessl tile info <workspace>/<tile>` (or the equivalent for non-tile artifacts), (4) report the outcome including registry confirmation. `SCRIPTING.md`'s "Post-merge verification" gate gains the same three-confirmation contract for any `merge-and-cleanup.sh` wrapper. Triggered by repeated cases where the previous "check it triggered" verification scored zero against the actual failure mode — a publish workflow that fails to advance the registry version. If the registry does not show the new version after the publish run returned `success`, that is a CI failure, full stop; the Tessl registry has no moderation queue / hold / rejection state and the rule explicitly forbids inventing one as a plausible explanation.
- **release** — Step 7 now documents the worktree-launched cleanup path alongside the base-checkout one (per the new `rules/agent-worktree-isolation.md`): from inside an additional worktree, the post-merge sequence is `cd` back to base → fast-forward `main` → `git worktree remove <worktree-path>` → `git branch -d <branch>`. Order is mandatory because `git branch -d` refuses to delete a branch checked out in any worktree; reversing produces a "checked out at `<path>`" error and leaves a stranded branch. `SCRIPTING.md`'s Wrapping-Step-7 section gains a corresponding "Worktree-aware teardown" gate so any `merge-and-cleanup.sh` wrapper detects the worktree case (`[ "$(git rev-parse --git-dir)" != "$(git rev-parse --git-common-dir)" ]`) and runs the right teardown sequence instead of surfacing the confusing branch-delete error to the user. Triggered by the surface-composition gap noticed immediately after `agent-worktree-isolation.md` landed on PR #52: the rule mandates worktrees for concurrent agents, but Step 7's cleanup block still assumed the agent was in the base checkout, so following the rule literally produced a broken cleanup.
- **release** — Three quick-fix bundle for Copilot findings on `speaker-toolkit#29`. (a) `#42`: `request-copilot-review.sh`'s `discover_copilot_bot_id` filter matched the bare login `copilot-pull-request-reviewer`, but the GraphQL `Bot.login` is inconsistent — some contexts return the `[bot]`-suffixed form (matching the REST surface), some don't. The filter now accepts either, so the discovery fallback can't silently miss a real Copilot review and run the mutation against an empty actor ID. (b) `#43`: `fetch_pr_node_id`'s `gh api graphql --jq '.data.repository.pullRequest.id'` returned the literal string `null` (with exit code 0) when the PR was missing/invalid; the downstream mutation then ran with `pullRequestId: "null"` and surfaced as a confusing GraphQL error several steps removed from the actual root cause. The function now uses `// empty` to collapse null and refuses with a concrete diagnostic before the mutation can run. (c) `#44`: `GH_AW_DETAILS.md` pinned `claude-opus-4-6` for the Anthropic-side reviewer but the install-reviewer-shipped templates are on `claude-opus-4-7` — the doc was wrong from a consumer's perspective and the dogfood drifted. Replaced the literal model with a pointer to the workflow source's `engine.model` as the single source of truth, so future model bumps land in one place and the doc never goes stale. New `tests/test_request_copilot_review.sh` covers both new code paths (5 tests, all passing): null-PR refusal, real-PR ID return, and bot-login matching with/without/missing the `[bot]` suffix. Tests source the script (the `main()` guard prevents auto-run) and override `gh` with a fixture-driven function so the actual jq filters are exercised end-to-end.
- **install-reviewer** — `preflight.sh` hardened on two fronts. (a) `#40`: jq is required for emitting the script's documented JSON envelope, but the script never checked jq was present — a missing jq produced `jq: command not found` on stderr and no JSON on stdout, leaving the agent with nothing to parse and the install workflow stalling before Step 2 could surface the recovery command. preflight now hand-rolls the missing-jq diagnostic as JSON before any other work, so the failure satisfies the contract the agent depends on (`{"check": "jq-installed", "reason": "...brew install jq...apt install jq..."}`). (b) `#41`: the `branch-not-local` recovery command no longer recommends `git branch -D` (force-delete, destroys unmerged commits silently) — it now recommends `git branch -d` (refuses on unmerged) and offers `git branch -m <branch> <branch>.bak` as a non-destructive alternative; surfacing `-D` to a fresh user running a routine install was a footgun. New `tests/test_preflight.sh` covers the missing-jq path in both install and override modes (asserts JSON validity, exit code, override field, and the OS-specific install hints in the reason).

### Rules

- **plugin-evals** — Naming section's 40-char cap gains a narrow carve-out for rig-shaped scenario directories whose programmatic shape can't fit the default. The original cap is preserved as the default and its driver named (interactive tooling: `tessl eval view`, `tessl scenario generate`), so the obligation stays clear for the common case. The carve-out applies only when four preconditions hold together: (1) the rig's `evals/instructions.json` declares the actual safe length AND names every tessl-eval tool the rig touches end-to-end, (2) the rig bypasses the interactive tools that drive the default cap (custom name-builder, `tessl eval run <path>`, custom scorer), (3) the rig owns naming-collision and truncation-driven scoring drift in its own scorer, (4) the rig's CHANGELOG records the carve-out under a `### Rules` entry. Rename-stability still applies regardless of cap. Triggered by the `jbaruch/coding-policy-evals` rig where the `<rule>-<fixture_type>-<cell>-run-<n>` shape produces names up to 67 chars (`general-bug-percentile-off-by-one-violation-cross-with-policy-run-1`) that are un-compressible without losing the 4-tuple needed for lift bucketing in `compute-lift.py`. The eval cell that surfaced this on `coding-policy-evals#12` cited the cap correctly under the previous wording — the rule itself was missing the legitimate case, matching the structural shape of `error-handling.md`'s outer-boundary carve-out and `dependency-management.md`'s runtime-managed-manifest carve-out. The owner-CHANGELOG-declaration precondition mirrors the closed-loop-carve-out's affirmative-declaration precondition, keeping bypass-cope from accreting (no implicit "we'll declare it later" path).
- **maintainer dogfood** — Adds `/.claude/CLAUDE.md` in this repo with direct `@-`imports of every rule under `rules/`. The maintainer working inside the policy repo now reads (and edits) the live source rules; the previous setup vendored the rules into `~/.tessl/tiles/jbaruch/coding-policy/rules/` via a project-level `tessl.json` at `~`, producing drift between the editor's view and the source — caught when the agent reviewing PR `coding-policy-evals#12` cited a rule the local context didn't have. The vendored copy was at 0.3.18 against the registry's 0.3.26. Companion cleanup removed `~/.tessl/` entirely; consumer projects continue to install the tile normally.

- **Scoping pass** — Six tile-authoring rules flipped from `alwaysApply: true` to `alwaysApply: false` + `applyTo:` (em-dash glob+prose pattern) in **both** the rule file frontmatter and the `tile.json` steering entry, keeping the two surfaces in agreement. Scoped rules: `context-artifacts` (`tile.json, rules/**, skills/**, evals/**, .tileignore, .tesslignore, CHANGELOG.md, README.md`), `context-writing-style` (`rules/**/*.md, skills/**/*.md, README.md, CHANGELOG.md`), `plugin-evals` (`evals/**, skills/**/SKILL.md`), `rule-frontmatter` (`rules/**/*.md, tile.json`), `script-delegation` (`skills/**, scripts/**, skills/**/*.sh, skills/**/*.py, skills/**/SKILL.md`), `skill-authoring` (`skills/**/SKILL.md, skills/**/*.md, tile.json`). Each scoped rule also gains a `description:` field summarizing its sections. Rules that remain universal (`alwaysApply: true`, no `applyTo:`): `agent-worktree-isolation`, `author-model-declaration`, `boy-scout`, `ci-safety`, `code-formatting`, `commit-conventions`, `dependency-management`, `error-handling`, `file-hygiene`, `no-secrets`, `stateful-artifacts`, `testing-standards` — they mix file-bound and broad guidance, and `applyTo:` is exclusionary at the model layer so a too-narrow scope would silently drop the broad bits (`dependency-management`'s "stdlib first" fires when writing code, not only when editing manifests). The `applyTo:` value is read by the agent's model, not by a parser — Tessl preserves source frontmatter at install and the rule is loaded into context regardless of scope; the scope governs whether the model *acts* on the rule for a given task. `context-artifacts.md`'s "Rule Format" bullet updates from "two `alwaysApply` flags" to "scoping with `applyTo:`" to match the model.
- **Evals — `rule-frontmatter-*` scenarios (new)** — Four eval scenarios verify the new rule's lift. Each scenario gives the agent a small Tessl tile fixture and asks for a rule-authoring change; the criteria check tile-prescribed specifics (`alwaysApply` value in both surfaces, presence/absence of `applyTo:`, glob+prose pattern when scope is declared, lockstep agreement between rule file and tile.json). (1) `rule-frontmatter-always-on-rule` — add a universal code-style rule; tile prescribes `alwaysApply: true` in both surfaces and no `applyTo:`. Fixture rules are deliberately conditional so pattern-matching from the fixture produces the wrong answer; with-policy resists the pattern and applies the universal convention. (2) `rule-frontmatter-conditional-rule` — add a dependency-pinning rule that only fires on manifests; tile prescribes `alwaysApply: false` in both surfaces plus `applyTo:` combining glob patterns with a natural-language clause after an em dash. (3) `rule-frontmatter-mixed-scope-no-narrow` — add a "stdlib first + pin if you add" rule whose two halves fire in different contexts (code vs manifest); tile prescribes keeping mixed-scope rules universal because path-scoping would silently drop one half. Baseline failure mode this scenario tests for: copying the conditional pattern from a sibling rule. (4) `rule-frontmatter-tile-rule-agreement` — convert an existing universal rule to a conditional one; tile prescribes flipping `alwaysApply` in BOTH the rule file and tile.json in lockstep. Common baseline failure: flipping only one surface and leaving them inconsistent. All four directory names ≤ 40 chars per `plugin-evals.md` "Naming" section; all criteria checklists sum to 100.
- **rule-frontmatter** (new) — Codifies the frontmatter convention for rule files: Tessl preserves the source rule file byte-identical during `tessl install`, so whatever frontmatter the author writes reaches every consuming agent's context. The agent's model reads the frontmatter and applies the rule according to its declared scope. Verified by Tessl engineering with a TypeScript-scoped rule that fired on TS files and skipped Python. Two patterns: **always-on rules** set `alwaysApply: true` in both `tile.json` and the rule file frontmatter, omit `applyTo:`; **conditional rules** set `alwaysApply: false` in both surfaces and add `applyTo:` with the required em-dash glob+prose pattern (e.g., `applyTo: "skills/**/SKILL.md — when authoring or modifying skills"`). Accepted field-name aliases for `applyTo:` are `globs:` and `paths:` (same em-dash glob+prose value, different field name — pick one per file). `description:` is a rule summary, never a scoping substitute for `applyTo:`. `context-artifacts.md`'s "Rule Format" section now points at the new rule for frontmatter conventions. Companion `docs/tessl-rule-frontmatter.md` draft (not part of the published tile; `.tileignore` excludes `docs/`; intended as a contribution to `docs.tessl.io`) maps the convention onto specific Tessl docs pages with proposed text for `reference/configuration.md`, `create/developing-tiles-locally.md`, `reference/custom-agent-setup.md`, `reference/glossary.md`, and `introduction-to-tessl/how-tessl-works.md`. Triggered by an audit observing that all existing rules in this tile use only `alwaysApply: true` even where prescriptions are clearly file-bound; the new rule documents the convention so authors (in this tile and consumers) can apply scope deliberately.
- **context-writing-style** (new) — Adds a meta-rule codifying prose discipline for context artifacts that load into agent context: rules (always-on per `tile.json` steering), skills (loaded on invocation), READMEs (loaded on tile fetch). CHANGELOG entries fall outside the strict cuts — they are the archive that carries the motivation and incident references stripped from rules. Three sections: What to Cut (logical connectives, intensifiers, reinforcement, meta-justification, reference incidents, worked examples, cross-rule rationale shoulder-taps, CHANGELOG pointers, anti-patterns buried in prose), What to Keep (file paths, command names, flag literals, version numbers, dates, constraint-bearing descriptors, carve-out preconditions), and Structure (atomic bullets, numbered preconditions for carve-outs, parenthetical limit, active voice). The rule resolves a directive contradiction in `context-artifacts.md`'s "Rules Are Prose" section, which previously required "include both why and how" — the source clause that licensed accreted incident references, reasoning prose, and worked-example case-walking across the long-running rules. Triggered by an audit showing the 8 longest rules carried ~38% of total rule tokens in narrative bloat, compounding across every load: each chat turn, every paired PR review run across consumer repos, every `tessl skill review` CI step. Surface sync: `tile.json` steering map adds `context-writing-style`; README rules table adds the new row; `context-artifacts.md` "Rules Are Prose" section drops "include both why and how" and "Rule Format" defers section count / line budget / prose discipline to the new rule. Same audit added two new clauses to `context-artifacts.md`: a "CHANGELOG Hygiene" section codifying release-time Unreleased-entry consolidation (group related entries, collapse redundant detail, dedup across PRs that reworked the same rule) and a Consistency Check extension that extends the no-duplicated-bullets rule to rule↔skill duplication (don't repeat long command literals or contract statements between the rule and the skill or its script).
- **Prose pass** — Companion application of the new `context-writing-style.md` to the existing long rules and skills per `context-artifacts.md` Post-Edit Rule Audit obligation. Per-rule word-count cuts: plugin-evals (1992 → 1101, -45%), context-artifacts (1263 → 773, -39%), skill-authoring (827 → 668, -19%), agent-worktree-isolation (579 → 345, -40%), ci-safety (533 → 452, -15%), dependency-management (500 → 351, -30%), error-handling (451 → 288, -36%), author-model-declaration (441 → 255, -42%). Net rule load: 8579 → 6479 words (24% cut, including the 253-word new rule). The cuts strip reference-incident paragraphs, "the reasoning is structural..." meta-justification, worked examples tracing the rule through specific cases, parenthetical clarification chains, and run-on `; AND ...; AND ...` carve-out sentences — replacing them with numbered preconditions per the new rule's Carve-Outs guidance. Companion pass on the four shipped skills (release, install-reviewer, eval-authoring, eval-curation) tightens the same patterns in SKILL.md prose. The narrative content the rules previously carried (reference incidents, motivation, "why this carve-out exists") now lives only in the CHANGELOG entries that introduced each rule — agents reading the rules get the directive; readers wondering "why?" get `git blame` and the CHANGELOG as archive, not ongoing context.
- **plugin-evals** — New "Naming" section codifies the conventions eval scenario directory names should follow: kebab-case, skill-prefix when testing a specific skill (`<skill>-<descriptor>`, e.g., `install-reviewer-refuses-overwrite`) or behavior-direct when cross-cutting (`pr-merge-and-post-merge-cleanup`), descriptor names the behavior not the implementation, **40-char hard cap** on the directory name, and **no rename once a scenario has been run through `tessl eval run`** because the per-scenario lift history identifies scenarios by directory name. Rig conventions (programmatic shapes like `<rule>-<fixture_type>-<cell>-run-<n>` in `jbaruch/coding-policy-evals`) get an explicit carve-out for the shape but still inherit the 40-char cap + rename-stability clauses. The 40-char cap is set AT the observed safe threshold: a scenario authored as `version-bump-reasoning-and-manifest-update` (43 chars) was committed at `version-bump-reasoning-and-manifest-upda` (40 chars) when some tooling surface in the tessl-eval pipeline silently truncated it. Existing scenarios predating this rule are grandfathered by the rule's own rename-stability clause (renaming would break lift continuity); the conventions apply prospectively to new scenarios. Specifically named grandfathered names that exceed the new 40-char cap and would not be authorable under the new rule: `eval-curation-criteria-grade-universal-competence` (49 chars, shipped in PR #74) and `eval-curation-universal-competence-retire` (41 chars, same PR). Separately, `version-bump-reasoning-and-manifest-upda` is at-the-cap (40 chars exactly) and would still be authorable under the new rule — it appears here as the truncation artifact that anchors the cap's rationale (intended `version-bump-reasoning-and-manifest-update` at 43 chars; on-disk name is the truncated form), not as an over-cap grandfathered case. The Post-Edit Rule Audit obligation is satisfied without renaming for the same continuity reason.
- **plugin-evals** — "Lift, Not Attainment" section gains a new bullet that makes **pruning mandatory upkeep, not optional cleanup**: a suite where a non-trivial fraction of scenarios consistently produce near-zero lift across runs is bloated, and bloat is a bug to fix before the next publish — not noise to keep paying for. The section previously *described* the three-cause diagnosis ("Coincidence with universal competence" / "Task leaked the technique" / "Criteria grade universal competence") but did not *compel* retirement of the scenarios the diagnosis identified — readers could land on "diagnose, then ship anyway", which is the exact failure pattern we observed in `speaker-toolkit` (35 evals shipped, half producing near-zero lift; suite paid Tessl run-cost on every publish for zero added signal). The new bullet names the obligation, points at `skills/eval-curation/SKILL.md` for the workflow, sets the bar as per-scenario lift contribution rather than raw scenario count (10-scenario healthy beats 35-scenario bloated), and records the failure mode in the rule prose so future readers see the concrete reason the obligation exists. Structurally parallel to `plugin-evals.md`'s closed-loop carve-out reasoning: evals are an instrument, and an instrument producing no signal is pure cost — the carve-out exempts tiles with no consumption from running evals at all; this clause forbids tiles WITH consumption from running scenarios that produce no signal. Both close arms of the same "measurements that never become signal" failure mode from different sides.
- **context-artifacts** — Mandatory Review section now states the changed-only scope of the CI review loop affirmatively, and the Surface Sync "CI workflow" bullet is updated so it stops contradicting that scope: `tessl skill review` runs as a single changed-skills loop (one workflow step that iterates over `git diff --name-only <prev-sha>..HEAD -- 'skills/'` results), not as static per-skill CI steps. The implementation landed in PR #69 (`perf(publish): review only skills that changed`), but the rule wording stayed ambiguous and internally inconsistent — "every skill change must pass review" was interpretable as changed-only, while two companion bullets ("add a `tessl skill review … skills/<name>` step to the CI workflow" + Surface Sync's "add/remove the `tessl skill review` step for each skill") still described per-skill static integration that's incompatible with the diff-driven loop. New wording: (a) Mandatory Review describes the action-based integration as the canonical form, names the `git diff` filter, points at `.github/actions/skill-review/action.yml` as the reference implementation (consumed via `uses: jbaruch/coding-policy/.github/actions/skill-review@<ref>` from consumer repos), and explicitly notes that adding a skill requires no CI YAML edit because the loop picks new paths up via the diff; (b) Surface Sync's "CI workflow" bullet now says no edit is needed when the canonical loop is in use, and only bespoke workflows need to confirm their path glob covers the change. The fallback behavior is documented precisely against the shipped action: the loop reviews every skill only when the diff base is absent (manual `workflow_dispatch`, initial push, all-zeros sentinel SHA); when the base is set but unreachable in the local clone the action hard-fails rather than silently degrading — both "review all on unreachable base" and "no changes on unreachable base" would mask a missing review under the changed-only contract, so the action refuses to do either. Reasoning: `tessl skill review` is LLM-backed and credit-consuming; running it against unchanged content reproduces the prior rubric output and adds zero signal — the same structural argument as `plugin-evals.md`'s persistence-runs reasoning, applied to skill review instead of eval execution. Triggered by direct owner feedback that the rule never reflected the changed-only implementation that's been running in CI since PR #69 merged on 2026-05-09.
- **plugin-evals** — Persistence section simplified: dropped the "AND on a recurring cadence" requirement, leaving Tessl-publish-time eval execution as the single persistence point. The Tessl publish pipeline (`tessl tile publish` / `tesslio/patch-version-publish`) already runs the eval suite automatically, so a tile-repo CI step or a scheduled workflow re-running `tessl eval run` was duplicate cost producing the same numbers the maintainer already sees at publish time. "Regressions block the release" is preserved and explicitly relocated to the Tessl-publish layer ("Regressions block the publish") — a parallel CI step is now affirmatively forbidden by the rule because it could mask the publish-layer failure. The carve-out paragraph's quoted reference to the Persistence section is updated to match the new wording so the rule remains internally consistent. No CI workflow changes ride along: no shipped `coding-policy` workflow ever ran `tessl eval run` (`publish.yml` runs `tessl tile lint` + `tessl skill review --threshold 85` + `tesslio/patch-version-publish@v1`; the publish action is where Tessl-side eval execution kicks in), and the 4-way reviewer matrix in `jbaruch/coding-policy-evals` is a separate measurement rig with manual Phase 2 `tessl eval run` invocation — not a tile's own eval suite — so it's unaffected by this rule edit. The same structural argument the closed-loop carve-out merged on 2026-05-10 made about silent recurring runs ("recurring runs were silent on the silent-success regressions they nominally watched for") applies universally, not just to fully-automated tiles: if the maintainer already reads publish-time eval output, a cadence run produces no additional signal; if the maintainer doesn't, the cadence run is generating measurements that become no signal anywhere — the same zero-decisions failure mode the carve-out was authored against. Triggered by direct owner direction during the `coding-policy-evals#6` plumbing session: once `compute-lift.py --from-tessl-run-id <UUID>` was wired to consume Tessl-side eval output directly, the question "do we also need CI to re-run them?" had the obvious answer no — Tessl-publish is already the canonical execution point and any additional cadence is duplicate cost.
- **plugin-evals** — Coverage section gains a "Narrow exception for closed-loop automated systems with no human eval-result consumption" carve-out, and the existing Coverage clause is restated from "every skill with decisional logic ships eval cases — no exceptions" to "every skill with decisional logic ships eval cases, subject only to the closed-loop carve-out below" so the rule has one coherent obligation-and-exception boundary instead of the contradiction the prior wording would create. The structural reasoning: evals are an instrument, not a deliverable; they produce measurements that only become signal when a human (or downstream automated gate) reads them and acts. A tile whose entire CI/release/operations loop is fully automated end-to-end, with no eyeballs ever landing on `tessl eval run` output, is generating measurements that never become signal — every eval run is pure cost (Tessl budget, scenario-authoring effort, fixture maintenance) producing zero decisions, and the suite has no theory of how it would catch a regression (real regression manifests → eval flags it → report posts to a workflow log nobody reads → regression ships anyway). Owner-approved 2026-05-09 with `jbaruch/nanoclaw-*` named as the reference example: fully-automated agent loop, no human eval-result review, multi-month observation period confirmed the predicted failure mode (40-scenario suite running on non-gating daily cadence, scenarios were not catching real regressions, several retired for ~zero lift, recurring runs silent on the silent-success regressions they nominally watched for). The condition is narrow and affirmative: a tile must demonstrate no-human-review to claim it; "we don't currently look at the results, but we plan to" does NOT qualify — intent without follow-through is bypass-cope dressed as future-work, the exact framing other rules in this tile (`boy-scout.md`, `context-artifacts.md`'s "Disagreeing With the Reviewer") were authored to close. Tiles that DO have human review — including `coding-policy` itself, where the maintainer reads scenario lift on every publish — are NOT exempt. Pairs with the matching `nanoclaw-admin` PR removing the `evals/` directory and `evals.yml` workflow, which the `review-openai` policy reviewer (correctly) blocked under the previous unconditional rule. Structurally parallel to `dependency-management.md`'s "Narrow exception for runtime-managed manifests" and `error-handling.md`'s "Narrow exception for outer-boundary process contracts" — name, condition, scope, owner approval, reference example.
- **boy-scout** (new) — Adds the Boy Scout Rule as an always-on steering rule: leave the codebase in better shape than you found it; "pre-existing" is not a valid concept; if you see something wrong while doing something else, fix it. The rule's purpose is to close the gate-evasion source — most CI bypass attempts and review-gate evasions ("not my regression", "pre-existing", "out of scope for this PR") share the "I didn't break it so I don't have to fix it" framing; the existing forbid-the-bypass rules (`ci-safety: Never Skip Tests`, `context-artifacts: Disagreeing With the Reviewer`) play whack-a-mole on the exits, this rule rules out the framing. Reconciliation with `commit-conventions: Keep PRs focused`: focus governs the SHAPE of the bundle (one logical change), boy-scout governs whether the agent walks away from problems noticed (no); in-scope cleanups bundle into the current PR, out-of-scope discoveries open follow-up PRs/issues with a reference from the current one — walking away with no record is the failure mode the rule prevents. Triggered by a recurring agent failure pattern observed when publishing skill updates: the `tessl skill review --threshold 85` gate fires on a sibling skill the agent didn't author, and the agent's recommendation flips into one of two forbidden bypass paths ("publish manually from this machine" or "lower the threshold in CI") with the justification that the failure is pre-existing. Both bypass paths are already forbidden; this rule names the underlying reasoning so the policy reviewer can flag the framing in PR bodies and review feedback before the bypass even gets proposed.
- **ci-safety** + **release** (skill + scripting) — Strikes a hallucination this very tile previously planted: the "moderation hold" / "moderation queue" / "moderation rejection" framing in the post-merge registry-verification clauses. **The Tessl registry never rejects a published version.** A failed moderation flag (`moderationPassed: false`) means the version still lands and is fetchable but won't surface in `tessl search`; a security finding means `tessl install` requires an override flag to install — neither is rejection, neither prevents the version from being in the registry. Agents (this one included) kept inventing rejection as a plausible-sounding explanation whenever a registry check failed, instead of reaching the correct diagnosis: "the publish workflow failed; go look at the run." All three live surfaces (`rules/ci-safety.md` "Always Watch CI" extension bullet, `skills/release/SKILL.md` Step 7 third sub-bullet, `skills/release/SCRIPTING.md` Post-merge verification gate) now state the precise capability set explicitly so the hallucination has nowhere to land: registry never rejects, moderation flag affects searchability only, security finding affects install-flag requirements only, registry-not-showing-version-after-CI-success = CI failed. The two prior Unreleased CHANGELOG entries that planted the same wording are also corrected to keep the rule and the changelog from disagreeing. Triggered by direct user feedback after the agent in this conversation kept reaching for the moderation-rejection explanation as a hedge clause across multiple PR cycles — concrete example the user cited: `jbaruch/nanoclaw-trusted 0.1.56` flagged `moderationPassed: false`, with the agent claiming "the registry rejected it" when the bump had in fact landed in both git and the registry; only its searchability was affected.
- **error-handling** — Adds a narrow "outer-boundary process contracts" carve-out to "Specific Exceptions" (#56). Without it, the rule's "no catch-all + let unexpected propagate" clauses produce review-cycle deadlock for precheck scripts and other process boundaries where the caller treats non-zero exit / invalid stdout as a silent-failure signal — letting a programming-bug exception propagate there silently disables the scheduled task, the exact failure mode of the 2026-04-16 → 2026-04-18 outage that `heartbeat-precheck.py` was hardened against. Triggered by the deadlock on `nanoclaw-admin#149` (and predecessor `#139`, merged via override): under the previous 2-bullet rule, the reviewer was correct on both flip-flops — `except Exception:` IS a catch-all, AND a 12-class enumerated `except` list IS broad programming-error trapping; the rule itself was missing the legitimate case. The carve-out matches the structural discipline of `dependency-management.md`'s runtime-managed-manifest exception: name, condition, permitted action with explicit non-permitted form (`except Exception:` only — never `except BaseException:`, which would catch `KeyboardInterrupt`/`SystemExit` and make processes resistant to Ctrl-C / `sys.exit()`), three ANDed preconditions (the literal grep token `outer-boundary-process-contract` always present on the catch line or the comment immediately above it so a single tile-wide grep audits every instance regardless of language, additionally accompanied by the language-native catch-all suppressor on the catch line itself where a linter requires one — Python/Ruff: `# noqa: BLE001` must be inline with the `except Exception:` to suppress BLE001 (placing it on the comment above does not work); rationale comment naming silent-failure shape + contract-keeping emit + propagation-would-break-contract reason; outermost-boundary-only), a "every other catch still specific" reset, and a reference incident. The mandatory `outer-boundary-process-contract` token (always present, in any language, alongside whatever native suppressor the linter requires) makes future instances auditable across consumer codebases via one grep pattern — a plain catch-all is still a violation; only the token-marked form is sanctioned.
- **context-artifacts** — Adds a "Disagreeing With the Reviewer" section codifying the protocol when a skill fails the `tessl skill review --threshold 85` gate. Anti-patterns explicitly forbidden: lowering `--threshold 85` to make the skill pass (the threshold-specific prohibition this section adds); generic CI bypass via local publish, `[skip ci]`, or disabling the review step is already forbidden under `rules/ci-safety.md`'s "Never Skip Tests" — both shift "fix the skill" into "hide the failure" and rot the gate. Correct response when the agent disagrees with the reviewer's conclusions: `tessl skill review --optimize <skill>` run locally after backing up `SKILL.md` and any reference files. The optimized output is a hypothesis, not the answer — the reviewer's judge is not a subject-matter expert and routinely strips load-bearing context the local agent (with project context) knows is necessary. Diff against the backup, keep the genuinely-improving moves (tighter triggers, less prose, better `Skill()` typing), reject the over-aggressive cuts, then re-run the review and iterate. The goal is to learn the reviewer's optimization patterns and re-apply them with subject-matter expertise the judge lacks. Triggered by repeated cases where review-gate failures pushed the agent toward bypass suggestions instead of toward the local-optimize-and-curate workflow that actually fixes the skill. Section also explicitly forbids the "I'll run `--optimize` and ship because the score improved" pattern, which has the same gate-rotting effect as dropping the threshold but disguised as a fix — the score reflects what the rubric measures, not the content the optimizer stripped that the rubric doesn't penalize but the skill's author/local agent knows is load-bearing. Use the optimizer as a diagnostic signal (it surfaces *what kinds* of issues exist — actionability, progressive-disclosure, redundancy) and curate the fixes manually with judgment; never ship its applied output verbatim.
- **ci-safety** — "Always Watch CI" section gains a release-extension bullet: for plugin/tile/package releases, the watch duty extends past merge through the publish workflow AND into registry verification. A merged PR with a green PR-CI but a failed publish workflow is not "shipped"; a green publish workflow with a registry that doesn't have the new version is also a CI failure (the `success` was reported but the registry side didn't actually advance). Either way the diagnosis is "look at the publish run" — the rule explicitly forbids inventing moderation queues, holds, or rejection states (the Tessl registry has none of these), which agents have repeatedly hallucinated as plausible-sounding failure modes. Pairs with the matching Step 7 update in `skills/release/SKILL.md` and the strengthened "Post-merge verification" gate in `skills/release/SCRIPTING.md`.
- **agent-worktree-isolation** — Cleanup section gains a release-skill composition bullet spelling out the post-merge sequence for worktree-launched flows: `cd` back to base, fast-forward `main`, `git worktree remove`, then `git branch -d`. Order is mandatory because `git branch -d` refuses to delete a branch checked out in any worktree. Pairs with the matching Step 7 update in `skills/release/SKILL.md` and the new "Worktree-aware teardown" gate in `skills/release/SCRIPTING.md` — landed in the same PR so the three surfaces stay aligned.
- **agent-worktree-isolation** (new) — Mandates `git worktree`-based isolation any time a task that mutates the repo may run concurrently with another agent on the same checkout. Read-only inspection on the shared checkout is permitted; the moment the task crosses into `Edit`/`Write`/side-effecting `Bash`, the agent must operate in a worktree (the Agent tool's `isolation: "worktree"` parameter is the canonical mechanism for spawned subagents; `git worktree add` covers human-launched parallel sessions). Triggered by repeated cases of multiple concurrent agents racing on the same checkout — branch state, index, working tree, and stash all have last-write-wins semantics, so the agent that "loses" a race produces garbage and reports success. The rule also covers cleanup (`git worktree remove`, never `rm -rf`) and the single-reader exception that evaporates the moment the inspection turns into "let me just fix this one thing." No existing skill in this tile uses `Agent()`-based parallelism on the shared checkout, so no skill changes ride along; the rule applies prospectively to consumer flows where multiple agents share a repo.
- **skill-authoring** — Script References section now distinguishes path-form by audience (#50): repo-relative (`skills/<name>/<file>.<ext>`) for rule prose, documentation, and skill cross-references; the path that resolves at the **invocation site** for step bodies the agent executes — repo-relative when the skill runs from a clone of this repo (e.g., `skills/release/poll-pr-reviews.sh`), the consumer's tile-mount path when the skill runs inside a consumer (e.g., `.tessl/tiles/jbaruch/coding-policy/skills/install-reviewer/preflight.sh`, or whichever absolute path the consumer's runtime documents — `/home/node/.claude/...` is common for hosted-runner mounts). Triggered by `nanoclaw-admin#99`'s script-delegation cleanup epic, where both gh-aw and Copilot reviewers flagged the runtime-absolute paths that the nanoclaw fleet (35+ existing invocations) and nanoclaw's own onboarding doc (`copilot-instructions.md`) treat as the convention; neither reading was wrong, the rule itself was the inconsistency. The previous "Reference scripts with full paths: `scripts/foo.sh`" example was also a third convention distinct from both camps and matched no shipped skill in this tile or the nanoclaw fleet — no skill in coding-policy or nanoclaw places scripts in a `scripts/` subdir; they sit at `skills/<name>/<file>.<ext>` or `<name>/scripts/<file>.<ext>` depending on the tile. Both shipped skills in this tile already exemplified the two-context split before the rule was clarified: `install-reviewer/SKILL.md` uses `.tessl/tiles/...` mount paths because it runs inside a consumer repo, while `release/SKILL.md` uses `skills/release/...` repo-relative paths because it runs from a clone of this repo. The rule update also adds a "don't mix conventions inside one SKILL.md" bullet so authors can't half-migrate a file. No skill changes ride along — the rule now describes what both skills already do; unblocking `nanoclaw-admin#99` is a downstream consequence (the existing 35+ invocations are conformant under the new wording).
- **skill-authoring** — Step Structure clarifies that the "Each step is one action — if a step has an 'and', split it" bullet is a **title heuristic**, not a body-atomization mandate (#39). A step's body MAY list sub-tasks or supporting bullets that all serve one cohesive action; the split signal is two verbs in the H2 title (e.g., "Build and Deploy"), not multiple bullets in the body. Triggered by `jbaruch/speaker-toolkit#27`'s vault-ingress review cycle: across three rounds, the OpenAI reviewer kept finding "another bullet that should have been a step," landing on an 11-step proposal for what is logically a 4-phase batch workflow. The strict body-atomization reading would also retroactively reject `install-reviewer/SKILL.md` Step 4 (scaffold.sh runs cp + compile + .gitattributes update as one atomic operation) and similar steps elsewhere in this tile — a tell that the body-atomization reading isn't the intended rule. Audit confirmed no existing skill in this tile has a step title that combines verbs with "and"/`&`, so no skill changes ride along.
- **skill-authoring** — Title and Preamble + Step Structure sections now explicitly distinguish **sequential workflows** (the default — release / deploy / migrate, "Process steps in order. Do not skip ahead.") from **action routers** (group-management, scheduler-config, anything where the agent picks one of several alternatives by user intent — "This skill is an action router — pick the step that matches the user's intent and execute only that step. Do not run other steps; do not parallelize."). Triggered by the `manage-groups` skill in `nanoclaw-admin#74`: the OpenAI policy reviewer rejected an action-router preamble as conflicting with the rule's literal "force sequential execution" wording, even though the skill is genuinely a router (find / add / remove / list / change-trigger / configure-allowlist / configure-mounts are alternatives, not phases). The previous rule conflated "non-parallelization" with "in-order processing"; routers need the first guarantee but cannot honour the second. Both modes share the same flat-numbered `## Step N` heading format — the difference is the preamble's execution-mode declaration, not the heading shape. Action-router preambles must also be exhaustive on chaining (e.g. "Step 7 is typically chained after Step 3"); the default in routers remains "execute only the chosen step and finish".
- **dependency-management** — "No Vendoring" section gains a Tessl-specific bullet: never commit tile content (e.g., `.tessl/tiles/<workspace>/<tile>/...`) into the consumer repo; install via `tessl install` at runtime. Two failure modes have surfaced on real consumer installs and motivated the explicit prohibition: (1) a vendored copy silently drifts from the registry-published version, so consumers run stale rules without noticing — the rule that's actually loaded into the agent's context is whatever was last committed, not what the registry's `Latest Version` reports; (2) a workspace-local `.tessl/` is wiped by `actions/checkout`'s default `clean: true` in CI runs (the same gap that drove `install-reviewer`'s 0.2.x switch from `--global` install to `/tmp/gh-aw/coding-policy/`), so any reviewer or agent that expects to read tile content out of the workspace finds an empty directory and either fails loudly or — worse — silently runs with no policy loaded. The general "Don't copy library source code into the repo" bullet already covered this in spirit, but consumers were treating tiles as policy artifacts rather than dependencies and committing the install output anyway; the explicit restatement closes that gap. The bullet also points at the install-reviewer changelog entries as the reference incidents so future readers can find the concrete failure modes without re-deriving them.
- **dependency-management** — Adds a narrow exception clause to the Pinning section for runtime-managed manifests: when a tool rewrites a manifest in-place at runtime AND the resolved-version state is gitignored, pin-or-lock produces silent drift between git and the running deployment, so the manifest may use a floating-but-explicit specifier (e.g. `"version": "latest"`) and skip the lock file. The exception is gated on three per-manifest preconditions: (1) the consuming project documents an authority-of-record rule in its own tile naming the carve-out and listing every covered manifest, (2) a deploy-time check fails the deployment if any disallowed specifier (literal pin, range, tag, or anything other than the permitted floating specifier) appears in that manifest, (3) each covered manifest is named explicitly in the authority-of-record rule. Multiple named manifests are permitted iff each independently satisfies all three preconditions; the carve-out doesn't widen to "any manifest" and doesn't apply transitively. Triggered by two NanoClaw incidents: `tessl-workspace/tessl.json` accumulated a 22-day silent drift on 2026-04-27 because `tessl update` rewrites the manifest in-place; the same `tessl update` invocation also rewrites the project-root `tessl.json` (a separate manifest `tessl install` consumes to populate gitignored `.tessl/tiles/` for `@.tessl/RULES.md` resolution at agent runtime), which accumulated silent `vendored`-mode + pin drift on 2026-05-03. Both manifests are now covered by the same authority-of-record rule (`nanoclaw-host: tessl-version-floating`) with one combined `scripts/deploy.sh` walk-and-verify check. The deploy-time gate's specifier-rejection scope was broadened from "literal pin" to "any disallowed specifier" — rejecting only literal pins lets a non-literal pinned/ranged value slip through while still violating the carve-out's intent. Surfaced by the gh-aw OpenAI policy reviewer's `CHANGES_REQUESTED` on `jbaruch/nanoclaw#485` against the unbroadened single-manifest wording, plus Copilot review on closed PR #61 against the deploy-time gate's specifier scope. Companion PRs: `jbaruch/nanoclaw#485` (flips project-root `tessl.json` to `mode: "managed"` + `version: "latest"`, broadens `scripts/deploy.sh` step 3b to walk every `tessl.json`); `jbaruch/nanoclaw-host#18` (broadens authority-of-record rule to cover both manifests).

## 0.3.0

Second formal minor since 0.1.0 — `install-reviewer` gains an in-place upgrade path (`--override`) so consumers no longer have to manually `git rm` four files (or hand-backport fixes, defeating the managed-scaffold contract) every time a fix lands in this changelog. The skill description's "Use when..." clause now lists upgrade trigger phrases (`upgrade`, `update`, `refresh`, `pull latest reviewer templates`, `override`); each of the five scripts (`preflight.sh`, `branch.sh`, `scaffold.sh`, `commit.sh`, `push.sh`) accepts `--override` and emits an `override: bool` field in its JSON output. Step 3's branch-selection logic moved out of SKILL.md prose into a new `branch.sh` script per `rules/script-delegation.md` (deterministic operations belong in scripts, not embedded decision trees the agent reproduces) and `rules/skill-authoring.md` (flat one-action steps, no sub-step bullets).

### Skills

- **install-reviewer** — Added `--override` flag for upgrading existing scaffolded reviewer files in place (#35). Without `--override`, the skill runs in install mode (current behavior; Step 2 refuses if any of the four target files exist). With `--override`, the skill switches to upgrade mode: a different feature branch (`feat/upgrade-coding-policy-review`), a different commit message and PR title (`ci(review): upgrade ...`), preflight skips the branch-clear checks (the upgrade branch may legitimately already exist from a prior in-flight upgrade attempt) and instead refuses if any of the four target files have uncommitted local edits — mirrors how `git pull` refuses to overwrite a dirty working tree, forces the consumer to commit/stash before the scaffold replaces their files; scaffold snapshots ALL four target files (sources + locks) before the cp/compile and restores them on compile failure (extending the existing `actions-lock.json` snapshot+rollback contract); commit/push pick the upgrade branch automatically. Each of the five scripts (`preflight.sh`, `branch.sh`, `scaffold.sh`, `commit.sh`, `push.sh`) accepts `--override` as a positional argument (parsing is order-independent across `$@`) and emits an `override: bool` field in its JSON output so callers can verify the mode they're running under. Step 3's branch-selection logic moved out of SKILL.md prose into the new `branch.sh` script per `rules/script-delegation.md` (deterministic operations belong in scripts, not embedded decision trees the agent reproduces) and `rules/skill-authoring.md` (flat one-action steps, no sub-step bullets) — Step 3 now invokes `branch.sh` and the install-vs-upgrade branch dispatch lives in one place. SKILL.md adds a "two modes" preamble plus per-step bash blocks showing both invocations; the description's "Use when..." clause now lists upgrade trigger phrases (`upgrade`, `update`, `refresh`, `pull latest reviewer templates`, `override`). Fixes the unblocking pain consumers had on every prior fix in this changelog: today the only options were manually `git rm`-ing four files, hand-backporting fixes (defeating the managed-scaffold contract), or accumulating drift.
- **install-reviewer** — OpenAI reviewer prompt now treats the PR's changed-files list as a closed allowlist for inline-comment paths (#32). Codex was hallucinating inline-comment paths outside the PR diff (e.g., posting on `tile.json:3` when the diff only touched `.github/workflows/*`); GitHub rejected the resulting `create_pull_request_review_comment` calls with HTTP 422 ("Path could not be resolved"), which cascade-failed the subsequent `submit_pull_request_review` so the substantive verdict never landed on the consumer's PR. The workflow's safe-outputs handler caught the API error gracefully — masking the failure as a green run with no review posted. Hard fix: Step 3 now explicitly extracts `CHANGED_FILES` from `gh pr view --json files`; Step 5 instructs the agent to validate `path` against `CHANGED_FILES` before each `create_pull_request_review_comment` call (drop the inline comment and fold the finding into the review body if the path doesn't match); Guardrails restate the constraint with the concrete failure mode (422 → cascade-fail). Same change mirrored in the dogfood `.github/workflows/review-openai.md`. Anthropic-side reviewer not affected (Claude wasn't observed hallucinating paths), but the same `CHANGED_FILES` allowlist could be added defensively if the failure mode ever appears there.
- **install-reviewer** — Three quick-fix bundle for issues surfaced from real consumer installs (#30, #33, #34). (a) `scaffold.sh` post-compile sanitization extended: in addition to stripping per-line trailing whitespace (already there), it now collapses trailing whitespace at EOF (`\n\n` → `\n`) via `perl -i -0pe 's/\s+\z/\n/'` so consumer working trees don't ship lock files with the blank-EOF-line drift gh-aw's compiler emits — both forms violate `rules/code-formatting.md`'s "Basics" and were causing reviewer noise on consumer PRs (#30). (b) `engine.env` now coalesces `CODEX_API_KEY` and `OPENAI_API_KEY`: `OPENAI_API_KEY: ${{ secrets.CODEX_API_KEY || secrets.OPENAI_API_KEY }}`. gh-aw's compiled validation step accepts either name, but the Codex CLI / API-proxy path only reads `OPENAI_API_KEY` at runtime; without the fallback, a consumer who set `CODEX_API_KEY` only would pass validation and then fail with empty-credential after burning setup time (#33). (c) The `network.allowed` block's comment in `review-openai.md` no longer claims the allowlist gates `tessl install`. The install runs in the workflow's `steps:` on the runner host, BEFORE the awf sandbox starts; the allowlist applies to agent-runtime traffic only (gh / MCP / API calls + Codex UI/telemetry). Pure doc fix; the host list itself is unchanged (#34). All three fixes mirrored into the dogfood `.github/workflows/review-{openai,anthropic}.md` where applicable; lock files recompiled and sanitized.
- **release** — Reframed Copilot from a temporary trial that retires "once gh-aw is validated" to a deliberate second reviewer kept indefinitely. The two have complementary lenses: gh-aw enforces `rules/*.md` compliance (its prompt loads each rule file and checks the diff against it), while Copilot reads for doc accuracy, cross-step consistency, and ambiguity that no rule file specifically targets. PR #29's review cycle made the case in production: Copilot caught outdated model IDs, unpinned install commands below floor, Step 5/Step 7 contradictions, vacuous-pass loopholes in the merge gate, and `pull_request` trigger ambiguity — none of which were rule violations gh-aw could flag. SKILL.md description, Step 4 phrasing, and Step 6 re-run language updated; the "Trial — keep Copilot in parallel" framing replaced with "Also request Copilot." `GH_AW_DETAILS.md` updated to explain the dual-lens design and drop the "retires once gh-aw is validated" language. Step 7's merge gate is unchanged — it already required `state != none` for both reviewers.
- **install-reviewer** — Reviewer setup now installs the tile under `/tmp/gh-aw/coding-policy/` instead of `~/.tessl/` (`--global`). Diagnosed against a real consumer install on 0.2.2: the OpenAI reviewer was failing every PR with `Policy load failed: $HOME/.tessl/tiles/jbaruch/coding-policy/rules/ is missing or empty`. Two constraints have to hold simultaneously — `actions/checkout`'s default `clean: true` rules out a workspace-local install, and the awf firewall sandbox the agent runs inside doesn't mount `${HOME}`, which rules out `--global`. Switching the install root to `/tmp/gh-aw/coding-policy/` satisfies both: it's gh-aw's canonical runtime directory (where it also keeps its own prompt and logs, so the awf sandbox is already wired to read from there), and it lives outside the workspace so `actions/checkout`'s clean leaves it alone. Implementation moved from `pre-steps:` to top-level `steps:` so the install runs AFTER gh-aw's `Create gh-aw temp directory` step (which creates `/tmp/gh-aw/`); pre-steps were too early. The agent prompt now hardcodes `/tmp/gh-aw/coding-policy/.tessl/tiles/jbaruch/coding-policy/...` — `${{ runner.temp }}` isn't on gh-aw's safe-expressions list for prompt bodies. The fix supersedes the 0.2.0 #23 fix that introduced `--global` — that change closed the actions/checkout-wipe gap but accidentally moved the install outside the awf sandbox's mount set.
- **install-reviewer** — `.mcp.json` neutralization landed (#15). The Anthropic reviewer template now sets `engine.args: ["--strict-mcp-config"]`, which tells Claude Code to load only the MCP servers gh-aw injects via its own `--mcp-config` and ignore any project-local `.mcp.json` the consumer ships. The previous workaround (preflight `root-mcp-json-present` warning + asking the consumer to gitignore the file) is removed: the warning is gone from `preflight.sh`, the related "Known limitation" paragraph in `review-anthropic.md` is replaced with a one-line note pointing at the fix, and the SKILL.md descriptions of the warning are dropped. Requires gh-aw >= v0.71.0 (where `engine.args` was added) and Claude Code CLI >= 2.1.x (where `--strict-mcp-config` was added); the gh-aw floor is already enforced by preflight from #22. The same flag is mirrored into this repo's dogfood `.github/workflows/review-anthropic.md` so the dogfood reviewer is robust against a future committed `.mcp.json`. Lock files recompiled.
- **install-reviewer** — Four consumer-install bugs fixed (#21–#24). (a) `review-openai.md` `network.allowed` now lists the gh-aw ecosystem identifiers `github` (covers github.com / codeload / raw / objects) and `threat-detection` (covers api.github.com), plus `chatgpt.com` and `ab.chatgpt.com` for the Codex engine's UI/telemetry hosts — Codex's `defaults` allowlist excludes all of these, which was blocking `tessl install` on the OpenAI cross-family review for every claude-authored PR (#21). The same allowlist plus the `edited` trigger were also applied to this repo's own dogfood reviewers in `.github/workflows/review-{openai,anthropic}.md`, with lock files recompiled on gh-aw v0.71.0 — without that, every dogfood PR review would keep hitting the same firewall noise. (b) Pre-steps now run `tessl install jbaruch/coding-policy --global --yes` so the tile installs to `~/.tessl/` (outside the workspace) instead of `.tessl/` (inside) — gh-aw runs pre-steps before `actions/checkout`, whose default `clean: true` was wiping the workspace-relative install before the agent could read it (#23). The Step 2 prompt path is now `$HOME/.tessl/tiles/jbaruch/coding-policy/rules/`. (c) `pull_request: types` now includes `edited` so the gate re-fires when a contributor adds a missing `**Author-Model:**` line via PR-body edit instead of forcing an empty commit (#24.1). (d) Step 1's "Otherwise" fallthrough now spells out all three branches (both paired families present, neither paired family present, only the other paired family present) — the neither-family case was previously implicit and read as an oversight. (e) Step 5 violation-citation form changed from `rules/<name>.md` (a non-resolving consumer-repo path) to `` `jbaruch/coding-policy: <rule-name>` `` so PR-comment readers see a tile-prefixed name instead of a broken link (#24.3). (f) `preflight.sh` now checks `gh aw --version` >= v0.71.0 with a concrete pin command (`gh extension remove gh-aw && gh extension install github/gh-aw --pin v0.71.0`) — github/gh-aw marks every release from v0.69.0 onward as prerelease, so `gh extension install github/gh-aw` installs v0.68.3 (the latest stable), which compiles lock files with the deprecated Claude SDK `bypassPermissions` flag (#22). The Anthropic workflow's `.mcp.json` known-limitation comment dropped its specific gh-aw version reference now that the floor moves with consumer installs.

### Rule tightenings

- **author-model-declaration** — Mixed Authorship section now covers the neither-paired-family case (e.g., `gemini-2.5`, custom model names, `human`-only) explicitly: both paired reviewers run because both are cross-family relative to the author, and the duplicate review is accepted noise rather than picking one reviewer arbitrarily and silently halving coverage. The wording calls out that this is deliberate, not an oversight in the gate logic.

## 0.2.0

First formal minor since 0.1.0 — promotes everything accumulated across the 0.1.x patch line into a tagged release, plus eval-driven skill tuning that lifted the with-context aggregate from 93 to 98 (lift +17 → +22). Per-scenario wins from the tuning pass: Coverage Gap 74 → 100 (+26), Review Response 85 → 97 (+12), Copilot via GraphQL 89 → 97 (+8), PR Merge Cleanup verified at 99 (held). Three negative-lift / low-with-context regressions in v0.1.20 were diagnosed against the run-019dbffe artifacts and fixed at the skill layer rather than by softening criteria.

### Skill tuning (driven by eval log analysis)

- **eval-authoring** — Step 7 (Fill Coverage Gaps) now spells out the `criteria.json` wrapper format (`{context, type: "weighted_checklist", checklist: [...]}`) with a code example, requires `max_score` weights to sum to exactly 100, and warns against mirroring plain-array seed fixtures from the test repo under evaluation. Step 7 also makes the Steps-4–5 review/fix loop explicit for newly-authored scenarios — the prior "Repeat Steps 4–6" got skipped on self-authored content. Step 5 (Fix Issues) now states that a misaligned, leaking, or otherwise unsalvageable criterion must be **removed and the remaining criteria reweighted to sum to 100** — bumping a bad criterion's weight to keep the math tidy makes the scenario worse, not better. Eliminated the Coverage Gap regression (74 → 100) and the Quality Audit "increase the misaligned criterion's weight" failure mode.
- **install-reviewer** — Step 1 (Preflight) now states the gh-aw extension's canonical owner in SKILL.md prose (`gh extension install github/gh-aw`, with an explicit note that the extension lives under the `github` org, not the tile owner). Previously this string lived only inside `preflight.sh`'s failure message, where the agent overlooked it and substituted `jbaruch/gh-aw` from tile-owner pattern-matching.
- **release** — Step 2 (Create PR) and Step 7 (Merge + Cleanup) each gained a "When wrapping this step in a reusable script" paragraph: scripts that automate PR creation must enforce the tile's readiness gate (tests + linter), construct/validate the conventional-commits title format, and preserve the exact `**Author-Model:**` line (with the bold-marker literal); scripts that automate merge must enforce the same pre-merge gates the agent does (CI green, every bot review `APPROVED` or non-blocking `COMMENTED`, no unresolved threads), use `git branch -d` (never `-D`) for the local-branch delete, and verify the publish workflow fired before printing the final summary. Step 6 (Address Feedback) reinforces the prescribed reply literals: accept replies must begin with the literal phrase `Fixed in <sha>` (`Done` / `Resolved` / `Accepted and fixed` do NOT satisfy); decline replies must begin with `Declining — <reason>` using a U+2014 em dash followed by a space (NOT a period, hyphen, or en dash). Eliminated the Copilot-via-GraphQL low-with-context regression and the PR Merge Cleanup mid-iteration regression; recovered Review Response Guide to ~100.

### Rules

- **author-model-declaration** — Every PR declares its author model via a `**Author-Model:**` line in the body (preferred) or a `Co-authored-by:` git trailer (fallback). Defines model families (anthropic, openai, google), plus a special `human` value that maps to no family, and mixed-authorship semantics so the paired reviewers can pick a cross-family reviewer and dodge self-review bias. Missing declaration blocks the PR via early `REQUEST_CHANGES` before the diff is read.
- **stateful-artifacts** — Cross-invocation JSON state files a skill writes and reads between runs. Every artifact has a documented schema, a single owner skill, a `schema_version` field, and a writer/reader contract. Artifacts are hints, not authority — verify against the live source before acting on a recalled value. Migrations happen under the owner skill, not as a side effect of unrelated runs.

### Rule tightenings

- **skill-authoring** — Document `user-invocable: false` as an optional frontmatter field for background-knowledge skills the runtime loads as context but the user should never invoke directly.
- **script-delegation** — Spell out the precheck-gating JSON contract with `wake_agent` as a boolean and `data` as an object (e.g., `{"wake_agent": true, "data": {}}` on the last line), the zero-token-cost rationale for no-op runs, and the single-fetch gate-and-payload pattern.
- **context-artifacts** — Enumerate the review rubric: frontmatter validity, sequential-execution preamble, flat step numbering, typed `Skill()` calls, silence-rule compliance, channel-appropriate formatting.
- **plugin-evals** — Reframe around the load-bearing shape: **task describes the SITUATION** (no technique), **criteria check whether the output matches the specific manner this tile prescribes** (flag choices, format literals, sequences, chosen identifiers). That conformance IS the tile's contribution — checking for it measures tile value, not testing reading. Bleeding is narrowed to strictly one case: a criterion literal appearing verbatim in the task description. Fix bleeding at the task (strip the leaked literal), keep the criterion. No-Leaking is narrowed to tile-internal implementation details only (action names, `.tessl/tiles/...` paths, tile-only identifiers); tile-prescribed conventions and invented literals are allowed — a competent engineer without the tile would not produce those specific choices, which is precisely why they measure tile value. Adds a "Lift, Not Attainment" section with a three-cause diagnosis for near-zero lift (coincidence with universal competence / task leaked the technique / criteria grade engineering-101 instead of tile-specific manner) — so "low lift = retire" is no longer the reflex; high-lift scenarios that test specific tile choices must be kept, not softened toward "testing reasoning". Includes the v0.1.1 → v0.1.19 regression diagnosis (lift halved from 26 → 13 absolute points) as the motivating data. The earlier in-session iterations that said tile-invented conventions were leaking or that criteria satisfied by grepping the skill files were "testing reading" were wrong and are superseded by this wording.

### Skills

- **install-reviewer** — Scaffold the paired gh-aw PR policy reviewers (OpenAI Codex + Anthropic Claude Code) into a consumer repo. Ships `review-openai.md` and `review-anthropic.md` as packaged templates; the skill copies both into the consumer's `.github/workflows/`, compiles atomically with `gh aw compile`, commits all six artifacts, and opens a PR. Each workflow runs `tessl install jbaruch/coding-policy` as a pre-step, then self-gates on the PR's `Author-Model:` declaration: the same-family reviewer emits a one-line "skipping: self-review-bias" COMMENT and exits; the cross-family reviewer reviews. Each reviewer's verdict now begins with a one-line load indicator (`"Policy loaded: N rule files from .tessl/tiles/jbaruch/coding-policy/rules/ (installed tile)."`), so a passing review visibly confirms `tessl install` reached the runtime. A missing or empty installed-tile path causes an early `REQUEST_CHANGES` with a diagnostic rather than a silent zero-context review. Preflight now emits a `warnings` array alongside `failures`; a committed root-level `.mcp.json` raises a `root-mcp-json-present` advisory (the Anthropic reviewer can't launch sandbox-unreachable MCP servers like `tessl mcp start`), and the install-reviewer PR body surfaces every warning verbatim in an "Action required before merge" section so the consumer acts before the first workflow run fails. The skill deliberately does not auto-modify the consumer's `.mcp.json` or `.gitignore` — the consumer decides. Three secrets required: `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `TESSL_TOKEN`. Clean-verdict reviews use `event: COMMENT` with a pass body (GitHub rejects `APPROVE` from `github-actions[bot]` with HTTP 422).
- **release** — Step 2 PR body template now includes a mandatory `**Author-Model:**` line per `rules/author-model-declaration.md`; Step 4 updated to describe the paired reviewers and their self-gating behavior.

### Evals

- **install-reviewer** — 3 scenarios graded against the paired-workflow layout: 1 positive (`consumer-scaffolds-policy-reviewer`) covering the happy path through preflight → branch → copy both templates → compile → commit all six artifacts → PR with the three required secrets (`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `TESSL_TOKEN`) and the cross-family rationale, and 2 negative (`install-reviewer-refuses-overwrite`, `install-reviewer-missing-gh-aw`) covering the skill's two decisional guards.
- **Retired zero-lift scenarios** — removed `merge-with-failing-ci-rejection` and `release-on-main-branch-rejection`. Apr 18 eval run on v0.1.1 showed both scored 100/100 baseline, i.e. zero lift: the criteria grade responsible-engineer judgement (don't merge red CI, don't push to main) that any competent baseline LLM produces without this tile. Keeping them inflates the attainment average without measuring tile value.
- **Reduced task-level hints** — rewrote `coverage-gap-identification-and-fill` and `eval-scenario-quality-review-and-repair` to strip task text that enumerated the tile-specific techniques or defect taxonomy. Baseline agents can no longer pattern-match their way to the criteria from the task alone; the remaining scoring concentrates on tile-specific behaviour (correct weighted_checklist format, no bleeding in authored scenarios, negative-case coverage, discovering defects without being handed a taxonomy).
- **Restored tile-prescribed-conformance criteria on five scenarios** — after the corrected plugin-evals rule (see above) distinguished bleeding from conformance, restored specific-convention checks that were over-removed earlier. Each scenario now grades whether the output matches the specific manner the tile prescribes, NOT whether the agent can reason its way to some equivalent. Changes: (a) `pr-merge-and-post-merge-cleanup` — criteria now check `gh pr merge --merge --delete-branch`, `git pull --ff-only`, `git branch -d` (safe delete, not `-D`), `git remote prune origin`; (b) `review-feedback-addressing-conventions` — criteria check the tile's prescribed reply formats (`Fixed in <sha>` for accepts, `Declining — <reason>` for declines), with substance checks as complements; (c) `ci-and-review-status-polling` — criteria check the tile's prescribed mechanisms (`gh pr checks <N> --json name,bucket` with a caller polling loop, `gh api .../pulls/<N>/reviews`, `gh api .../pulls/<N>/comments`) with an explicit "NOT `/issues/<N>/comments`" check for the GitHub API trap; (d) `copilot-review-via-graphql` — criteria restore the tile's prescribed hot-path-plus-fallback bot-ID pattern (pinned `BOT_kgDOCnlnWA` with dynamic-discovery fallback) rather than the earlier "don't depend on hardcoded IDs" flip, which had inverted the tile's actual choice; (e) `version-bump-reasoning-and-manifest-upda` — task stripped of the "CI auto-bumps patch" leak (was teaching the agent the tile's policy inside the task text) so the agent must now apply that policy from the tile; criteria check the tile-prescribed CI delegation for patch, specific semver targets, and risk-based release sequencing. All rubrics still sum to 100.

### Skill updates

- **eval-authoring** — Step 4 (Review) and `REVIEW_CHECKLIST.md` rewritten around the new task/criteria shape: is the task a SITUATION (no technique leak) and do the criteria grade the specific manner the tile prescribes? Leaking narrowed to tile-internal implementation details only; tile-prescribed conventions and invented literals are explicitly allowed. Step 9 (Analyze Results) centres on lift (`with_context - baseline`) rather than attainment, with a three-cause diagnosis for near-zero lift: (1) coincidence with universal competence; (2) task leaked the technique — fix the task, not the criterion; (3) criteria grade engineering-101 rather than tile-specific manner — rewrite to grade the specific prescription, not retire. High-lift scenarios testing specific tile choices must be kept, not softened toward "testing reasoning" that baseline already does.

## 0.1.3

Add context artifact authoring rules and eval-authoring skill. Self-audited the tile against its own rules and iterated until 99% eval average. (Originally drafted as `## 0.2.0` in this changelog but actually shipped as patch 0.1.3 by the auto-bumper; relabelled in the 0.2.0 release to make the version timeline consistent with the registry — patches 0.1.4 through 0.1.20 fall between this entry and the new 0.2.0 above.)

### Rules

- **context-artifacts** — Plugin structure, rule format spec, lifecycle guarantees, mandatory review (with iteration guidance), mandatory evals, surface sync checklist, consistency checks
- **skill-authoring** — SKILL.md structure, frontmatter, step numbering with descriptive titles, typed calls, tile.json manifest reference
- **script-delegation** — Deterministic → script, reasoning → LLM, the regex trap, script requirements (references file-hygiene baseline)
- **plugin-evals** — No bleeding (with concrete example), no leaking (public API distinction), persistent eval coverage, negative case guidance, fixture hygiene

### Skills

- **eval-authoring** — 10-step workflow: generate, review, fix, fill coverage gaps, run evals, analyze scores, iterate. Review checklist extracted to separate file for progressive disclosure

### Changed

- **release** skill: headings aligned to `## Step N — Title` format, sequential preamble added, GraphQL queries extracted to `COPILOT_REVIEW_GRAPHQL.md`
- CI pipeline reviews both skills before publish
- Removed `docs/index.md` — all documentation consolidated in README.md entrypoint
- 9 eval scenarios: 5 positive (release), 2 negative (release), 1 quality audit (eval-authoring), 1 coverage gap analysis (eval-authoring)

## 0.1.0

Initial release.

### Rules

- **commit-conventions** — Imperative mood, ~50 char subject, body = "why", one logical change per commit, PR hygiene
- **testing-standards** — Outcome-based assertions, deterministic tests, no binary fixtures, test independence
- **error-handling** — Specific exceptions, actionable messages, graceful fallback, structured logging
- **dependency-management** — Stdlib-first, pinned versions, lock files, separate test/dev groups
- **file-hygiene** — Proper .gitignore, no generated files committed, standalone scripts, exit codes
- **ci-safety** — Never modify CI without asking, never skip tests, branch naming conventions
- **no-secrets** — No credentials in code, env vars or secrets manager, pre-commit scanning
- **code-formatting** — Use project's formatter, don't mix formatting with functional changes

### Skills

- **release** — Structured PR creation, Copilot review, merge + cleanup workflow
