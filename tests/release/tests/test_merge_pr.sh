#!/usr/bin/env bash
# Outcome tests for merge-pr.sh: it merges only when the closing-issues and
# watch gates pass on the caller's head, and refuses with the failing gate.
# The gate commands and gh are stubs driven by environment variables.
set -uo pipefail

SCRIPT="$(cd "$(dirname "$0")/../../../skills/release" && pwd)/merge-pr.sh"
SHA=0123456789abcdef0123456789abcdef01234567
OTHER=fedcba9876543210fedcba9876543210fedcba98
WORK=$(mktemp -d "${TMPDIR:-/tmp}/test-merge-pr.XXXXXX") || exit 2
trap 'rm -rf "$WORK"' EXIT
PASS=0 FAIL=0

cat >"$WORK/closing" <<'STUB'
#!/usr/bin/env bash
echo "{\"verdict\":\"${STUB_VERDICT:-ok}\"}"; exit "${STUB_CLOSING_RC:-0}"
STUB
cat >"$WORK/watch" <<'STUB'
#!/usr/bin/env bash
echo "{\"head_sha\":\"${STUB_HEAD}\",\"watch\":{\"result\":\"${STUB_RESULT:-ready}\"}}"; exit "${STUB_WATCH_RC:-0}"
STUB
cat >"$WORK/gh" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "$*" >>"$STUB_GH_LOG"; exit "${STUB_GH_RC:-0}"
STUB
chmod +x "$WORK/closing" "$WORK/watch" "$WORK/gh"

run_merge() {
  : >"$WORK/gh.log"
  OUT=$(env MERGE_PR_GH="$WORK/gh" MERGE_PR_CLOSING_CMD="$WORK/closing" MERGE_PR_WATCH_CMD="$WORK/watch" \
    STUB_GH_LOG="$WORK/gh.log" STUB_HEAD="${STUB_HEAD:-$SHA}" bash "$SCRIPT" "$@" 2>"$WORK/err")
  RC=$?
}

check() {
  local name="$1"; shift
  if "$@"; then PASS=$((PASS + 1)); echo "  pass: $name" >&2
  else FAIL=$((FAIL + 1)); echo "  FAIL: $name (rc=$RC out=$OUT err=$(cat "$WORK/err") gh=$(cat "$WORK/gh.log"))" >&2; fi
}

t_merges_on_ready_head() {
  run_merge o r 5 "$SHA"
  [[ $RC -eq 0 ]] && [[ $(jq -r .merged <<<"$OUT") == true ]] \
    && grep -qx "pr merge 5 --repo o/r --merge --match-head-commit $SHA" "$WORK/gh.log"
}
t_delete_branch_passes_through() {
  run_merge o r 5 "$SHA" --delete-branch
  [[ $RC -eq 0 ]] && grep -q -- "--match-head-commit $SHA --delete-branch" "$WORK/gh.log"
}
t_unlinked_issue_refuses() {
  STUB_CLOSING_RC=1 STUB_VERDICT=unlinked run_merge o r 5 "$SHA"
  [[ $RC -eq 1 ]] && [[ $(jq -r .gate <<<"$OUT") == closing_issues ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_changes_requested_refuses() {
  STUB_RESULT=changes_requested run_merge o r 5 "$SHA"
  [[ $RC -eq 1 ]] && [[ $(jq -r .gate <<<"$OUT") == reviews ]] \
    && [[ $(jq -r .result <<<"$OUT") == changes_requested ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_pending_at_budget_refuses() {
  STUB_RESULT=pending_at_budget STUB_WATCH_RC=1 run_merge o r 5 "$SHA"
  [[ $RC -eq 1 ]] && [[ $(jq -r .result <<<"$OUT") == pending_at_budget ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_moved_head_refuses() {
  STUB_HEAD=$OTHER run_merge o r 5 "$SHA"
  [[ $RC -eq 1 ]] && [[ $(jq -r .gate <<<"$OUT") == head ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_watch_failure_is_tool_error() {
  STUB_WATCH_RC=2 run_merge o r 5 "$SHA"
  [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_closing_failure_is_tool_error() {
  STUB_CLOSING_RC=2 run_merge o r 5 "$SHA"
  [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_merge_failure_is_tool_error() {
  STUB_GH_RC=1 run_merge o r 5 "$SHA"
  [[ $RC -eq 2 ]] && [[ -z "$OUT" ]]
}
t_short_sha_is_usage() {
  run_merge o r 5 abc123
  [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_missing_sha_is_usage() {
  run_merge o r 5
  [[ $RC -eq 2 ]]
}

check "merges with --match-head-commit on a ready head"   t_merges_on_ready_head
check "--delete-branch reaches gh"                         t_delete_branch_passes_through
check "an unlinked issue declaration refuses"              t_unlinked_issue_refuses
check "CHANGES_REQUESTED refuses"                          t_changes_requested_refuses
check "a pending watch refuses"                            t_pending_at_budget_refuses
check "a head pushed after the read refuses"               t_moved_head_refuses
check "a watch failure exits 2 without merging"            t_watch_failure_is_tool_error
check "a closing-check failure exits 2 without merging"    t_closing_failure_is_tool_error
check "a failed gh merge exits 2"                          t_merge_failure_is_tool_error
check "a short head SHA is a usage error"                  t_short_sha_is_usage
check "a missing head SHA is a usage error"                t_missing_sha_is_usage
printf '{"suite":"test_merge_pr.sh","passed":%d,"failed":%d}\n' "$PASS" "$FAIL"
[[ $FAIL -eq 0 ]]
