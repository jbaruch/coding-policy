# Combined installed-context acceptance (#642)

This is an acceptance record for the coordinated coding-policy, nanoclaw-host
and nanoclaw-admin task-contract extraction. It adds no session-start accounting
phase. Live NanoClaw registrations, runtime files, owner state and cadences were
not changed.

## Representative installation

Use an owned disposable directory and real Tessl installs for Claude Code.
Include coding-policy, nanoclaw-host, nanoclaw-admin, herdr-policy and
good-oss-citizen together. Keep the same project instruction entry point and
normal user instruction imports in both fixtures. Disable hooks for the probe;
never copy credentials, private transcripts or operational state.

The matched baseline used coding-policy 0.5.8, nanoclaw-host 0.1.89,
nanoclaw-admin 0.1.570, herdr-policy 0.16.2 and good-oss-citizen 1.1.12.
The candidate fixture installed the changed first three plugins from their
isolated source checkouts with `tessl install --agent claude-code --yes file:<path>`.
The other plugin trees and generated root instruction index stayed present.
The final refresh includes the two host authority rules added during review. Candidate manifest versions alone are not publication evidence.

## Native results

Observed with Claude Code 2.1.310, Haiku 5.5, low effort:

| Observation | Matched baseline | Candidate |
| --- | --- | --- |
| Startup warning | 90 files, 258.9k characters, over 150.0k | No warning |
| Native `/memory` imported-file inventory | 90 instruction files | Same 90 paths; detail references absent from startup |
| Native `/context` memory estimate | 97.2k tokens | 50.4k tokens |
| One-turn READY probe input + cache tokens | 107,456 | 60,408 |
| READY probe output | 4 tokens, success | 4 tokens, success |

The candidate's raw decoded import-graph total is 141,979 characters, including
frontmatter. This is a conservative upper bound with 8,021 characters of
headroom. Claude's native warning strips rule metadata; its count differs from
raw file sizes. The bound was checked against the actual native inventory,
not coding-policy's source rule directory alone.

The one-turn probes used the same prompt and flags, normal instruction discovery,
`--no-session-persistence`, disabled hooks, no browser, no MCP services and no
built-in tools. Each returned READY on the configured subscription. The reported
input sum includes input, cache creation and cache read counters. Cache placement,
cost and timing differ between calls; this record makes no remaining-quota,
latency or instruction-omission claim.

## Required policy loading

A separate read-only native probe selected a synthetic task and stopped before
provider access. Its tool trace read the applicable installed rule router, then
that router's full co-shipped reference. It loaded no unrelated detail reference.
The run succeeded without a provider operation or a write tool.

All 43 extracted original rule bodies were compared byte-for-byte with their
binding references: 13 coding-policy, 19 host and 11 admin. The four legacy admin session-state, cadence-lock, event-filter and timezone
contracts remain unchanged at their original startup rule paths. The compact startup
rules preserve the applicable role, ownership, credential, approval and failure
boundaries. Missing references stop the affected action. References load by
explicit reads; `@` imports would restore the startup load and are forbidden.

## Centralized Required Read (#833), 2026-11-16

Thirteen full-contract routers dropped their per-router reader bullets. The new
always-loaded `rules/required-read.md` states those directives once. This probe
covers coding-policy alone. The other four plugins above were not changed.

A fresh disposable fixture installed candidate d9825096 (coding-policy 0.10.14)
with Tessl CLI 0.119.0 and
`tessl install --agent claude-code --yes file:<path>`. The installed `rules/`
and `skills/` trees matched the source byte for byte. Observed with Claude Code 2.1.326, Haiku 5.5, low effort:

| Observation | Result |
| --- | --- |
| Native `/context` memory inventory | All 27 coding-policy rules, including `rules/required-read.md`; no reference file |
| One-turn READY probe input + cache tokens | 23,852 |
| READY probe output | 4 tokens, success |
| Task-selection tool trace | `rules/ci-safety.md`, then all of `references/ci-safety.md` |

The READY probe used `--no-session-persistence`, disabled hooks, no MCP services
and no built-in tools. Unrelated user-level instruction files also loaded
through normal discovery.

The read-only task-selection probe allowed only `Read`. Its synthetic task was
authoring a commit message. The prompt asked for the governing rule file to be
opened first, without naming it or its reference. The trace read the
commit-conventions and ci-safety routers. It then read the whole ci-safety
reference without offset or limit, and no other reference. An earlier run
without the open-first request read the same whole reference directly from the
natively loaded router. No instruction file `@`-imports a reference. Neither run
made a write.

Contract retention: twelve routers equal their prior text minus the five reader
bullets. The context-writing-style router also rewrote its carve-out section.
Every router keeps its Required Read trigger and Boundary. The only reference
change is one added Structure line in `references/context-writing-style.md`.
Both `.tessl-plugin/plugin.json` and `agent-plugin.yaml` package
`rules/required-read.md` and `skills/coding-contracts`, which holds all thirteen
router references. The fixture was removed after the run.

## Operating-cost router (#967), 2026-12-15

Adds the always-on `rules/operating-cost.md` router and moves
reviewer-feedback-reading's Independent Review Context into its reference. This probe
covers coding-policy alone.

A fresh disposable fixture installed the candidate's `rules/` and `skills/` trees
with Tessl CLI 0.129.0 and `tessl install --agent claude-code --yes file:<path>`.
The installed trees matched the source byte for byte. Observed with Claude Code
2.1.345, Haiku 5.5, low effort:

| Observation | Result |
| --- | --- |
| Native `/context` memory inventory | All 28 coding-policy rules, including `rules/operating-cost.md`; no reference file |
| One-turn READY probe input + cache tokens | 16,483 |
| READY probe output | 4 tokens, success |
| Cost task-selection tool trace | `rules/operating-cost.md`, then all of `references/operating-cost.md` |
| Evidence-reuse task-selection tool trace | `rules/reviewer-feedback-reading.md`, then all of `references/reviewer-feedback-reading.md` |

Both read-only task-selection probes allowed only `Read` and asked for the
governing rule file to be opened first without naming it. Each read the whole
reference without offset or limit, and no other reference. Neither made a write.

Contract retention: the moved Independent Review Context section is byte-identical
to its prior rule text. The router keeps its Required Read trigger and Boundary.
Both `.tessl-plugin/plugin.json` and `agent-plugin.yaml` package the new rule and
`skills/coding-contracts`. The Codex-rendered AGENTS.md is 23,851 bytes, under
Antigravity's 24,000-byte limit. The fixture was removed after the run.

Adds the always-on `rules/documentation.md` and widens the
`context-writing-style` router's activation to reviewing, moving, judging,
debugging and auditing rules (#978). This probe covers coding-policy alone.

A fresh fixture installed the candidate head with Tessl CLI 0.130.0 and
`tessl install --agent claude-code --yes file:<path>`. The installed `rules/`
and `skills/` trees matched the source byte for byte, apart from an untracked
`__pycache__`. Observed with Claude Code 2.1.345, Haiku 5.5, low effort:

| Observation | Result |
| --- | --- |
| Startup inventory | All 29 coding-policy rules imported through `.tessl/RULES.md`, including `rules/documentation.md` and `rules/context-writing-style.md`; no reference file |
| Documentation rule loaded | A no-tool probe quoted its first bullet verbatim |
| One-turn READY probe input + cache tokens | 16,497 |
| READY probe output | 4 tokens, success |
| Rule-audit task-selection tool trace | `rules/simplicity.md`, then all of `references/context-writing-style.md`, then simplicity's own calibration reference |
| Rule-writing task-selection tool trace | All of `references/context-writing-style.md`, then all of `references/rule-frontmatter.md` |

Both probes allowed only `Read`, named the installed rules directory but not
the governing rule, and made no write. Each read the writing-style reference
whole, without offset or limit.

Contract retention: the eight router preconditions are retained verbatim under
the reference's Moving a Contract to a Reference section, and the carve-out
format under Carve-outs. The owner-authorized removals are the word and
punctuation bans and the section and line budgets. Style findings are advisory.
Both `.tessl-plugin/plugin.json` and `agent-plugin.yaml` package the new rule.
The Codex-rendered AGENTS.md is 23,868 bytes, under Antigravity's 24,000-byte
limit. A fixture under the session's temporary directory loaded no project
instructions (READY 4,351 tokens), so the probe ran from an owned directory
under the home directory. The fixture was removed after the run.

## Repeating acceptance

Rebuild fresh disposable installations from the exact candidate artifacts.
Observe native startup, `/memory` and `/context` before any task. Run a
no-action READY request to verify the provider path independently. Run a
separate read-only task-selection case and inspect its tool trace for the
required full reference read. Unset `CLAUDE_CODE_DISABLE_CLAUDE_MDS` and
`CLAUDE_CODE_SAFE_MODE` for probes started from inside another Claude Code
session. With them inherited, project instructions did not load and READY still
succeeded. Confirm both distribution manifests still package each target. Retain
aggregate results only in public evidence; keep private source content and raw
local probe logs out of public reports. Stop each disposable session and remove
its owned fixture when the release verification is complete.
