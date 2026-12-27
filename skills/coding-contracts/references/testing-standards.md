# Testing Standards

## Scope

- Governs code the project ships: the published artifact, everything CI builds from it, and the tests covering both
- Narrow exception for an instrument tree.
- Instrument tree: code whose OUTPUT is the deliverable, read by a human (live-upstream probes, reverse-engineering scratch, one-off measurement scripts)
- An instrument tree falls outside this rule in full — every section below, not Coverage alone
- Preconditions (all required):
  1. Packaging configuration excludes the tree from the shipped artifact
  2. No shipped module imports from the tree
- A module the published artifact reaches does NOT qualify, whatever directory holds it
- "It is scratch" does NOT qualify on its own — both preconditions are required
- Every other tree in the repo follows this rule in full

## Coverage

- Every module gets tests — no untested code ships (narrow exception: Platform-Bound Untestable Carve-Out below)
- Test file naming follows the project's convention (e.g., `test_*.py`, `*.test.ts`, `*_test.go`)

## Platform-Bound Untestable Carve-Out

- Narrow exception for code that cannot execute on the project's CI runners
- Applies when the code drives an external desktop app, OS-level automation, or a proprietary runtime the runners cannot host (VBA macros driven via AppleScript against Microsoft PowerPoint, GUI automation gated on OS consent)
- Preconditions (all required):
  1. The deterministic, CI-runnable pieces are unit-tested. Only the genuinely-unhostable layer is exempt
  2. A manual validation procedure for the exempt layer is documented — what to run, what to observe, what counts as a pass
  3. Existing project documentation identifies the exempt interaction layer and its validation procedure
- "Hard to install in CI" does NOT qualify — install the tool and test it per `rules/ci-safety.md` Install, Don't Skip
- Every other module still ships tests that run in CI

## Assertions

- Assert **outcomes**, not implementation details
- Test what the code does, not how it does it
- If an internal refactor breaks your tests, the tests were testing the wrong thing

## Merit

- Applies when adding a test, reviewing one, or judging one for deletion
- Each test protects against a plausible bug no other test catches
- Merit question: if this test were deleted, could a real, plausible bug ship undetected by the remaining tests?
- Asserting real behavior does NOT establish merit on its own
- Redundant unless it alone catches a plausible bug:
  - another variant of an already-covered refusal or error path
  - a wording or golden-byte pin with no documented contract
  - a test of a private helper the public path already exercises
  - a test of test fakes, helpers or harnesses
  - a unit test and an end-to-end test of the same path
- Table-driven tests carry one row per distinct outcome or plausible bug, not one per input variant
- A fixture contains the exact input that separates the correct code from the plausible bug it guards: the matched literal, prefix or boundary value

## Vacuous Tests

- A test that passes whether or not the behavior works is a defect
- Every assertion must be reachable and able to fail
- Vacuous patterns:
  - asserting a fake's counter that nothing increments
  - a fake that never invokes the callback, so a fallback path runs instead
  - a stress or concurrency test that passes with zero successful operations
  - a table row whose expected early failure leaves a later check unreachable

## Mutation Proof

- Prove a coverage claim by mutation: break the cited production behavior and show the claimed test fails
- Delete or consolidate a test on a covered-elsewhere claim only when a named surviving test fails under a mutation of the behavior the deleted test covered
- A vacuous test, or a test of removed behavior, needs no mutation proof to delete
- "Covered elsewhere" without that mutation result does NOT qualify
- An audit verdict does NOT qualify on its own
- A restored or added regression test must fail under the mutation of the bug it guards
- When a reviewer names a mutation, prove the test against that mutation. A different mutation does NOT qualify
- Record each mutation and the test that failed under it in the PR
- A reviewer authorized to run code and create temporary files outside tracked paths reproduces at least one mutation per deletion claim, using a mechanism that leaves tracked files unchanged, such as a build overlay
- Every other reviewer checks that each recorded mutation breaks the exact discriminator the deleted test asserted
- A recorded mutation that fails some test without breaking that discriminator does NOT qualify
- Revert every mutation. Never commit one

## Cost

- Use the smallest fixture that crosses the boundary under test
- Keep a large N only where N itself is the boundary under test
- Build an expensive immutable artifact, such as a CLI binary, once per test process
- No production code whose only consumer is tests
- Prefer a plain parity or table check over static-analysis or meta-test machinery

## Determinism

- Tests must be deterministic — no self-generated random test data (narrow exception: Seeded Property-Based Test Carve-Out below)
- Provide fixed test data; never let runtime randomness generate or shape the test's inputs
- No dependence on the current date or wall-clock time — no `today`, runtime `now()`, or hardcoded future dates in assertions or fixtures (narrow exception: Live-Upstream Future-Date Carve-Out below)
- Control the clock: inject or freeze "now" (a passed-in reference date, a mocked time source, freezegun) so a test green today is green every day
- Compute relative dates from a fixed injected reference, never from the real clock at run time
- Fixed past dates as fixtures are fine — the ban is on time-relative values that rot as the run date advances
- A shipped bounded classifier is stubbed or replayed from recorded fixtures, never called live in a test
- Flaky tests are bugs — diagnose the root cause, don't retry and hope

## Live-Upstream Future-Date Carve-Out

- Narrow exception for suites exercising a live external service that rejects past-dated inputs (flight search, hotel booking, event scheduling)
- Versioned fixture files, prompt fixtures included, may pin explicit future dates
- Assertions compare against the pinned fixture dates — never against fresh future-date literals
- Preconditions (all required):
  1. Each pinned date is a literal in a versioned fixture — never computed from the run-time clock
  2. The owning repo documents the refresh cadence and refresh procedure
- A pinned date aging into the past is a fixture refresh under the documented cadence — never an inline patch during unrelated work
- Every other suite still bans future dates and time-relative values

## Seeded Property-Based Test Carve-Out

- Narrow exception for property-based tests whose generated inputs come from a pinned seed
- Applies when a generative testing library (kotest property tests, Hypothesis, fast-check, QuickCheck) explores many cases per run under a fixed seed
- Preconditions (all required):
  1. The generator uses a fixed reproducible seed
  2. Generation is bounded and reproducible
  3. No uncontrolled randomness selects or shapes inputs
- Every other case still follows Determinism: unseeded or unbounded generation and uncontrolled randomness selecting or shaping inputs stay forbidden

## Fixtures

- No binary fixtures checked into the repo
- Build test data programmatically in test setup/fixtures (narrow exception: pinned future-date fixture files under the Live-Upstream Future-Date Carve-Out above)
- For binary files that can't be built programmatically, download them from a URL during test setup

## Independence

- Each test must run independently — no shared mutable state between tests
- Test order must not matter
- Tests must be parallel-safe: no fixed ports, shared temp paths, shared databases or process-global state; take a free port (bind port 0), a per-test temp directory and per-test resources
- Clean up after yourself: temporary files, database state, mock patches

## Parallelism

- Run the suite in parallel across the CPUs its CI runner grants, for example `pytest -n <cpus>` with pytest-xdist, `node --test --test-concurrency=<cpus>` or `go test -p <cpus>`
- Take the worker count from the runner's CPU quota (its cgroup limit or declared runner size), never the host's core count; inside a CPU-capped container auto-detection such as `pytest -n auto` reads the host's cores
- Declare the parallel runner plugin as a dev dependency under `rules/dependency-management.md`
- A suite or test kept serial states its reason next to the setting, such as an external resource that cannot be isolated per worker
