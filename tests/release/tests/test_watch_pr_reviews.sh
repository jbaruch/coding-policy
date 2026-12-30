#!/usr/bin/env bash
# Outcome-based tests for watch-pr-reviews.sh.
#
# Covers the behaviors the watcher promises:
#   1. Ready on first poll — mergeable, CI success, both bots posted, the policy
#      reviewer and Claude not CHANGES_REQUESTED → "ready", exit 0.
#   2. Deferred ready — first snapshot pending (one bot not yet posted), a
#      later snapshot ready → polls, reaches "ready", exit 0.
#   3. Both-bots-required — a lone codex verdict with claude still "none"
#      is NOT ready (proves the watcher waits for the full merge-gate set,
#      not the first verdict to land).
#   4. Zero inline comments is still ready — a clean verdict with no inline
#      comments is complete; the watcher does not wait for comments.
#   5. ci "none" can be ready with merge state CLEAN.
#  5b. ci "none" with merge state BLOCKED stays pending even with both reviews.
#   6. changes_requested — the policy reviewer's CHANGES_REQUESTED is terminal.
#  6b. Claude blocking — a Claude CHANGES_REQUESTED gates independently.
#   7. ci_failure — a failed check is terminal.
#   8. dirty — CONFLICTING mergeability is terminal.
#   9. pending_at_budget — every poll pending → exit 1, snapshot preserved.
#  10. Arg-count validation → exit 2 with usage.
#  11. Env-var validation — INTERVAL=0 and INTERVAL>BUDGET → exit 2.
#  12. Poll failure → exit 2.
#  13. Non-JSON snapshot → exit 2.
#  14. A PR event wakes the watch; without one it re-reads at the interval.
#  15. A listener that cannot attach warns and leaves the interval re-read.
#      One that stops after attaching warns once and does the same.
#      The watch deletes its own subscription. At the account limit it deletes
#      this script's subscriptions of merged PRs, then tries once more.
#  16. UNKNOWN mergeability, which sends no event, is re-read early.
#
# Approach mirrors test_resolve_publish_run.sh: source the script (the main()
# guard prevents auto-run) and override `fetch_snapshot`, `sleep` + `gh`. Because
# main() runs fetch_snapshot inside a command substitution (its own subshell),
# "which call is this" can't live in a shell variable — state lives in a
# tempfile the mock appends to and indexes into for each call's queued
# snapshot.
#
# Run: bash skills/release/tests/test_watch_pr_reviews.sh
# Exit 0 on all-pass; non-zero with a per-test diagnostic on failure.

# shellcheck disable=SC2329  # test cases run indirectly via run() ("$@" dispatch); shellcheck cannot trace dynamic invocation
set -uo pipefail

SCRIPT="$(cd "$(dirname "$0")/../../../skills/release" && pwd)/watch-pr-reviews.sh"
[[ -f "$SCRIPT" ]] || { echo "fatal: watch-pr-reviews.sh not found at $SCRIPT" >&2; exit 2; }

command -v jq >/dev/null 2>&1 || { echo "fatal: jq is required to run these tests" >&2; exit 2; }

# Fast, deterministic loop knobs. Call counts and exit codes are asserted,
# not wall-clock timing.
export WATCH_PR_REVIEWS_INTERVAL_SEC=1
export WATCH_PR_REVIEWS_BUDGET_SEC=3

# shellcheck disable=SC1090  # ShellCheck cannot resolve the dynamically constructed source path.
source "$SCRIPT" || true
set +e

FAIL_COUNT=0
PASS_COUNT=0

TMPDIR_TEST=$(mktemp -d -t watch-pr-test.XXXXXX)
# Named handler ending `return 0`, not a bare `trap 'rm -rf ...'`: the
# EXIT trap's final command status becomes the process's exit status, so
# a failed cleanup would turn an all-green run non-zero and flake CI
# (rules/error-handling.md Shell Error Handling).
cleanup_tmp() {
  if [[ -n "${TMPDIR_TEST:-}" ]]; then
    if ! rm -rf "$TMPDIR_TEST"; then
      echo "warning: could not remove temp dir ${TMPDIR_TEST} — remove it by hand" >&2
    fi
  fi
  return 0
}
trap cleanup_tmp EXIT
export MOCK_CALLS_FILE="$TMPDIR_TEST/calls"
export MOCK_QUEUE_FILE="$TMPDIR_TEST/queue"

assert_eq() {
  local label="$1" expected="$2" actual="$3"
  [[ "$expected" == "$actual" ]] && return 0
  echo "    FAIL: ${label}: expected '${expected}', got '${actual}'" >&2
  return 1
}

run() {
  local name="$1"; shift
  if "$@"; then
    PASS_COUNT=$((PASS_COUNT + 1)); echo "  pass: $name" >&2
  else
    FAIL_COUNT=$((FAIL_COUNT + 1)); echo "  FAIL: $name" >&2
  fi
}

# Override the snapshot source: return the next queued snapshot verbatim.
# A line "POLLFAIL" makes the mock exit non-zero (poll-pr-reviews.sh error);
# a line "GARBAGE" returns non-JSON. Records each call so tests can count polls.
fetch_snapshot() {
  echo "call" >> "$MOCK_CALLS_FILE"
  local n; n=$(wc -l < "$MOCK_CALLS_FILE" | tr -d ' ')
  local line; line=$(sed -n "${n}p" "$MOCK_QUEUE_FILE")
  # After the queue is exhausted, keep returning the last line so a
  # pending-forever queue drives the budget path deterministically.
  [[ -z "$line" ]] && line=$(tail -n 1 "$MOCK_QUEUE_FILE")
  case "$line" in
    POLLFAIL) return 1 ;;
    GARBAGE)  echo "not json"; return 0 ;;
    *)        echo "$line"; return 0 ;;
  esac
}

# Override sleep — no waiting, except that the first call for each listener blocks
# until that background `gh` stub has reported, so the attach loop never outruns
# it. A refused subscription starts no listener, so there is nothing to wait for.
SYNCED_PID=""
sleep() {
  if [[ -n "$LISTENER_PID" && "$LISTENER_PID" != "$SYNCED_PID" ]]; then
    SYNCED_PID="$LISTENER_PID"
    read -r _ <&8
    echo go >&9
    return 0
  fi
  # A lost listener is gone before the next check, not at some later one.
  if [[ -n "$LISTENER_PID" ]] && listener_ends; then
    local rc=0
    wait "$LISTENER_PID" || rc=$?
    [[ "$rc" == 1 ]] || { echo "mock: the lost listener exited $rc, expected 1" >&2; exit 99; }
  fi
}

# True while the current listener is one that stops by itself.
listener_ends() {
  [[ "$MOCK_EVENTS" == drop ]] && return 0
  [[ "$MOCK_EVENTS" == shared && "$(wc -l < "$TMPDIR_TEST/created")" -le 2 ]]
}

# Tell the watcher's next sleep this listener has printed its status, and wait for
# it. The test holds both pipes open (reset_mocks): on macOS, opening a FIFO whose
# writer has already come and gone blocks forever.
report() {
  echo go >&8
  read -r _ <&9
}

# Override `gh`. MOCK_EVENTS: 0 no event, 1 one event already on stdout when it
# reports attached, refuse to subscribe, throttle: refuse with the API rate
# limit, drop after attaching, shared: another watch deletes the subscription
# after the first two attaches, shared_early: before the first three, undeletable:
# refuse the delete, throttled_cleanup: throttle it at the limit, or limit: refuse until one is deleted. Otherwise the
# listener blocks on a FIFO until the watcher stops it. Deleted ids are recorded
# in order.
gh() {
  case "$1 $2 ${3:-}" in
    "event subscription create")
      case "$MOCK_EVENTS" in
        refuse) echo "mock: events unavailable" >&2; return 1 ;;
        throttle) echo "GitHub API rate limit exceeded" >&2; return 1 ;;
        limit | throttled_cleanup) [[ -s "$TMPDIR_TEST/deleted" ]] || {
          echo refused >> "$TMPDIR_TEST/refused"
          echo "HTTP 422: Subscription limit exceeded" >&2
          return 1
        } ;;
      esac
      echo create >> "$TMPDIR_TEST/created"
      echo sub_own; return 0 ;;
    "event subscription delete")
      if [[ "$MOCK_EVENTS" == throttled_cleanup ]]; then
        echo delete >> "$TMPDIR_TEST/listed"
        echo "GitHub API rate limit exceeded" >&2
        return 1
      fi
      [[ "$MOCK_EVENTS" != undeletable ]] || { echo "HTTP 502" >&2; return 1; }
      echo "$4" >> "$TMPDIR_TEST/deleted"; return 0 ;;
    "event subscription list")
      echo list >> "$TMPDIR_TEST/listed"
      jq -cn --arg types "$EVENT_TYPES" --argjson merged "$MOCK_MERGED" '
        ($types | split(",")) as $t
        | [{id: "sub_open", resourceUrl: "https://github.com/o/r/pull/1", eventTypes: $t},
           {id: "sub_closed", resourceUrl: "https://github.com/o/r/pull/3", eventTypes: $t},
           {id: "sub_other_events", resourceUrl: "https://github.com/o/r/pull/2", eventTypes: $t[:1]}]
          + (if $merged then [{id: "sub_merged", resourceUrl: "https://github.com/o/r/pull/2", eventTypes: ($t | reverse)},
                                {id: "sub_merged_too", resourceUrl: "https://github.com/o/r/pull/2", eventTypes: $t}] else [] end)'
      return 0 ;;
    "api graphql -f")
      jq -cn '{data: {p0: {url: "https://github.com/o/r/pull/1", state: "OPEN"},
                      p1: {url: "https://github.com/o/r/pull/2", state: "MERGED"},
                      p2: {url: "https://github.com/o/r/pull/3", state: "CLOSED"}}}'
      return 0 ;;
    "event listen "*) ;;
    *) echo "mock gh: unexpected call: $*" >&2; return 2 ;;
  esac
  [[ "$*" == *"--subscription sub_own"* ]] || {
    echo "mock gh: listened without the watch's subscription: $*" >&2
    report
    return 2
  }
  if [[ "$MOCK_EVENTS" == shared_early && "$(wc -l < "$TMPDIR_TEST/created")" -le 3 ]]; then
    echo "subscription sub_own was not found" >&2
    report
    return 1
  fi
  [[ "$MOCK_EVENTS" != 1 ]] || echo '{"type":"event"}'
  echo "Listening for events." >&2
  report
  if [[ "$MOCK_EVENTS" == drop ]]; then
    echo "mock: stream lost" >&2
    return 1
  fi
  if listener_ends; then
    echo "subscription sub_own was deleted" >&2
    return 1
  fi
  read -r _ < "$TMPDIR_TEST/block"
}

reset_mocks() {
  : > "$MOCK_CALLS_FILE"; : > "$MOCK_QUEUE_FILE"; : > "$TMPDIR_TEST/deleted"
  : > "$TMPDIR_TEST/created"; : > "$TMPDIR_TEST/listed"; : > "$TMPDIR_TEST/refused"
  # Fresh FIFOs, so a stopped listener of an earlier test can never answer.
  rm -f "$TMPDIR_TEST/reported" "$TMPDIR_TEST/released" "$TMPDIR_TEST/block"
  mkfifo "$TMPDIR_TEST/reported" "$TMPDIR_TEST/released" "$TMPDIR_TEST/block" || { echo "fatal: mkfifo failed" >&2; exit 2; }
  exec 8<>"$TMPDIR_TEST/reported" 9<>"$TMPDIR_TEST/released"
  INTERVAL_SEC=1
  BUDGET_SEC=3
  MOCK_EVENTS=0
  MOCK_MERGED=true
}

queue() { for s in "$@"; do echo "$s" >> "$MOCK_QUEUE_FILE"; done; }
calls() { wc -l < "$MOCK_CALLS_FILE" | tr -d ' '; }

# Build a compact snapshot JSON. Args: mergeable mstatus ci codex claude [gh_comments claude_comments]
snap() {
  local mergeable="$1" mstatus="$2" ci="$3" codex="$4" claude="$5"
  local ghc="${6:-0}" cpc="${7:-0}"
  # `requested` defaults to true while Claude has not posted (a lane asked
  # for and not answered yet, which is what waiting is for, #369) and to false
  # once it has (the owed review arrived, #641).
  local cpr_default=false
  [[ "$claude" == "none" ]] && cpr_default=true
  local cpr="${8:-$cpr_default}"
  jq -cn \
    --arg mergeable "$mergeable" --arg mstatus "$mstatus" --arg ci "$ci" \
    --arg codex "$codex" --arg claude "$claude" \
    --argjson ghc "$ghc" --argjson cpc "$cpc" --argjson cpr "$cpr" \
    '{
      pr_number: 42,
      ci: {status: $ci, checks: []},
      reviews: {
        codex:   {state: $codex,   submitted_at: null, body: null, requested: false},
        claude: {state: $claude, submitted_at: null, body: null, requested: $cpr}
      },
      inline_comments: {codex: $ghc, claude: $cpc},
      merge_state: {status: $mstatus, mergeable: $mergeable}
    }'
}

result_of() { echo "$1" | jq -r '.watch.result // empty'; }

# --- Test 0: a lane nobody requested is diagnosed at once ---------------------

# A requested-but-silent lane is what the budget exists for, and still waits.
test_requested_claude_still_waits() {
  reset_mocks
  queue "$(snap MERGEABLE CLEAN success APPROVED none 0 0 true)" \
        "$(snap MERGEABLE CLEAN success APPROVED COMMENTED 0 0 false)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
  assert_eq "poll count" "2" "$(calls)" || return 1
}

# #641: an older same-head Claude review is not the review a re-request or a
# run in flight owes. While `requested` is true the watcher keeps waiting; it
# reaches ready only once the owed review posts and `requested` goes false.

# A review still owed for the whole budget ends pending, never ready.

# A snapshot from an older poll-pr-reviews.sh carries no `requested` field; the
# watcher must keep waiting rather than read its absence as "nobody asked".
test_missing_requested_field_still_waits() {
  reset_mocks
  queue "$(jq -cn '{pr_number: 42, ci: {status: "success", checks: []},
                    reviews: {codex: {state: "APPROVED"}, claude: {state: "none"}},
                    inline_comments: {codex: 0, claude: 0},
                    merge_state: {status: "CLEAN", mergeable: "MERGEABLE"}}')" \
        "$(snap MERGEABLE CLEAN success APPROVED COMMENTED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
}

# --- Test 1: ready on first poll ---------------------------------------------
test_ready_first_poll() {
  reset_mocks
  queue "$(snap MERGEABLE CLEAN success APPROVED APPROVED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
  assert_eq "poll count" "1" "$(calls)" || return 1
  # An immediately ready PR never waits between snapshots.
  assert_eq "elapsed" "0" "$(jq -r '.watch.elapsed_seconds' <<<"$out")" || return 1
}

# A historical RULED snapshot cannot clear the gate.
test_historical_verdict_waits() {
  reset_mocks
  queue "$(snap MERGEABLE CLEAN success RULED COMMENTED)"
  queue "$(snap MERGEABLE CLEAN success APPROVED COMMENTED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "poll count" "2" "$(calls)" || return 1
  assert_eq "result" "ready" "$(result_of "$out")"
}

# --- Test 2: deferred ready ---------------------------------------------------
test_deferred_ready() {
  reset_mocks
  queue \
    "$(snap MERGEABLE CLEAN success APPROVED none)" \
    "$(snap MERGEABLE CLEAN success APPROVED APPROVED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
  assert_eq "poll count" "2" "$(calls)" || return 1
  assert_eq "elapsed" "1" "$(jq -r '.watch.elapsed_seconds' <<<"$out")" || return 1
}

# --- Test 3: both bots required (a lone verdict is not ready) -----------------
test_both_bots_required() {
  reset_mocks
  # Claude never posts — mergeable + codex approved is NOT enough.
  queue "$(snap MERGEABLE CLEAN success APPROVED none)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code (budget)" "1" "$rc" || return 1
  assert_eq "result" "pending_at_budget" "$(result_of "$out")" || return 1
}

# --- Test 4: zero inline comments is still ready ------------------------------
test_zero_comments_ready() {
  reset_mocks
  # GitHub can still hold a superseded legacy change request after an all-clear.
  queue "$(snap MERGEABLE BLOCKED success COMMENTED APPROVED 0 0)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
  assert_eq "poll count" "1" "$(calls)" || return 1
}

# --- Test 5: ci none accepted as ready with merge state CLEAN -----------------
test_ci_none_ready() {
  reset_mocks
  queue "$(snap MERGEABLE CLEAN none APPROVED APPROVED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
}

# --- Test 5b: ci none with merge state BLOCKED stays pending ------------------
test_ci_none_blocked_stays_pending() {
  reset_mocks
  local snapshot out rc=0
  snapshot=$(snap MERGEABLE BLOCKED none COMMENTED APPROVED) || return 1
  queue "$snapshot"
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "1" "$rc" || return 1
  assert_eq "result" "pending_at_budget" "$(result_of "$out")" || return 1
  assert_eq "snapshot preserved" "$snapshot" "$(jq -c 'del(.watch)' <<<"$out")"
}

# --- Test 6: changes_requested is terminal -----------------------------------
test_changes_requested() {
  reset_mocks
  queue "$(snap MERGEABLE BLOCKED success CHANGES_REQUESTED APPROVED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "changes_requested" "$(result_of "$out")" || return 1
  assert_eq "poll count" "1" "$(calls)" || return 1
}

# --- Test 6b: Claude is always advisory — its CHANGES_REQUESTED does NOT gate -
test_claude_blocking_is_terminal() {
  reset_mocks
  queue "$(snap MERGEABLE CLEAN success APPROVED CHANGES_REQUESTED)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "changes_requested" "$(result_of "$out")" || return 1

}

# --- Test 7: ci_failure is terminal ------------------------------------------
test_ci_failure() {
  reset_mocks
  queue "$(snap MERGEABLE UNSTABLE failure none none)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "ci_failure" "$(result_of "$out")" || return 1
}

# --- Test 8: dirty is terminal -----------------------------------------------
test_dirty() {
  reset_mocks
  queue "$(snap CONFLICTING DIRTY none none none)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "0" "$rc" || return 1
  assert_eq "result" "dirty" "$(result_of "$out")" || return 1
  assert_eq "poll count" "1" "$(calls)" || return 1
}

# --- Test 9: pending_at_budget preserves the snapshot ------------------------
test_pending_at_budget() {
  reset_mocks
  queue "$(snap UNKNOWN BLOCKED pending none none)"
  local out rc=0
  out=$(main jbaruch coding-policy 42 2>&1) || rc=$?
  assert_eq "exit code" "1" "$rc" || return 1
  assert_eq "result" "pending_at_budget" "$(result_of "$out")" || return 1
  # The final snapshot is preserved so the agent can see which field is stuck.
  assert_eq "snapshot preserved (codex)" "none" "$(echo "$out" | jq -r '.reviews.codex.state')" || return 1
  assert_eq "snapshot preserved (ci)" "pending" "$(echo "$out" | jq -r '.ci.status')" || return 1
}

# --- Test 10: arg-count validation -------------------------------------------
test_arg_validation() {
  reset_mocks
  local err rc=0
  err=$(main jbaruch coding-policy 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  echo "$err" | grep "usage:" >/dev/null || { echo "    FAIL: missing usage line, got: ${err}" >&2; return 1; }
}

# --- Test 11: env-var validation ---------------------------------------------
test_interval_zero_rejected() {
  reset_mocks
  INTERVAL_SEC=0
  local err rc=0
  err=$(main jbaruch coding-policy 42 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  echo "$err" | grep "WATCH_PR_REVIEWS_INTERVAL_SEC" >/dev/null || { echo "    FAIL: should name INTERVAL var, got: ${err}" >&2; return 1; }
}

test_interval_gt_budget_rejected() {
  reset_mocks
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh; shellcheck can't trace the source boundary
  INTERVAL_SEC=10
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh; shellcheck can't trace the source boundary
  BUDGET_SEC=5
  local err rc=0
  err=$(main jbaruch coding-policy 42 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  echo "$err" | grep "cannot exceed" >/dev/null || { echo "    FAIL: should explain interval-vs-budget, got: ${err}" >&2; return 1; }
}

# --- Test 12: poll failure surfaces as rc 2 ----------------------------------
test_poll_failure() {
  reset_mocks
  queue "POLLFAIL"
  local err rc=0
  err=$(main jbaruch coding-policy 42 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  echo "$err" | grep "poll-pr-reviews.sh failed" >/dev/null || { echo "    FAIL: should name poll failure, got: ${err}" >&2; return 1; }
}

# --- Test 13: non-JSON snapshot surfaces as rc 2 -----------------------------
test_non_json() {
  reset_mocks
  queue "GARBAGE"
  local err rc=0
  err=$(main jbaruch coding-policy 42 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  echo "$err" | grep "non-JSON" >/dev/null || { echo "    FAIL: should flag non-JSON, got: ${err}" >&2; return 1; }
}

# Runs a pending snapshot followed by a ready one at production-sized knobs and
# sets OUT, ERR, ELAPSED. Args: events, interval, first snapshot's mergeability,
# whether merged PRs hold subscriptions (default true).
deferred_run() {
  reset_mocks
  MOCK_EVENTS="$1"
  MOCK_MERGED="${4:-true}"
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh
  INTERVAL_SEC="$2"
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh
  BUDGET_SEC=900
  queue "$(snap "$3" BLOCKED pending none none)" "$(snap MERGEABLE CLEAN success APPROVED APPROVED)"
  mkdir -p "$TMPDIR_TEST/tmp"
  OUT=$(TMPDIR="$TMPDIR_TEST/tmp" main jbaruch coding-policy 42 2>"$TMPDIR_TEST/err") \
    || { echo "    FAIL: watcher exited nonzero: $(cat "$TMPDIR_TEST/err")" >&2; return 1; }
  ERR=$(cat "$TMPDIR_TEST/err")
  ELAPSED=$(jq -r '.watch.elapsed_seconds' <<<"$OUT")
  assert_eq "result" "ready" "$(result_of "$OUT")" || return 1
  assert_eq "poll count" "2" "$(calls)" || return 1
  local left
  left=$(ls -A "$TMPDIR_TEST/tmp") || return 1
  assert_eq "listener files left" "" "$left"
}

test_event_wakes_the_watch() {
  deferred_run 1 300 MERGEABLE || return 1
  assert_eq "elapsed" "1" "$ELAPSED" || return 1
  assert_eq "deleted subscriptions" "sub_own" "$(cat "$TMPDIR_TEST/deleted")" || return 1
  assert_eq "stderr" "" "$ERR"
}

test_limit_frees_merged_subscriptions_and_attaches() {
  deferred_run limit 300 MERGEABLE || return 1
  assert_eq "deleted subscriptions" "sub_merged sub_merged_too sub_own" "$(paste -sd ' ' "$TMPDIR_TEST/deleted")" || return 1
  assert_eq "stderr" "" "$ERR"
}

test_limit_with_nothing_to_free_falls_back() {
  deferred_run limit 300 MERGEABLE false || return 1
  assert_eq "elapsed" "300" "$ELAPSED" || return 1
  assert_eq "deleted subscriptions" "" "$(cat "$TMPDIR_TEST/deleted")" || return 1
  [[ "$ERR" == *"at its event subscription limit"*"Subscription limit exceeded"* ]] || { echo "    FAIL: missing limit warning, got: ${ERR}" >&2; return 1; }
}

# Runs a watch GitHub throttles. It must end with rc 2 and gh's diagnostic, before
# any snapshot. Args: events, then the expected cleanup calls.
throttled_run() {
  reset_mocks
  MOCK_EVENTS="$1"
  queue "$(snap MERGEABLE CLEAN success APPROVED APPROVED)"
  local err rc=0
  err=$(main jbaruch coding-policy 42 2>&1 >/dev/null) || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  assert_eq "snapshots read" "0" "$(calls)" || return 1
  assert_eq "cleanup calls" "$2" "$(paste -sd ' ' "$TMPDIR_TEST/listed")" || return 1
  [[ "$err" == *"error: the GitHub API is throttling"*"API rate limit exceeded"* ]] || { echo "    FAIL: missing throttling error, got: ${err}" >&2; return 1; }
}

test_api_throttling_ends_the_watch() { throttled_run throttle ""; }

test_throttled_cleanup_ends_the_watch() {
  throttled_run throttled_cleanup "list delete" || return 1
  assert_eq "create attempts" "1" "$(wc -l < "$TMPDIR_TEST/refused" | tr -d ' ')"
}

test_failed_delete_on_exit_keeps_result_and_removes_files() {
  deferred_run undeletable 300 MERGEABLE || return 1
  [[ "$ERR" == *"could not delete event subscription sub_own"* ]] || { echo "    FAIL: missing delete warning, got: ${ERR}" >&2; return 1; }
}

test_subscription_deleted_before_the_replacement_attaches() {
  deferred_run shared_early 300 MERGEABLE || return 1
  assert_eq "subscriptions created" "4" "$(wc -l < "$TMPDIR_TEST/created" | tr -d ' ')" || return 1
  assert_eq "stderr" "" "$ERR"
}

test_shared_subscription_deleted_twice_reattaches_each_time() {
  reset_mocks
  MOCK_EVENTS=shared
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh
  INTERVAL_SEC=300
  # shellcheck disable=SC2034  # read by the sourced watch-pr-reviews.sh
  BUDGET_SEC=900
  local pending out err
  pending=$(snap MERGEABLE BLOCKED pending none none)
  queue "$pending" "$pending" "$(snap MERGEABLE CLEAN success APPROVED APPROVED)"
  out=$(main jbaruch coding-policy 42 2>"$TMPDIR_TEST/err") || return 1
  err=$(cat "$TMPDIR_TEST/err")
  assert_eq "result" "ready" "$(result_of "$out")" || return 1
  assert_eq "subscriptions created" "3" "$(wc -l < "$TMPDIR_TEST/created" | tr -d ' ')" || return 1
  (( $(jq -r '.watch.elapsed_seconds' <<<"$out") < 300 )) || { echo "    FAIL: waited a whole interval before reading again" >&2; return 1; }
  assert_eq "deleted subscriptions" "sub_own" "$(cat "$TMPDIR_TEST/deleted")" || return 1
  assert_eq "stderr" "" "$err"
}

test_failed_watch_deletes_its_subscription() {
  reset_mocks
  queue "POLLFAIL"
  local rc=0
  (main jbaruch coding-policy 42) >/dev/null 2>&1 || rc=$?
  assert_eq "exit code" "2" "$rc" || return 1
  assert_eq "deleted subscriptions" "sub_own" "$(cat "$TMPDIR_TEST/deleted")"
}

test_quiet_pr_is_reread_at_the_interval() {
  deferred_run 0 300 MERGEABLE || return 1
  assert_eq "elapsed" "300" "$ELAPSED"
}

test_refused_listener_falls_back_to_the_interval() {
  deferred_run refuse 300 MERGEABLE || return 1
  assert_eq "elapsed" "300" "$ELAPSED" || return 1
  [[ "$ERR" == *"did not attach"*"events unavailable"* ]] || { echo "    FAIL: missing listener warning, got: ${ERR}" >&2; return 1; }
}

test_dropped_listener_warns_once() {
  deferred_run drop 300 MERGEABLE || return 1
  assert_eq "elapsed" "300" "$ELAPSED" || return 1
  assert_eq "warnings" "1" "$(grep -c 'gh event listen stopped' <<<"$ERR")" || return 1
  [[ "$ERR" == *"stream lost"* ]] || { echo "    FAIL: missing listener diagnostic, got: ${ERR}" >&2; return 1; }
}

test_unknown_mergeability_is_reread_early() {
  deferred_run 0 300 UNKNOWN || return 1
  assert_eq "elapsed" "15" "$ELAPSED"
}

# `run_suite`, not `main`: the sourced script under test owns `main`.
# Progress goes to stderr; stdout carries one JSON result.
run_suite() {
  echo "test_watch_pr_reviews.sh" >&2
  run "a requested Claude lane still waits for its verdict" test_requested_claude_still_waits
  run "a snapshot without the requested field keeps waiting" test_missing_requested_field_still_waits
  run "ready on first poll — no sleep" test_ready_first_poll
  run "historical verdict waits for native policy approval" test_historical_verdict_waits
  run "deferred ready polls until both bots post" test_deferred_ready
  run "lone codex verdict is not ready — waits for both bots" test_both_bots_required
  run "green CI with a legacy review hold and zero inline comments is ready" test_zero_comments_ready
  run "ci 'none' counts as ready with merge state CLEAN" test_ci_none_ready
  run "ci 'none' stays pending with merge state BLOCKED and both reviews" test_ci_none_blocked_stays_pending
  run "changes_requested is a terminal verdict" test_changes_requested
  run "Claude blocking findings gate independently" test_claude_blocking_is_terminal
  run "ci failure is terminal (before waiting on reviews)" test_ci_failure
  run "conflicting branch surfaces as dirty" test_dirty
  run "pending forever exits 1 with the snapshot intact" test_pending_at_budget
  run "missing arg exits 2 with usage" test_arg_validation
  run "INTERVAL_SEC=0 rejected with named diagnostic" test_interval_zero_rejected
  run "INTERVAL_SEC > BUDGET_SEC rejected" test_interval_gt_budget_rejected
  run "poll-pr-reviews.sh failure exits 2" test_poll_failure
  run "non-JSON snapshot exits 2" test_non_json
  run "a PR event wakes the watch" test_event_wakes_the_watch
  run "the account limit frees merged PRs' subscriptions" test_limit_frees_merged_subscriptions_and_attaches
  run "the account limit with nothing to free falls back" test_limit_with_nothing_to_free_falls_back
  run "API throttling ends the watch" test_api_throttling_ends_the_watch
  run "a throttled cleanup ends the watch" test_throttled_cleanup_ends_the_watch
  run "a failed delete on exit keeps the result and removes files" test_failed_delete_on_exit_keeps_result_and_removes_files
  run "a subscription deleted before each attach is replaced" test_subscription_deleted_before_the_replacement_attaches
  run "a subscription other watches delete is replaced each time" test_shared_subscription_deleted_twice_reattaches_each_time
  run "a failed watch deletes its subscription" test_failed_watch_deletes_its_subscription
  run "a quiet PR is re-read at the interval" test_quiet_pr_is_reread_at_the_interval
  run "a refused listener warns and re-reads at the interval" test_refused_listener_falls_back_to_the_interval
  run "a dropped listener warns once and re-reads at the interval" test_dropped_listener_warns_once
  run "UNKNOWN mergeability is re-read early" test_unknown_mergeability_is_reread_early
  printf '{"suite":"test_watch_pr_reviews.sh","passed":%d,"failed":%d}\n' "$PASS_COUNT" "$FAIL_COUNT"
  [[ $FAIL_COUNT -eq 0 ]]
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  run_suite
fi
