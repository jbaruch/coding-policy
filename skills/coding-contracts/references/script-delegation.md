# Script Delegation

## The Core Principle

- Reusable deterministic logic → script. A fixed answer set read by meaning → bounded classification. Everything else requiring reasoning → skill/LLM
- If the logic can be expressed as a pure function with known inputs and outputs, it's a script
- If the answer is one of a fixed enumerated set, picking it requires reading meaning, and the question's input carries everything the answer depends on, it's a bounded classification
- Any other question requiring judgment, synthesis, or context-dependent decisions stays in the skill

## What Belongs in a Script

- Database queries, math operations, file parsing
- JSON normalization, fixed-logic API polling, data transformation
- Any operation where the same input always produces the same output

## What Stays in the LLM

- Synthesis across multiple sources, language generation
- Branching decisions that require situational context the question's input does not carry
- Open-ended answers that depend on understanding intent

## Existing Tools and Presentation

- Use an existing authorized tool directly for one-off work. Its access checks and workflow still apply.
- Narrow exception to the deterministic-logic principle for presentation in an existing model-rendered flow: headings, grouping adjacent rows for display, suppressing repeated labels or links, and wording may stay with the model.
- In that presentation, keep the underlying returned data and its order unchanged; introduce no stored shape, state, authority or side effect.
- New provider integration code, deterministic multi-step orchestration, data parsing, calculations and reusable machine-readable transformations belong in scripts.
- Add a rendering helper for demonstrated rendering errors or sufficient repeat cost, under `rules/simplicity.md`.

## Bounded Classification

- The answer is one of a fixed list, and picking the right one takes reading meaning rather than computing a value
- The question's input carries everything the answer depends on
- One of the allowed answers is "not enough evidence to tell"
- When it answers that, the question goes to the reasoning round instead
- An unavailable classifier or an answer outside the list takes the same path, never a retry into another answer
- Standing operator approval names the question/model versions, score field, thresholds and answer-to-action mapping
- For new approvals, cite the approving issue and question version beside the question constant
- Existing operator rulings in linked PRs or issues remain valid when they cover the same bounds
- Within that approval, route directly: skip reasoning, mark handled or message the operator's own chat without per-item model review
- A script applies thresholds to the approved probability or API confidence field
- Unapproved labels may add reversible gates; they never remove gates, approve, accept or skip checks
- A reversible gate is a recorded obligation that a recorded clear removes
- Classification approval waives no unrelated required gate and authorizes no third-party communication, data deletion or merge

### Question Quality

- Applies to every bounded classifier (e.g., Jev/TypeSafe): writers meet it before writing a question, and reviewers check it on every new or changed question, input, option set, fallback and threshold
- A question written or reviewed only "as written" does not meet it

#### Inputs

- Inputs carry the evidence a person would decide from
- Resolve references, e.g., a `Skill(...)` call to that skill's description
- Include the tools or actions involved, the full text up to a stated bound, the surrounding conversation or thread, and owner context where relevant
- A thin snippet (author and text, title and location, source and notice, a prompt excerpt) fails this check

#### Option Descriptions

- Each option states a real criterion: the work it fits, observable signals, 2–3 concrete examples and explicit exclusions
- A one-line label fails this check

#### Option Set

- One choice question covers the real decision space, never chained yes/no questions or a collapsed subset
- Keep distinct outcomes distinct, e.g., "no request", "can't tell" and "answered"
- Offer every allowed answer, e.g., every model a tier picker may select

#### Unsure and Unavailable

- An explicit "unsure" option names which reasoning round it enters (Bounded Classification above): the reasoning model, the main agent or the operator
- Low-confidence and invalid answers take the same route, recorded, never silently defaulted
- An unavailable classifier has a defined, recorded fallback that is never silent and never drops work
- Never cache an outage verdict as a real answer

#### Cutoffs

- Fix option descriptions and inputs before moving a cutoff, and never tune a cutoff to manufacture picks
- Document each cutoff's rationale beside its constant

#### Replay and Audit

- Before a changed question goes live, replay the old and new versions on recorded real cases and review every flipped answer
- Existing integrations are audited against these checks, not only new ones
- Classify each finding under `rules/review-severity.md`; fixing one outside the current task follows `rules/boy-scout.md` and the owning repository's authorization
- Example failure: inputs of only prompt, schedule type and a script flag, with one-line option texts, made a model-tier picker choose only the cheapest model or "unsure" across 23 real scheduled tasks (jbaruch/nanoclaw#1940)

## The Regex Trap

- Parse known producer fields with bounded, documented assumptions. Reject input outside the known field shape.
- A weekly reset field that omits the year may use the current host year and roll into January only within the weekly horizon.
- Leave unstructured dates and ambiguous meaning to the model. Use bounded classification when the answer set is fixed.

## Scripts Are Real Files

- Scripts are executable files that live in the plugin (e.g., `scripts/request-review.sh`) — not code blocks in SKILL.md for the agent to copy-paste
- The skill references the script and runs it; the script does the work
- Code blocks in SKILL.md are for showing the agent what command to run, not for embedding logic the agent should reproduce character-by-character

- Narrow exception for the installed-plugin bootstrap.
- Applies only to command blocks in `skills/release/SKILL.md`, `skills/release/references/*.md`, `skills/adopt-fork-pr/SKILL.md`, `skills/onboard-repo/SKILL.md`, and `skills/migrate-to-plugin/SKILL.md`.
- Preconditions (all required):
  1. The block initializes `KS` to `.tessl/plugins/jbaruch/coding-policy/skills/<name>/`, with `<name>` the co-shipped skill invoked by that block
  2. The inline branches are exactly three: a directory test on `KS` falling back to the same path under `$HOME`, a second directory test, and one `case` on `git config --get remote.origin.url`
  3. The `case` selects `skills/<same-name>/` only on a whole-string match against an enumerated set: `git@github.com:jbaruch/coding-policy`, `https://github.com/jbaruch/coding-policy` and `ssh://git@github.com/jbaruch/coding-policy`, each with or without `.git`
  4. No accepted pattern carries a wildcard; every other origin, or none, exits non-zero with an instruction to run `tessl install jbaruch/coding-policy`
  5. The block invokes only co-shipped scripts through quoted `$KS` paths with an explicit interpreter; each independent call repeats the bootstrap
  6. Bootstrap performs no writes, network access, permission changes, sourcing, or evaluation of repository-controlled code
  7. All work after root selection stays in the invoked script; no inline business logic, loops, or additional selection heuristics
  8. `scripts/tests/test_skill_bootstrap.py` checks every covered block and executes fixtures for local precedence, global fallback, clone fallback, impostor refusal, missing installs, spaces, and mode-0644 scripts
  9. ACR consumers use the renderer's owned native skill directories with the same trailing slash and lookup branches
- Every other command block follows Scripts Are Real Files unchanged.

## Script Requirements

Scripts follow the baseline in `rules/file-hygiene.md` (exit codes, stderr, idempotency) plus these requirements:

- **JSON-producing**: output a program or agent parses or branches on is structured JSON, not prose
- **Human-read documents**: a script whose output a person reads verbatim — a Markdown dashboard, an issue body, message text — prints that document, and its header states the format
- **Self-error-handling**: exit non-zero on failure, write a diagnostic message to stderr
- **Single-purpose**: one script does one thing — compose scripts, don't build monoliths

- Narrow exception for locating another plugin's skill script or relying on another plugin script's non-JSON stdout.
- Applies to an installed plugin or a plugin authored in its own verified repository.
- Preconditions are binding: read `skills/release/references/script-output-contracts.md` Scoped Plugin Contracts before relying on it.
- A script that calls its runtime's interfaces — host IPC task files, MCP tools, a provider API — is integration code: it reads and writes each interface in the shape the interface owner's contract and tests define.
- Every other command block follows Scripts Are Real Files and Script Requirements unchanged.

- Narrow exception for `skills/release/registry-baseline.sh` and `skills/release/confirm-tessl-landed.sh` version or verified baseline stdout.
- Applies when the wrapper's whole output becomes the next gate's version or baseline argument
- Preconditions are binding: read `skills/release/references/script-output-contracts.md` Version Stdout before relying on it.
- Every other release script retains the JSON-producing requirement

- Narrow exception for `skills/release/lib/bounded-run.sh` pass-through stdout.
- Applies when a caller runs a script or an existing third-party tool under a wall-clock budget
- Preconditions are binding: read `skills/release/references/script-output-contracts.md` Bounded Runner Stdout before relying on it.
- Every other skill script retains the JSON-producing requirement

## Precheck Gating

- For scheduled or recurring tasks where most runs are no-ops, have the script produce a last-line JSON payload such as `{"wake_agent": false, "data": {}}`; `wake_agent` is a boolean and `data` is an object
- The scheduler runs the script first and only wakes the agent when `wake_agent` is `true`
- `data` carries the inputs the agent will need if it does wake; a single precheck run gates activation *and* supplies the payload
