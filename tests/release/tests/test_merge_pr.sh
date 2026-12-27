#!/usr/bin/env bash
# Outcome tests for merge-pr.sh: it merges only when the closing-issues and
# watch gates pass and the fresh snapshot matches the one the caller read,
# and refuses with the failing gate. Gate scripts and gh are stubs.
set -uo pipefail

SCRIPT="$(cd "$(dirname "$0")/../../../skills/release" && pwd)/merge-pr.sh"
SHA=0123456789abcdef0123456789abcdef01234567
OTHER=fedcba9876543210fedcba9876543210fedcba98
WORK=$(mktemp -d "${TMPDIR:-/tmp}/test-merge-pr.XXXXXX") || exit 2
trap 'rm -rf "$WORK"' EXIT
PASS=0 FAIL=0

# Prints a watch snapshot: STUB_HEAD, STUB_RESULT, STUB_BODY, STUB_CI,
# STUB_POLICY and STUB_QUALITY vary it.
cat >"$WORK/watch" <<'STUB'
#!/usr/bin/env bash
jq -n --arg head "${STUB_HEAD:-0123456789abcdef0123456789abcdef01234567}" \
  --arg result "${STUB_RESULT:-ready}" --arg body "${STUB_BODY:-Looks good.}" \
  --arg ci "${STUB_CI:-success}" --arg policy "${STUB_POLICY:-APPROVED}" \
  --arg quality "${STUB_QUALITY:-APPROVED}" \
  '{head_sha: $head, watch: {result: $result}, ci: {status: $ci},
    merge_state: {mergeable: "MERGEABLE"},
    reviews: {codex: {state: $policy}, claude: {state: $quality}},
    review_bodies: [{author: "reviewer", state: "APPROVED", body: $body}],
    inline_comment_bodies: [{path: "a.sh", body: "nit"}]}'
exit "${STUB_WATCH_RC:-0}"
STUB
cat >"$WORK/closing" <<'STUB'
#!/usr/bin/env bash
echo "{\"verdict\":\"${STUB_VERDICT:-ok}\"}"; exit "${STUB_CLOSING_RC:-0}"
STUB
cat >"$WORK/gh" <<'STUB'
#!/usr/bin/env bash
if [[ "$1" == api ]]; then
  [[ -n "${STUB_COMMENTS_RC:-}" ]] && exit "$STUB_COMMENTS_RC"
  printf '%s\n' "${STUB_COMMENTS:-}"; exit 0
fi
printf '%s\n' "$*" >>"$STUB_GH_LOG"; exit "${STUB_GH_RC:-0}"
STUB
chmod +x "$WORK/closing" "$WORK/watch" "$WORK/gh"
# The snapshot the caller read: the stub's default output.
env -u STUB_HEAD -u STUB_RESULT -u STUB_BODY "$WORK/watch" >"$WORK/read.json"
RECORD="Owner override. <!-- owner-override $SHA -->"

run_merge() {
  : >"$WORK/gh.log"
  OUT=$(env MERGE_PR_GH="$WORK/gh" MERGE_PR_CLOSING_CMD="$WORK/closing" MERGE_PR_WATCH_CMD="$WORK/watch" \
    STUB_GH_LOG="$WORK/gh.log" bash "${MERGE_SCRIPT:-$SCRIPT}" "$@" 2>"$WORK/err")
  RC=$?
}

check() {
  local name="$1"; shift
  if "$@"; then PASS=$((PASS + 1)); echo "  pass: $name" >&2
  else FAIL=$((FAIL + 1)); echo "  FAIL: $name (rc=$RC out=$OUT err=$(cat "$WORK/err") gh=$(cat "$WORK/gh.log"))" >&2; fi
}

refused() {  # refused <gate>: exit 1 with that gate and no merge call
  [[ $RC -eq 1 ]] && [[ $(jq -r .gate <<<"$OUT") == "$1" ]] && [[ ! -s "$WORK/gh.log" ]]
}

t_merges_on_read_snapshot() {
  run_merge o r 5 "$WORK/read.json"
  [[ $RC -eq 0 ]] && [[ $(jq -r .merged <<<"$OUT") == true ]] \
    && grep -qx "pr merge 5 --repo o/r --merge --match-head-commit $SHA" "$WORK/gh.log"
}
t_delete_branch_passes_through() {
  run_merge o r 5 "$WORK/read.json" --delete-branch
  [[ $RC -eq 0 ]] && grep -q -- "--match-head-commit $SHA --delete-branch" "$WORK/gh.log"
}
t_unlinked_issue_refuses() { STUB_CLOSING_RC=1 STUB_VERDICT=unlinked run_merge o r 5 "$WORK/read.json"; refused closing_issues; }
t_changes_requested_refuses() {
  STUB_RESULT=changes_requested run_merge o r 5 "$WORK/read.json"
  refused reviews && [[ $(jq -r .result <<<"$OUT") == changes_requested ]]
}
t_pending_at_budget_refuses() {
  STUB_RESULT=pending_at_budget STUB_WATCH_RC=1 run_merge o r 5 "$WORK/read.json"
  refused reviews && [[ $(jq -r .result <<<"$OUT") == pending_at_budget ]]
}
t_moved_head_refuses() { STUB_HEAD=$OTHER run_merge o r 5 "$WORK/read.json"; refused head; }
t_edited_feedback_refuses() { STUB_BODY="New blocker." run_merge o r 5 "$WORK/read.json"; refused feedback; }
t_watch_failure_is_tool_error() { STUB_WATCH_RC=2 run_merge o r 5 "$WORK/read.json"; [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]; }
t_closing_failure_is_tool_error() { STUB_CLOSING_RC=2 run_merge o r 5 "$WORK/read.json"; [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]; }
t_merge_failure_is_tool_error() { STUB_GH_RC=1 run_merge o r 5 "$WORK/read.json"; [[ $RC -eq 2 ]] && [[ -z "$OUT" ]]; }
t_missing_snapshot_is_usage() { run_merge o r 5 "$WORK/absent.json"; [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]; }
t_missing_argument_is_usage() { run_merge o r 5; [[ $RC -eq 2 ]]; }
# Only the policy review blocks, CI passes and the quality review approved.
policy_only() { STUB_RESULT=changes_requested STUB_POLICY=CHANGES_REQUESTED "$@"; }
t_override_merges_policy_only_block() {
  STUB_COMMENTS="$RECORD" policy_only run_merge o r 5 "$WORK/read.json" --owner-override --delete-branch
  [[ $RC -eq 0 ]] && grep -q -- "--match-head-commit $SHA --delete-branch" "$WORK/gh.log"
}
t_override_needs_record_on_head() {
  STUB_COMMENTS="<!-- owner-override $OTHER -->" policy_only run_merge o r 5 "$WORK/read.json" --owner-override
  refused override
}
t_override_needs_passing_ci() {
  STUB_COMMENTS="$RECORD" STUB_CI=pending policy_only run_merge o r 5 "$WORK/read.json" --owner-override
  refused override
}
t_override_never_covers_quality_block() {
  STUB_COMMENTS="$RECORD" STUB_QUALITY=CHANGES_REQUESTED policy_only run_merge o r 5 "$WORK/read.json" --owner-override
  refused override
}
t_override_comment_read_failure_is_tool_error() {
  STUB_COMMENTS_RC=1 policy_only run_merge o r 5 "$WORK/read.json" --owner-override
  [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]
}
t_unknown_option_is_usage() { run_merge o r 5 "$WORK/read.json" --admin; [[ $RC -eq 2 ]] && [[ ! -s "$WORK/gh.log" ]]; }

# The default gate commands run from a script directory containing a space.
t_spaced_install_path_runs_gates() {
  local dir="$WORK/Jane Doe/release"
  mkdir -p "$dir"
  cp "$SCRIPT" "$dir/merge-pr.sh"
  printf '#!/usr/bin/env python3\nprint("{\\"verdict\\": \\"ok\\"}")\n' >"$dir/check-closing-issues.py"
  printf '#!/usr/bin/env bash\nexec "%s" "$@"\n' "$WORK/watch" >"$dir/watch-pr-reviews.sh"
  : >"$WORK/gh.log"
  OUT=$(env MERGE_PR_GH="$WORK/gh" STUB_GH_LOG="$WORK/gh.log" bash "$dir/merge-pr.sh" o r 5 "$WORK/read.json" 2>"$WORK/err")
  RC=$?
  [[ $RC -eq 0 ]] && grep -q -- "--match-head-commit $SHA" "$WORK/gh.log"
}

check "merges with --match-head-commit on the read snapshot" t_merges_on_read_snapshot
check "--delete-branch reaches gh"                           t_delete_branch_passes_through
check "an unlinked issue declaration refuses"                t_unlinked_issue_refuses
check "CHANGES_REQUESTED refuses"                            t_changes_requested_refuses
check "a pending watch refuses"                              t_pending_at_budget_refuses
check "a head pushed after the read refuses"                 t_moved_head_refuses
check "feedback edited after the read refuses"               t_edited_feedback_refuses
check "a watch failure exits 2 without merging"              t_watch_failure_is_tool_error
check "a closing-check failure exits 2 without merging"      t_closing_failure_is_tool_error
check "a failed gh merge exits 2"                            t_merge_failure_is_tool_error
check "an unreadable snapshot file is a usage error"         t_missing_snapshot_is_usage
check "a missing snapshot argument is a usage error"         t_missing_argument_is_usage
check "gates run from an install path with a space"          t_spaced_install_path_runs_gates
check "an owner override merges a policy-only block"         t_override_merges_policy_only_block
check "an override needs its record on the current head"     t_override_needs_record_on_head
check "an override needs passing CI"                         t_override_needs_passing_ci
check "an override never covers a quality block"             t_override_never_covers_quality_block
check "an unreadable comment list exits 2 without merging"   t_override_comment_read_failure_is_tool_error
check "an unknown option is a usage error"                   t_unknown_option_is_usage
printf '{"suite":"test_merge_pr.sh","passed":%d,"failed":%d}\n' "$PASS" "$FAIL"
[[ $FAIL -eq 0 ]]
