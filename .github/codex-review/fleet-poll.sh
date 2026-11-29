#!/usr/bin/env bash
# Enumerate the open pull requests across the reviewer App's installation that
# still need a review, and emit them as a JSON worklist for the central
# fleet reviewer. Stateless — no state file: a PR needs review unless the App has
# posted a live verdict in the requested lane on the PR's current head SHA.
# Quality also requires the analyzed commit to match the PR head.
#
# Env:
#   GH_TOKEN        App installation token, scoped to every installed repo
#   REVIEWER_LOGIN  the App's bot login, e.g. "coding-policy-fleet-reviewer[bot]"
# Out: JSON array on stdout, one entry per PR needing review:
#   [{"owner":..,"repo":..,"number":N,"base_ref":..,"head_sha":..}, ...]
# Exit: 0 on success (array may be empty); non-zero with a stderr diagnostic.
set -euo pipefail

REVIEW_LANE="${REVIEW_LANE:-policy}"
case "$REVIEW_LANE" in
  policy|quality) ;;
  *) echo "error: REVIEW_LANE must be policy or quality" >&2; exit 2 ;;
esac
REVIEW_MODULE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../skills/release" && pwd)"
# shellcheck source=skills/release/review-lanes.sh
if ! source "$REVIEW_MODULE_DIR/review-lanes.sh"; then
  echo "error: cannot load ${REVIEW_MODULE_DIR}/review-lanes.sh — restore the complete coding-policy checkout and retry" >&2
  exit 2
fi

command -v jq >/dev/null 2>&1 || { echo "error: jq is not installed" >&2; exit 2; }

main() {
  : "${REVIEWER_LOGIN:?set REVIEWER_LOGIN to the reviewer App bot login, e.g. coding-policy-fleet-reviewer[bot]}"
  if [[ "$REVIEW_LANE" == quality ]]; then
    declare -F require_quality_selector >/dev/null || {
      echo "error: incompatible $REVIEW_MODULE_DIR/review-lanes.sh — reinstall the matching coding-policy release helpers and retry" >&2
      return 2
    }
    require_quality_selector || return
  fi

  local repos
  # Retired repositories cannot accept reviews, even when old PRs remain open.
  repos=$(gh api --paginate /installation/repositories \
    --jq '.repositories[] | select(.archived != true and .disabled != true) | .full_name') \
    || { echo "error: could not list installation repositories — check GH_TOKEN (App installation token)" >&2; exit 1; }

  local worklist="[]"
  local full owner repo prs_json pr number base head headrepo reviews_json reviewed state
  while IFS= read -r full; do
    [[ -n "$full" ]] || continue
    owner=${full%%/*}; repo=${full#*/}

    # Opt-in marker guard: review a repo only if it carries the marker file. This
    # lets the App be installed on ALL repos while only opted-in repos are
    # reviewed. 404 = not opted in (skip silently); any other error = uncertain
    # (warn and skip so a transient failure never mass-skips reviews).
    local merr
    if merr=$(gh api "/repos/${full}/contents/.github/fleet-review-enabled" 2>&1 1>/dev/null); then
      :  # marker present — opted in
    elif grep -q "HTTP 404" <<<"$merr"; then
      continue
    else
      echo "warn: could not check the fleet-review marker for ${full} (${merr}) — skipping this cycle" >&2
      continue
    fi

    if ! prs_json=$(gh api --paginate "/repos/${full}/pulls?state=open&per_page=100"); then
      echo "warn: could not list open PRs for ${full} — skipping this repo" >&2
      continue
    fi

    # Guard the PR-list parse explicitly: a jq shape/parse failure must skip the
    # repo loudly, never yield a silent empty worklist (rules/error-handling.md).
    local pr_lines
    if ! pr_lines=$(jq -c '.[] | {number, base: .base.ref, head: .head.sha, headrepo: .head.repo.full_name}' <<<"$prs_json"); then
      echo "warn: could not parse the open-PR list for ${full} — skipping this repo" >&2
      continue
    fi

    while IFS= read -r pr; do
      [[ -n "$pr" ]] || continue
      number=$(jq -r '.number'  <<<"$pr")
      base=$(jq -r   '.base'    <<<"$pr")
      head=$(jq -r   '.head'    <<<"$pr")
      headrepo=$(jq -r '.headrepo // ""' <<<"$pr")

      # Skip fork PRs — the App token cannot fetch a head from an un-installed
      # fork; those are adopted via the adopt-fork-pr flow, same as before.
      [[ "$headrepo" == "$full" ]] || continue

      if ! reviews_json=$(gh api --paginate "/repos/${full}/pulls/${number}/reviews"); then
        echo "warn: could not read reviews for ${full}#${number} — treating as needs-review" >&2
        reviews_json="[]"
      fi
      if [[ "$REVIEW_LANE" == quality ]]; then
        if ! state=$(latest_live_quality_state "$head" <<<"$reviews_json"); then
          echo "warn: quality review unresolved for ${full}#${number} — inspect 'gh api --paginate repos/${full}/pulls/${number}/reviews' and retry" >&2
          continue
        fi
        case "$state" in
          APPROVED|COMMENTED|CHANGES_REQUESTED)
            [[ "$REVIEWER_LOGIN" == "$CLAUDE_REVIEW_LOGIN" ]] && continue ;;
          none) ;;
          *) echo "error: unexpected quality state for ${full}#${number} — reinstall the matching coding-policy release helpers and retry" >&2; return 2 ;;
        esac
      else
        # A dismissed latest policy verdict reopens the head for review.
        reviewed=$(jq -s --arg who "$REVIEWER_LOGIN" --arg sha "$head" \
          "$(review_lanes_jq)"' [(add // [])[] | select(.user.login == $who and .commit_id == $sha
            and (.state | IN("APPROVED", "COMMENTED", "CHANGES_REQUESTED", "DISMISSED"))
            and in_review_lane("policy") and policy_review_at($sha))]
          | max_by(.submitted_at) | . != null and .state != "DISMISSED"' <<<"$reviews_json")
        [[ "$reviewed" == "true" ]] && continue
      fi

      worklist=$(jq -c \
        --arg o "$owner" --arg r "$repo" --argjson n "$number" --arg b "$base" --arg h "$head" \
        '. + [{owner:$o, repo:$r, number:$n, base_ref:$b, head_sha:$h}]' <<<"$worklist")
    done <<<"$pr_lines"
  done <<<"$repos"

  printf '%s\n' "$worklist"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
