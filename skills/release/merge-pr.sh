#!/usr/bin/env bash
# Merge a PR only when Step 7's predicate holds on the head the caller read.
#
# Re-checks live, keeps no state: the PR's issue declaration
# (check-closing-issues.py), then the review and CI gates (watch-pr-reviews.sh,
# which returns at once when they already hold). Merges with
# --match-head-commit, so a push after the caller's Step 5 read refuses.
#
# Usage: merge-pr.sh OWNER REPO PR HEAD_SHA [--delete-branch]
#   HEAD_SHA  the head_sha of the Step 5 snapshot whose bodies were read.
# stdout: {"merged": true, "pr": N, "head_sha": "..."} or
#         {"merged": false, "pr": N, "gate": "closing_issues|reviews|head", "result": "..."}
# Exit: 0 merged; 1 refused by a gate (stderr names it and the remedy);
#       2 usage, setup or tool failure.
# Env: MERGE_PR_GH, MERGE_PR_CLOSING_CMD, MERGE_PR_WATCH_CMD override the
#      commands, for tests only.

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
CLOSING_CMD="${MERGE_PR_CLOSING_CMD:-python3 ${SCRIPT_DIR}/check-closing-issues.py}"
WATCH_CMD="${MERGE_PR_WATCH_CMD:-bash ${SCRIPT_DIR}/watch-pr-reviews.sh}"

refuse() {
  local pr="$1" gate="$2" result="$3" remedy="$4"
  jq -cn --argjson pr "$pr" --arg gate "$gate" --arg result "$result" \
    '{merged: false, pr: $pr, gate: $gate, result: $result}'
  echo "merge refused for PR #${pr}: ${gate} gate is ${result}. ${remedy}" >&2
  exit 1
}

main() {
  local delete_branch=()
  if [[ $# -eq 5 && "$5" == --delete-branch ]]; then
    delete_branch=(--delete-branch)
  elif [[ $# -ne 4 ]]; then
    echo "usage: $0 <owner> <repo> <pr-number> <head-sha> [--delete-branch]" >&2
    exit 2
  fi
  local owner="$1" repo="$2" pr="$3" sha="$4"
  [[ "$pr" =~ ^[1-9][0-9]*$ ]] || { echo "error: pr-number must be a positive integer, got '${pr}'" >&2; exit 2; }
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo "error: head-sha must be a full 40-character SHA from the Step 5 snapshot, got '${sha}'" >&2; exit 2; }
  command -v jq >/dev/null 2>&1 || { echo "error: jq is not installed; install it and re-run" >&2; exit 2; }

  local rc=0 closing
  # shellcheck disable=SC2086  # the command string carries its interpreter.
  closing=$($CLOSING_CMD "$owner" "$repo" "$pr") || rc=$?
  case $rc in
    0) ;;
    1) refuse "$pr" closing_issues "$(jq -r '.verdict // "unlinked"' <<<"$closing" 2>/dev/null || echo unlinked)" \
         "Add a closing keyword, a 'Part of #N' line or a 'No issue' line to the PR body (release Step 2)." ;;
    *) echo "error: check-closing-issues.py failed (rc=${rc}) for ${owner}/${repo}#${pr}; fix the reported cause and re-run" >&2; exit 2 ;;
  esac

  local snapshot result head
  rc=0
  # shellcheck disable=SC2086
  snapshot=$($WATCH_CMD "$owner" "$repo" "$pr") || rc=$?
  case $rc in
    0|1) ;;
    *) echo "error: watch-pr-reviews.sh failed (rc=${rc}) for ${owner}/${repo}#${pr}; fix the reported cause and re-run" >&2; exit 2 ;;
  esac
  result=$(jq -r '.watch.result' <<<"$snapshot")
  head=$(jq -r '.head_sha' <<<"$snapshot")
  [[ "$result" == ready ]] || refuse "$pr" reviews "$result" \
    "Return to release Step 5 or 6, read every review body and inline comment, address blockers, and re-run once the watch is ready."
  [[ "$head" == "$sha" ]] || refuse "$pr" head "moved to ${head}" \
    "The head changed after your Step 5 read. Read the reviews on the new head, then pass its head_sha."

  "$GH" pr merge "$pr" --repo "${owner}/${repo}" --merge --match-head-commit "$sha" ${delete_branch[@]+"${delete_branch[@]}"} >&2 \
    || { echo "error: gh pr merge failed for ${owner}/${repo}#${pr}; read gh's message above, then re-run" >&2; exit 2; }
  jq -cn --argjson pr "$pr" --arg sha "$sha" '{merged: true, pr: $pr, head_sha: $sha}'
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
