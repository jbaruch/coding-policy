#!/usr/bin/env bash
# Merge a PR only when Step 7's predicate holds on what the caller read.
#
# Re-checks live, keeps no state: the PR's issue declaration
# (check-closing-issues.py), then the review and CI gates (watch-pr-reviews.sh,
# which returns at once when they already hold). The fresh snapshot must carry
# the same head and the same review bodies and inline comments as the Step 5
# snapshot the caller read. Merges with --match-head-commit on that head.
#
# Usage: merge-pr.sh OWNER REPO PR SNAPSHOT_FILE [--delete-branch] [--owner-override]
#   SNAPSHOT_FILE     the saved stdout of the Step 5 watch whose feedback was read.
#   --owner-override  also merge when only the policy review requests changes,
#                     under the ci-safety Owner Override Carve-Out. CI must pass,
#                     the quality review must approve or comment, and a PR
#                     comment must carry `<!-- owner-override HEAD_SHA -->`.
#                     The comment is the agent's record of the owner's decision,
#                     not an authorization; only that decision authorizes the flag.
# stdout: {"merged": true, "pr": N, "head_sha": "..."} or
#         {"merged": false, "pr": N, "gate": "closing_issues|reviews|override|head|feedback", "result": "..."}
# Exit: 0 merged; 1 refused by a gate (stderr names it and the remedy);
#       2 usage, setup or tool failure.
# Env: MERGE_PR_GH, MERGE_PR_CLOSING_CMD, MERGE_PR_WATCH_CMD each name one
#      executable that replaces gh or a gate script, for tests only.

set -euo pipefail

case "${BASH_SOURCE[0]}" in
  */*) _script_src="${BASH_SOURCE[0]%/*}" ;;
  *) _script_src=. ;;
esac
if ! SCRIPT_DIR="$(CDPATH='' cd -- "${_script_src:-/}" && pwd && printf x)"; then
  echo "error: cannot enter the script directory ${_script_src:-/}; restore access to the plugin directory or reinstall it" >&2
  exit 2
fi
SCRIPT_DIR="${SCRIPT_DIR%x}"
SCRIPT_DIR="${SCRIPT_DIR%$'\n'}"
GH="${MERGE_PR_GH:-gh}"
if [[ -n "${MERGE_PR_CLOSING_CMD:-}" ]]; then CLOSING_CMD=("$MERGE_PR_CLOSING_CMD")
else CLOSING_CMD=(python3 "${SCRIPT_DIR}/check-closing-issues.py"); fi
if [[ -n "${MERGE_PR_WATCH_CMD:-}" ]]; then WATCH_CMD=("$MERGE_PR_WATCH_CMD")
else WATCH_CMD=(bash "${SCRIPT_DIR}/watch-pr-reviews.sh"); fi

# The parts of a snapshot the caller must have read, in a comparable form.
FEEDBACK='{head_sha, review_bodies, inline_comment_bodies}'

refuse() {
  local pr="$1" gate="$2" result="$3" remedy="$4"
  jq -cn --argjson pr "$pr" --arg gate "$gate" --arg result "$result" \
    '{merged: false, pr: $pr, gate: $gate, result: $result}'
  echo "merge refused for PR #${pr}: ${gate} gate is ${result}. ${remedy}" >&2
  exit 1
}

# Refuses unless only the policy review blocks and the override is recorded.
check_override() {
  local owner="$1" repo="$2" pr="$3" sha="$4" snapshot="$5" lanes comments
  lanes=$(jq -r '[.ci.status, .merge_state.mergeable, .reviews.codex.state,
    (.reviews.claude.state // "none")] | join(" ")' <<<"$snapshot")
  [[ "$lanes" =~ ^success\ MERGEABLE\ CHANGES_REQUESTED\ (APPROVED|COMMENTED)$ ]] \
    || refuse "$pr" override "not policy-only (ci, mergeable, policy, quality: ${lanes})" \
      "An owner override covers only the policy review's blockers. Wait for CI and the quality review, fix anything else, then re-run."
  comments=$("$GH" api --paginate "repos/${owner}/${repo}/issues/${pr}/comments" --jq '.[].body') \
    || { echo "error: cannot read the comments on ${owner}/${repo}#${pr}; check gh auth and re-run" >&2; exit 2; }
  [[ "$comments" == *"<!-- owner-override ${sha} -->"* ]] \
    || refuse "$pr" override "unrecorded on ${sha}" \
      "Post the override comment for this head (release Step 7, Owner Override) before merging."
}

main() {
  local delete_branch=() override=false
  if (( $# < 4 )); then
    echo "usage: $0 <owner> <repo> <pr-number> <step-5-snapshot-file> [--delete-branch] [--owner-override]" >&2
    exit 2
  fi
  local arg
  for arg in "${@:5}"; do
    case "$arg" in
      --delete-branch) delete_branch=(--delete-branch) ;;
      --owner-override) override=true ;;
      *) echo "usage: $0 <owner> <repo> <pr-number> <step-5-snapshot-file> [--delete-branch] [--owner-override]" >&2; exit 2 ;;
    esac
  done
  local owner="$1" repo="$2" pr="$3" read_file="$4" sha read_feedback
  [[ "$pr" =~ ^[1-9][0-9]*$ ]] || { echo "error: pr-number must be a positive integer, got '${pr}'" >&2; exit 2; }
  command -v jq >/dev/null 2>&1 || { echo "error: jq is not installed; install it and re-run" >&2; exit 2; }
  read_feedback=$(jq -cS "$FEEDBACK" "$read_file" 2>/dev/null) \
    || { echo "error: cannot read a Step 5 snapshot from '${read_file}'; save the watch's stdout to a file and pass it" >&2; exit 2; }
  sha=$(jq -r '.head_sha' <<<"$read_feedback")
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo "error: the snapshot in '${read_file}' has no full head_sha; pass the Step 5 watch output" >&2; exit 2; }

  local rc=0 closing
  closing=$("${CLOSING_CMD[@]}" "$owner" "$repo" "$pr") || rc=$?
  case $rc in
    0) ;;
    1) refuse "$pr" closing_issues "$(jq -r '.verdict // "unlinked"' <<<"$closing" 2>/dev/null || echo unlinked)" \
         "Add a closing keyword, a 'Part of #N' line or a 'No issue' line to the PR body (release Step 2)." ;;
    *) echo "error: check-closing-issues.py failed (rc=${rc}) for ${owner}/${repo}#${pr}; fix the reported cause and re-run" >&2; exit 2 ;;
  esac

  local snapshot result head
  rc=0
  snapshot=$("${WATCH_CMD[@]}" "$owner" "$repo" "$pr") || rc=$?
  case $rc in
    0|1) ;;
    *) echo "error: watch-pr-reviews.sh failed (rc=${rc}) for ${owner}/${repo}#${pr}; fix the reported cause and re-run" >&2; exit 2 ;;
  esac
  result=$(jq -r '.watch.result' <<<"$snapshot")
  head=$(jq -r '.head_sha' <<<"$snapshot")
  [[ "$head" == "$sha" ]] || refuse "$pr" head "moved to ${head}" \
    "The head changed after your Step 5 read. Read the reviews on the new head, then pass that snapshot."
  if [[ "$override" == true && "$result" == changes_requested ]]; then
    check_override "$owner" "$repo" "$pr" "$sha" "$snapshot"
  else
    [[ "$result" == ready ]] || refuse "$pr" reviews "$result" \
      "Return to release Step 5 or 6, read every review body and inline comment, address blockers, and re-run once the watch is ready."
  fi
  [[ "$(jq -cS "$FEEDBACK" <<<"$snapshot")" == "$read_feedback" ]] || refuse "$pr" feedback "changed since the read" \
    "A review body or inline comment was added or edited after your Step 5 read. Read the new snapshot in full, then pass it."

  "$GH" pr merge "$pr" --repo "${owner}/${repo}" --merge --match-head-commit "$sha" ${delete_branch[@]+"${delete_branch[@]}"} >&2 \
    || { echo "error: gh pr merge failed for ${owner}/${repo}#${pr}; read gh's message above, then re-run" >&2; exit 2; }
  jq -cn --argjson pr "$pr" --arg sha "$sha" '{merged: true, pr: $pr, head_sha: $sha}'
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
