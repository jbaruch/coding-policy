#!/usr/bin/env bash
# Watch CI, mergeability and both current-head review lanes until terminal.
# Either lane's CHANGES_REQUESTED blocks. Advisory findings never block; both
# posted review bodies must still arrive and be read. Both lanes are
# PR-event triggered, so no manual reviewer request is required.
#
# Usage: watch-pr-reviews.sh OWNER REPO PR
# stdout: snapshot plus watch {result, attempts, elapsed_seconds}.
# rc 0: ready, changes_requested, ci_failure or dirty (act on result).
# rc 1: pending_at_budget (inspect the unresolved gate and retry after recovery).
# rc 2: setup/poll failure, stderr diagnostic. Script-owned interval and budget
# are overridable for tests; never wrap a watch in an invented timeout.
# Snapshots follow `gh event listen` PR events, not a timer. INTERVAL_SEC is the
# longest quiet gap between snapshots: it covers a lost event, and is the whole
# wait when the listener cannot attach (gh too old, no free subscription).
# GitHub keeps an event subscription for 24 hours and caps them per account, so
# the watch deletes its own on exit. At the cap it first deletes this script's
# subscriptions for merged pull requests.

set -euo pipefail

INTERVAL_SEC="${WATCH_PR_REVIEWS_INTERVAL_SEC:-300}"
BUDGET_SEC="${WATCH_PR_REVIEWS_BUDGET_SEC:-900}"

# Command substitution strips every trailing newline, so the script directory
# never passes through one bare: parameter expansion derives it (#487), and a
# sentinel carries `pwd` across the strip (#466).
case "${BASH_SOURCE[0]}" in
  */*) _script_src="${BASH_SOURCE[0]%/*}" ;;
  *) _script_src=. ;;
esac
if ! SCRIPT_DIR="$(CDPATH='' cd -- "${_script_src:-/}" && pwd && printf x)"; then
  echo "error: cannot enter the script directory ${_script_src:-/} — restore read and search access to the plugin directory, or reinstall the plugin, then re-run" >&2
  exit 2
fi
SCRIPT_DIR="${SCRIPT_DIR%x}"
SCRIPT_DIR="${SCRIPT_DIR%$'\n'}"
POLL_CMD="${WATCH_PR_REVIEWS_POLL_CMD:-${SCRIPT_DIR}/poll-pr-reviews.sh}"

if ! command -v jq >/dev/null 2>&1; then
  echo "error: jq is not installed; install with 'brew install jq' (macOS) or 'apt install jq' (Debian/Ubuntu) and re-run" >&2
  exit 2
fi

validate_positive_int() {
  local name="$1" value="$2"
  if ! [[ "$value" =~ ^[1-9][0-9]*$ ]]; then
    echo "error: ${name} must be a positive integer, got: '${value}'" >&2
    exit 2
  fi
}

# Overridable in tests so the loop can be driven off queued snapshots
# without a live gh. In production this shells out to poll-pr-reviews.sh
# (invoked via `bash <path>` — tessl packaging strips the exec bit).
fetch_snapshot() {
  local owner="$1" repo="$2" pr="$3"
  bash "$POLL_CMD" "$owner" "$repo" "$pr"
}

LISTENER_PID=""
LISTENER_DIR=""
LISTENER_URL=""
SUBSCRIPTION=""
REATTACHED=0
EVENTS_SEEN=0
EVENT_TYPES="com.github.pull_request.check_suite.status.changed.v1,com.github.pull_request.head.changed.v1,com.github.pull_request.merge_conflict.v1,com.github.pull_request.review.submitted.v1,com.github.pull_request.state.changed.v1"

# A failure leaves gh's diagnostic in the status file for the caller to report.
create_subscription() {
  local id
  id=$(gh event subscription create --resource "$LISTENER_URL" --event "$EVENT_TYPES" 2>"$LISTENER_DIR/status") || return 1
  SUBSCRIPTION="$id"
}

subscribe() {
  if create_subscription; then
    return 0
  fi
  at_subscription_limit || return 1
  if ! delete_merged_subscriptions; then
    echo "warning: the account is at its event subscription limit, and clearing those of merged pull requests failed" >&2
    return 1
  fi
  create_subscription
}

# GitHub gives watches of one pull request the same subscription. The first to
# end deletes it, the others re-attach (listener_lost), and not found is fine.
delete_subscription() {
  local err
  if ! err=$(gh event subscription delete "$1" 2>&1 >/dev/null) && [[ "$err" != *"was not found"* ]]; then
    echo "warning: could not delete event subscription $1; it holds one of the account's places for up to 24 hours, free it with 'gh event subscription delete $1': ${err}" >&2
    printf '%s\n' "$err" > "$LISTENER_DIR/status"
    return 1
  fi
}

# Free places held by watches that ended without cleaning up. A merged
# pull request cannot reopen, so nothing waits on it. The first error, such as API
# throttling, ends the cleanup and stays in the status file.
delete_merged_subscriptions() {
  local subs query states ids id
  subs=$(gh event subscription list --limit 1000 --json id,resourceUrl,eventTypes 2>"$LISTENER_DIR/status" \
    | jq -c --arg types "$EVENT_TYPES" 'map(select((.eventTypes | sort | join(",")) == $types))') || return 1
  [[ "$subs" != "[]" ]] || return 0
  query=$(jq -r '[.[].resourceUrl] | unique | "query {" + (to_entries
    | map("p\(.key): resource(url: \(.value | @json)) { ... on PullRequest { url state } }") | join(" ")) + "}"' <<<"$subs") || return 1
  states=$(gh api graphql -f query="$query" 2>"$LISTENER_DIR/status") || return 1
  ids=$(jq -r --argjson subs "$subs" '[.data[] | select(.state == "MERGED") | .url] as $done
    | $subs[] | select(.resourceUrl | IN($done[])) | .id' <<<"$states") || return 1
  while IFS= read -r id; do
    [[ -z "$id" ]] || delete_subscription "$id" || return 1
  done <<<"$ids"
}

stop_listener() {
  if [[ -n "$LISTENER_PID" ]] && kill -0 "$LISTENER_PID" 2>/dev/null; then
    kill "$LISTENER_PID" 2>/dev/null || echo "warning: could not stop the gh event listener (pid ${LISTENER_PID}); it exits at its own timeout" >&2
  fi
  if [[ -n "$SUBSCRIPTION" ]] && ! delete_subscription "$SUBSCRIPTION"; then
    echo "warning: the watch's result is unaffected" >&2
  fi
  if [[ -n "$LISTENER_DIR" ]] && ! rm -rf "$LISTENER_DIR"; then
    echo "warning: could not remove ${LISTENER_DIR}; delete it by hand" >&2
  fi
  return 0
}

at_subscription_limit() {
  [[ "$(cat "$LISTENER_DIR/status")" == *"ubscription limit exceeded"* ]]
}

# Say once that events stopped, and why; the interval re-read carries on.
# API throttling ends the watch: every further read would fail and spend quota.
report_listener_failure() {
  if [[ "$(cat "$LISTENER_DIR/status")" == *"rate limit"* ]]; then
    echo "error: the GitHub API is throttling this account; see 'gh api rate_limit' for the reset time and re-run the watch after it: $(cat "$LISTENER_DIR/status")" >&2
    exit 2
  fi
  local advice="run 'gh event listen --help' (needs gh 2.107 or newer) to check it"
  if at_subscription_limit; then
    advice="the account is at its event subscription limit, see 'gh event subscription list --limit 1000' and delete those no longer needed"
  fi
  echo "warning: gh event listen $1; reading the PR every ${INTERVAL_SEC}s instead — ${advice}: $(cat "$LISTENER_DIR/status")" >&2
  [[ -z "$LISTENER_PID" ]] || kill -0 "$LISTENER_PID" 2>/dev/null || LISTENER_PID=""
}

# Another watch ended and deleted the shared subscription: attach again, each time
# it happens, but at most five times in a row without attaching. Anything else
# leaves the interval re-read.
listener_lost() {
  local status
  status=$(cat "$LISTENER_DIR/status")
  if [[ "$REATTACHED" -lt 5 && ( "$status" == *"was deleted"* || "$status" == *"was not found"* ) ]]; then
    REATTACHED=$(( REATTACHED + 1 ))
    attach_listener
  else
    report_listener_failure "$1"
  fi
}

# Attach before the first snapshot: earlier events are never replayed.
start_listener() {
  LISTENER_URL="https://github.com/$1/$2/pull/$3"
  if ! LISTENER_DIR="$(mktemp -d "${TMPDIR:-/tmp}/watch-pr-reviews.XXXXXX")"; then
    echo "error: mktemp -d failed; check TMPDIR and re-run" >&2
    exit 2
  fi
  trap stop_listener EXIT
  attach_listener
}

attach_listener() {
  local tries
  LISTENER_PID=""
  SUBSCRIPTION=""
  EVENTS_SEEN=0
  # The background shell may not have opened these before the first read.
  : > "$LISTENER_DIR/events"
  : > "$LISTENER_DIR/status"
  if ! subscribe; then
    report_listener_failure "did not attach"
    return 0
  fi
  gh event listen --follow --timeout "$(( BUDGET_SEC + 60 ))s" --subscription "$SUBSCRIPTION" \
    >"$LISTENER_DIR/events" 2>"$LISTENER_DIR/status" &
  LISTENER_PID=$!
  for (( tries = 0; tries < 30; tries++ )); do
    if grep -q '^Listening for events' "$LISTENER_DIR/status"; then
      REATTACHED=0
      return 0
    fi
    kill -0 "$LISTENER_PID" 2>/dev/null || break
    sleep 1
  done
  listener_lost "did not attach"
}

# Wait up to $1 seconds for a new event, checking the local event file only.
# Sets WAITED to the seconds spent, at least 1 so the budget always advances.
wait_for_event() {
  local limit="$1" count
  WAITED=0
  while (( WAITED < limit )); do
    sleep 1
    WAITED=$(( WAITED + 1 ))
    count=$(wc -l < "$LISTENER_DIR/events")
    if (( count > EVENTS_SEEN )); then
      EVENTS_SEEN=$count
      return 0
    fi
    if [[ -n "$LISTENER_PID" ]] && ! kill -0 "$LISTENER_PID" 2>/dev/null; then
      listener_lost "stopped"
      # Events between the two listeners are lost, so read the state now.
      [[ -z "$LISTENER_PID" ]] || return 0
    fi
  done
}

emit_and_exit() {
  local result="$1" attempts="$2" elapsed="$3" snapshot="$4" rc="$5"
  printf '%s' "$snapshot" | jq \
    --arg result "$result" \
    --argjson attempts "$attempts" \
    --argjson elapsed "$elapsed" \
    '. + {watch: {result: $result, attempts: $attempts, elapsed_seconds: $elapsed}}'
  exit "$rc"
}

main() {
  if [[ $# -ne 3 ]]; then
    echo "usage: $0 <owner> <repo> <pr-number>" >&2
    exit 2
  fi
  validate_positive_int "WATCH_PR_REVIEWS_INTERVAL_SEC" "$INTERVAL_SEC"
  validate_positive_int "WATCH_PR_REVIEWS_BUDGET_SEC" "$BUDGET_SEC"
  if (( INTERVAL_SEC > BUDGET_SEC )); then
    echo "error: WATCH_PR_REVIEWS_INTERVAL_SEC (${INTERVAL_SEC}) cannot exceed WATCH_PR_REVIEWS_BUDGET_SEC (${BUDGET_SEC})" >&2
    exit 2
  fi

  local owner="$1" repo="$2" pr="$3"
  local elapsed=0 attempts=0 snapshot=""
  start_listener "$owner" "$repo" "$pr"

  # Loop bound is `<= BUDGET_SEC` (not strictly less) so a signal that lands
  # exactly at the budget boundary is still caught by the final poll.
  while (( elapsed <= BUDGET_SEC )); do
    attempts=$(( attempts + 1 ))

    snapshot=$(fetch_snapshot "$owner" "$repo" "$pr") \
      || { echo "error: poll-pr-reviews.sh failed for ${owner}/${repo}#${pr} (attempt ${attempts}) — run 'bash ${POLL_CMD} ${owner} ${repo} ${pr}' directly to see the underlying gh/jq error; the watch is idempotent, re-run once resolved" >&2; exit 2; }

    if ! printf '%s' "$snapshot" | jq -e . >/dev/null 2>&1; then
      echo "error: poll-pr-reviews.sh returned non-JSON for ${owner}/${repo}#${pr} (attempt ${attempts}): ${snapshot}" >&2
      exit 2
    fi

    local mergeable mstatus ci codex claude
    mergeable=$(printf '%s' "$snapshot" | jq -r '.merge_state.mergeable')
    mstatus=$(printf '%s'   "$snapshot" | jq -r '.merge_state.status')
    ci=$(printf '%s'        "$snapshot" | jq -r '.ci.status')
    codex=$(printf '%s'     "$snapshot" | jq -r '.reviews.codex.state')
    claude=$(printf '%s' "$snapshot" | jq -r '.reviews.claude.state // "none"')

    # Order matters: a conflicting branch or a failed check or a blocking
    # CHANGES_REQUESTED verdict is terminal-for-this-round — the agent must
    # go act (rebase / fix / address) before any further waiting helps.
    if [[ "$mergeable" == "CONFLICTING" || "$mstatus" == "DIRTY" ]]; then
      emit_and_exit "dirty" "$attempts" "$elapsed" "$snapshot" 0
    fi
    if [[ "$ci" == "failure" ]]; then
      emit_and_exit "ci_failure" "$attempts" "$elapsed" "$snapshot" 0
    fi
    # Both lanes derive CHANGES_REQUESTED from blocking findings. Advisory
    # findings approve or comment and must be read, but do not block the merge.
    if [[ "$codex" == "CHANGES_REQUESTED" || "$claude" == "CHANGES_REQUESTED" ]]; then
      emit_and_exit "changes_requested" "$attempts" "$elapsed" "$snapshot" 0
    fi

    # Both current-head verdicts must have arrived. An empty CI snapshot also
    # requires GitHub to report a CLEAN merge state.
    if [[ "$mergeable" == "MERGEABLE" \
       && ( "$ci" == "success" || ( "$ci" == "none" && "$mstatus" == "CLEAN" ) ) \
       && ( "$codex" == "APPROVED" || "$codex" == "COMMENTED" ) \
       && ( "$claude" == "APPROVED" || "$claude" == "COMMENTED" ) ]]; then
      emit_and_exit "ready" "$attempts" "$elapsed" "$snapshot" 0
    fi

    # Skip the trailing wait on the boundary iteration; otherwise cap the
    # wait at remaining budget so total waiting tracks BUDGET_SEC.
    (( elapsed == BUDGET_SEC )) && break
    local remaining=$(( BUDGET_SEC - elapsed ))
    local wait_for=$INTERVAL_SEC
    # GitHub sends no event when it finishes computing mergeability.
    [[ "$mergeable" == "UNKNOWN" ]] && (( wait_for > 15 )) && wait_for=15
    (( wait_for > remaining )) && wait_for=$remaining
    wait_for_event "$wait_for"
    elapsed=$(( elapsed + WAITED ))
  done

  emit_and_exit "pending_at_budget" "$attempts" "$elapsed" "$snapshot" 1
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
