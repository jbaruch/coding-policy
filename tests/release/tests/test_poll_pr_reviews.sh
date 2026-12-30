#!/usr/bin/env bash
# Outcome-based tests for poll-pr-reviews.sh, focused on the new
# `merge_state` output path: `fetch_merge_state` must return the
# `{status, mergeable}` envelope keyed off GitHub's `mergeStateStatus`
# and `mergeable` fields, and `main` must surface that envelope as a
# top-level field in the snapshot JSON.
#
# Approach: source the script (its main() guard prevents auto-run when
# sourced) and override `gh` with a shell function that returns
# fixture JSON for the two surfaces poll-pr-reviews.sh calls —
# `gh pr checks` and `gh pr view --json` (merge state, head SHA and head ref) —
# plus the two `gh api` surfaces for reviews/comments. jq runs locally
# so the script's filter logic is exercised, not duplicated in the test.
#
# Run: bash tests/release/tests/test_poll_pr_reviews.sh
# Exit 0 on all-pass; non-zero with a per-test diagnostic on failure.

set -uo pipefail

SCRIPT="$(cd "$(dirname "$0")/../../../skills/release" && pwd)/poll-pr-reviews.sh"
[[ -x "$SCRIPT" ]] || { echo "fatal: poll-pr-reviews.sh not executable at $SCRIPT" >&2; exit 2; }

# shellcheck disable=SC1090  # ShellCheck cannot resolve the dynamically constructed source path.
source "$SCRIPT" || true
set +e

OBSERVED_REVIEW=$(python3 "${SCRIPT%/skills/*}/tests/fixtures/quality_review_5962464346.py") || exit 2

FAIL_COUNT=0
COPILOT_COMMENT_LOGINS=("Copilot" "copilot-pull-request-reviewer[bot]")
PASS_COUNT=0

# The head SHA the mock's `gh pr view` returns. A review fixture whose
# commit_id equals this is "fresh" (bound to head); anything else is "stale"
# and its verdict resolves to state "none" (#186).
HEAD_SHA="d8b9a1e0ea8706cf7ed95f04ca08092ae3d839ca"
OLD_SHA="0ld00000000000000000000000000000000000000"

assert_eq() {
  local label="$1" expected="$2" actual="$3"
  if [[ "$expected" == "$actual" ]]; then
    return 0
  fi
  echo "    FAIL: ${label}: expected '${expected}', got '${actual}'" >&2
  return 1
}

run() {
  local name="$1"; shift
  if "$@"; then
    PASS_COUNT=$((PASS_COUNT + 1))
    echo "  pass: $name" >&2
  else
    FAIL_COUNT=$((FAIL_COUNT + 1))
    echo "  FAIL: $name" >&2
  fi
}

# Mock `gh` — supports the four invocations poll-pr-reviews.sh issues.
# MOCK_MERGE_STATE selects the fixture for `gh pr view`; other surfaces
# return minimal fixtures so main() can complete.
gh() {
  if [[ "${MOCK_COPILOT_UNAVAILABLE:-0}" == 1 ]]; then
    case "$*" in
      *graphql*|*timeline*) echo "Copilot endpoints unavailable" >&2; return 1 ;;
    esac
  fi
  case "$1" in
    pr)
      local subcmd="$2"
      shift 2
      case "$subcmd" in
        view)
          # Contract: `gh pr view <N> --repo <o/r> --json mergeStateStatus,mergeable,headRefOid,headRefName,headRepository,headRepositoryOwner`.
          # Validate the --json args explicitly so a regression that drops --json
          # or asks for the wrong fields surfaces as a loud mock failure rather
          # than passing silently against a permissive stub.
          local saw_json=0 json_args=""
          while [[ $# -gt 0 ]]; do
            case "$1" in
              --json) saw_json=1; json_args="${2:-}"; shift 2 ;;
              *)      shift ;;
            esac
          done
          [[ $saw_json -eq 1 ]] || { echo "mock gh pr view: missing --json flag (contract: --json mergeStateStatus,mergeable,headRefOid,headRefName,headRepository,headRepositoryOwner)" >&2; return 99; }
          [[ "$json_args" == "mergeStateStatus,mergeable,headRefOid,headRefName,headRepository,headRepositoryOwner" ]] || { echo "mock gh pr view: wrong --json args: '${json_args}' (expected 'mergeStateStatus,mergeable,headRefOid,headRefName,headRepository,headRepositoryOwner')" >&2; return 99; }
          # headRefOid is the head SHA review verdicts are bound to. Tests that
          # exercise verdict resolution set review fixtures' commit_id to
          # HEAD_SHA (fresh) or something else (stale) — see HEAD_SHA below.
          case "${MOCK_MERGE_STATE:-}" in
            clean)        echo '{"mergeStateStatus":"CLEAN","mergeable":"MERGEABLE","headRefOid":"'"$HEAD_SHA"'"}' ;;
            dirty)        echo '{"mergeStateStatus":"DIRTY","mergeable":"CONFLICTING","headRefOid":"'"$HEAD_SHA"'"}' ;;
            unknown)      echo '{"mergeStateStatus":"UNKNOWN","mergeable":"UNKNOWN","headRefOid":"'"$HEAD_SHA"'"}' ;;
            no-head)      echo '{"mergeStateStatus":"CLEAN","mergeable":"MERGEABLE","headRefOid":""}' ;;
            *) echo "mock gh: unknown MOCK_MERGE_STATE='${MOCK_MERGE_STATE:-}'" >&2; return 2 ;;
          esac
          ;;
        checks)
          # gh pr checks <N> --repo <o/r> --json name,bucket
          echo "${MOCK_CHECKS_BODY:-[]}"
          [[ -z "${MOCK_CHECKS_STDERR:-}" ]] || echo "$MOCK_CHECKS_STDERR" >&2
          return "${MOCK_CHECKS_RC:-0}"
          ;;
        *) echo "mock gh pr: unsupported subcommand: $subcmd" >&2; return 2 ;;
      esac
      ;;
    api)
      # gh api --paginate repos/<o>/<r>/pulls/<N>/reviews?per_page=100
      # gh api --paginate repos/<o>/<r>/pulls/<N>/comments?per_page=100
      # The script pipes the raw paginated output through `jq -s` itself,
      # so this mock no longer forwards `--jq`. It echoes a fixture body
      # keyed off the path; tests can simulate multiple pages by setting
      # MOCK_REVIEWS_BODY / MOCK_COMMENTS_BODY to several concatenated
      # JSON arrays (what `gh api --paginate` actually emits across pages).
      shift  # consume "api"
      local path="" saw_paginate=0
      while [[ $# -gt 0 ]]; do
        case "$1" in
          --paginate) saw_paginate=1; shift ;;
          --jq)       echo "mock gh api: --jq is incompatible with --paginate here; the script should jq -s externally" >&2; return 99 ;;
          *)          [[ -z "$path" ]] && path="$1"; shift ;;
        esac
      done
      [[ $saw_paginate -eq 1 ]] || { echo "mock gh api: missing --paginate (required so the script never silently misses page 2+)" >&2; return 99; }
      case "$path" in
        */actions/runs\?*) echo '{"total_count":0,"workflow_runs":[]}' ;;
        *reviews*)
          if [[ -n "${MOCK_REVIEW_READS:-}" ]]; then
            if [[ -s "$MOCK_REVIEW_READS" ]]; then
              printf '%s\n' "${MOCK_REVIEWS_NEXT:?}"
            else
              printf '%s\n' "${MOCK_REVIEWS_BODY:-[]}"
            fi
            printf 'read\n' >> "$MOCK_REVIEW_READS"
          else
            printf '%s\n' "${MOCK_REVIEWS_BODY:-[]}"
          fi ;;
        *comments*) echo "${MOCK_COMMENTS_BODY:-[]}" ;;
        *timeline*) echo "${MOCK_TIMELINE_BODY:-[]}" ;;
        *) echo "mock gh api: unsupported path: $path" >&2; return 2 ;;
      esac
      ;;
    *) echo "mock gh: unsupported invocation: $*" >&2; return 2 ;;
  esac
}

# --- test bodies ---

fixture_review_by() {
  slurp_api_array "repos/owner/repo/pulls/1/reviews?per_page=100" "review" | latest_review_by "$@"
}

fixture_comments_by() {
  slurp_api_array "repos/owner/repo/pulls/1/comments?per_page=100" "inline comment" | toplevel_comments_by "$@"
}

t_fetch_merge_state_clean_returns_mergeable_envelope() {
  MOCK_MERGE_STATE=clean
  local out status mergeable
  out=$(fetch_merge_state "owner" "repo" "1")
  status=$(echo "$out" | jq -r '.status')
  mergeable=$(echo "$out" | jq -r '.mergeable')
  assert_eq "status"    "CLEAN"     "$status"    || return 1
  assert_eq "mergeable" "MERGEABLE" "$mergeable"
}

t_fetch_merge_state_dirty_returns_conflicting_envelope() {
  MOCK_MERGE_STATE=dirty
  local out status mergeable
  out=$(fetch_merge_state "owner" "repo" "1")
  status=$(echo "$out" | jq -r '.status')
  mergeable=$(echo "$out" | jq -r '.mergeable')
  assert_eq "status"    "DIRTY"       "$status"    || return 1
  assert_eq "mergeable" "CONFLICTING" "$mergeable"
}

t_fetch_merge_state_unknown_returns_unknown_envelope() {
  MOCK_MERGE_STATE=unknown
  local out status mergeable
  out=$(fetch_merge_state "owner" "repo" "1")
  status=$(echo "$out" | jq -r '.status')
  mergeable=$(echo "$out" | jq -r '.mergeable')
  assert_eq "status"    "UNKNOWN" "$status"    || return 1
  assert_eq "mergeable" "UNKNOWN" "$mergeable"
}

t_main_surfaces_merge_state_as_top_level_field() {
  MOCK_MERGE_STATE=clean
  local out keys
  out=$(main "owner" "repo" "1")
  keys=$(echo "$out" | jq -r '.merge_state | "\(.status)|\(.mergeable)"')
  assert_eq "merge_state in main output" "CLEAN|MERGEABLE" "$keys"
}

t_main_propagates_dirty_state() {
  MOCK_MERGE_STATE=dirty
  local out keys
  out=$(main "owner" "repo" "1")
  keys=$(echo "$out" | jq -r '.merge_state | "\(.status)|\(.mergeable)"')
  assert_eq "merge_state in main output" "DIRTY|CONFLICTING" "$keys"
}

# Issue #83: on PRs with > 1 page of reviews, gh api without --paginate
# returns only page 1. The pre-fix `| last` filter then picked the last
# entry on page 1 — not the actual newest review on the last page — and
# the gate could approve a merge against stale data.
#
# Build a fixture that mimics what `gh api --paginate` actually emits:
# two concatenated JSON arrays. Page 1's last entry is a COMMENTED review
# at 17:00; page 2's last entry is a CHANGES_REQUESTED review at 18:04.
# A correct implementation must report CHANGES_REQUESTED@18:04.
t_latest_review_by_picks_from_last_page() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"APPROVED","submitted_at":"2026-05-18T16:00:00Z"},{"user":{"login":"github-actions[bot]"},"state":"COMMENTED","submitted_at":"2026-05-18T17:00:00Z"}][{"user":{"login":"github-actions[bot]"},"state":"CHANGES_REQUESTED","submitted_at":"2026-05-18T18:04:00Z"}]'
  local out state submitted_at
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  submitted_at=$(echo "$out" | jq -r '.submitted_at')
  assert_eq "state from last page"        "CHANGES_REQUESTED"     "$state"        || return 1
  assert_eq "submitted_at from last page" "2026-05-18T18:04:00Z"  "$submitted_at"
}

t_latest_review_by_returns_none_when_no_reviews() {
  MOCK_REVIEWS_BODY='[]'
  local out state submitted_at body
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  submitted_at=$(echo "$out" | jq -r '.submitted_at')
  body=$(echo "$out" | jq -r '.body')
  assert_eq "state for empty"        "none" "$state"        || return 1
  assert_eq "submitted_at for empty" "null" "$submitted_at" || return 1
  assert_eq "body for empty"         "null" "$body"
}

# A review's state classifies merge-gating, not whether its body must be read.
# A COMMENTED review with zero inline comments still carries a body the gate
# must surface so the agent reads it (rules/reviewer-feedback-reading.md).
t_latest_review_by_surfaces_body_text() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"COMMENTED","submitted_at":"2026-05-18T16:00:00Z","body":"Non-blocking, but the rename in foo.py:42 drops the retry guard."}]'
  local out state body
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  body=$(echo "$out" | jq -r '.body')
  assert_eq "state surfaced"  "COMMENTED" "$state" || return 1
  assert_eq "body surfaced verbatim" "Non-blocking, but the rename in foo.py:42 drops the retry guard." "$body"
}

t_latest_review_by_filters_other_logins_across_pages() {
  # Page 1: two human reviews + one bot review. Page 2: one human review
  # that's newer than the bot review. The bot's latest is still the page-1
  # bot review, even though the page-2 human is newer.
  MOCK_REVIEWS_BODY='[{"user":{"login":"alice"},"state":"COMMENTED","submitted_at":"2026-05-18T15:00:00Z"},{"user":{"login":"github-actions[bot]"},"state":"APPROVED","submitted_at":"2026-05-18T16:00:00Z"},{"user":{"login":"bob"},"state":"COMMENTED","submitted_at":"2026-05-18T16:30:00Z"}][{"user":{"login":"alice"},"state":"COMMENTED","submitted_at":"2026-05-18T17:00:00Z"}]'
  local out state submitted_at
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  submitted_at=$(echo "$out" | jq -r '.submitted_at')
  assert_eq "bot state"        "APPROVED"             "$state"        || return 1
  assert_eq "bot submitted_at" "2026-05-18T16:00:00Z" "$submitted_at"
}

# Same shape for comments: counts must sum across pages, not pick page 1
# alone. Mix in a non-target login and an in_reply_to_id to confirm the
# filter still discards both.
t_toplevel_comments_by_sums_across_pages() {
  MOCK_COMMENTS_BODY='[{"user":{"login":"github-actions[bot]"},"in_reply_to_id":null},{"user":{"login":"github-actions[bot]"},"in_reply_to_id":null},{"user":{"login":"alice"},"in_reply_to_id":null}][{"user":{"login":"github-actions[bot]"},"in_reply_to_id":null},{"user":{"login":"github-actions[bot]"},"in_reply_to_id":12345}]'
  local count
  count=$(fixture_comments_by "github-actions[bot]")
  assert_eq "top-level bot comments across both pages" "3" "$count"
}

t_toplevel_comments_by_returns_zero_for_no_comments() {
  MOCK_COMMENTS_BODY='[]'
  local count
  count=$(fixture_comments_by "github-actions[bot]")
  assert_eq "comments count for empty" "0" "$count"
}

# Copilot authors its REVIEW as `copilot-pull-request-reviewer[bot]` but its
# INLINE COMMENTS as `Copilot`. Counting comments against the review login
# matched nothing, so `inline_comments.copilot` read 0 on every PR — hiding real comments from the
# full reading required by the release skill.
t_toplevel_comments_by_counts_copilot_login() {
  MOCK_COMMENTS_BODY='[{"user":{"login":"Copilot"},"in_reply_to_id":null,"path":"a/b.md","body":"Real finding."}]'
  local count
  count=$(fixture_comments_by "${COPILOT_COMMENT_LOGINS[@]}")
  assert_eq "Copilot-authored comment is counted" "1" "$count"
}

# The review login must stay in the comment set: a regression that swapped one
# login for the other instead of matching both would pass the test above and
# still lose comments on any PR where Copilot posts under the review login.
t_toplevel_comments_by_matches_either_copilot_login() {
  MOCK_COMMENTS_BODY='[{"user":{"login":"Copilot"},"in_reply_to_id":null},{"user":{"login":"copilot-pull-request-reviewer[bot]"},"in_reply_to_id":null}]'
  local count
  count=$(fixture_comments_by "${COPILOT_COMMENT_LOGINS[@]}")
  assert_eq "both Copilot logins counted" "2" "$count"
}

t_toplevel_comments_by_excludes_replies_and_other_logins() {
  MOCK_COMMENTS_BODY='[{"user":{"login":"Copilot"},"in_reply_to_id":null},{"user":{"login":"Copilot"},"in_reply_to_id":991},{"user":{"login":"some-human"},"in_reply_to_id":null}]'
  local count
  count=$(fixture_comments_by "${COPILOT_COMMENT_LOGINS[@]}")
  assert_eq "replies and foreign logins excluded" "1" "$count"
}

# A degraded API response can put a non-object element (an error body, a bare
# string) in the array. Indexing it aborted jq mid-filter and failed the whole
# poll: watch-pr-reviews.sh then burned all 50 attempts and reported
# `pending_at_budget`, which reads as "no reviewer posted" rather than "the
# tool broke" (issue #300). Real comments around it must still be counted.
t_toplevel_comments_by_survives_non_object_element() {
  MOCK_COMMENTS_BODY='["Not Found",{"user":{"login":"Copilot"},"in_reply_to_id":null},{"user":{"login":"Copilot"},"in_reply_to_id":null}]'
  local count
  count=$(fixture_comments_by "${COPILOT_COMMENT_LOGINS[@]}" 2>/dev/null)
  assert_eq "count survives a non-object element" "2" "$count"
}

# The drop is visible, never silent: best-effort work that continues past a
# failure warns (rules/error-handling.md Shell Error Handling).
t_toplevel_comments_by_warns_on_non_object_element() {
  MOCK_COMMENTS_BODY='["Not Found",{"user":{"login":"Copilot"},"in_reply_to_id":null}]'
  local err
  err=$( { fixture_comments_by "${COPILOT_COMMENT_LOGINS[@]}" >/dev/null; } 2>&1 )
  case "$err" in
    *"1 non-object element"*) return 0 ;;
    *) echo "    FAIL: expected a non-object-element warning on stderr, got: '${err}'" >&2; return 1 ;;
  esac
}

# Same guard on the reviews surface — the merge gate reads it, and a
# non-object element carries no verdict, so dropping it cannot mask one.
t_latest_review_by_survives_non_object_element() {
  MOCK_REVIEWS_BODY='["Not Found",{"user":{"login":"github-actions[bot]"},"state":"APPROVED","submitted_at":"2026-05-18T16:00:00Z","body":"ok","commit_id":"'"$HEAD_SHA"'"}]'
  local out state
  out=$(fixture_review_by "github-actions[bot]" 2>/dev/null)
  state=$(echo "$out" | jq -r '.state')
  assert_eq "verdict survives a non-object element" "APPROVED" "$state"
}

# End-to-end: the poll returns a snapshot instead of failing, which is what
# kept watch-pr-reviews.sh from stalling to budget on a degraded response.
t_main_survives_non_object_comment_element() {
  local MOCK_REVIEWS_BODY='[]'
  MOCK_MERGE_STATE=clean
  MOCK_COMMENTS_BODY='["Not Found",{"user":{"login":"Copilot"},"in_reply_to_id":null}]'
  local out copilot
  out=$(main "owner" "repo" "1" 2>/dev/null) || return 1
  copilot=$(echo "$out" | jq -r '.inline_comments.copilot')
  assert_eq "snapshot still produced, Copilot comment counted" "1" "$copilot"
}

# End-to-end through main() — the path the Step 7 merge gate actually reads.
# Codex and Copilot counts must not bleed into each other.
t_main_counts_copilot_comments_in_snapshot() {
  local MOCK_REVIEWS_BODY='[]'
  MOCK_MERGE_STATE=clean
  MOCK_COMMENTS_BODY='[{"user":{"login":"Copilot"},"in_reply_to_id":null},{"user":{"login":"github-actions[bot]"},"in_reply_to_id":null},{"user":{"login":"github-actions[bot]"},"in_reply_to_id":null}]'
  local out counts
  out=$(main "owner" "repo" "1")
  counts=$(echo "$out" | jq -r '.inline_comments | "\(.codex)|\(.copilot)"')
  assert_eq "inline_comments {codex|copilot}" "2|1" "$counts"
}

# coding-policy#202: consumer PRs are reviewed by the central fleet App
# `coding-policy-fleet-reviewer[bot]`, not `github-actions[bot]`. A watcher that
# only knew the latter sat blind at `none` on every consumer PR. The policy
# reviewer must resolve across BOTH logins.
t_latest_review_by_resolves_fleet_app_login() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"coding-policy-fleet-reviewer[bot]"},"state":"APPROVED","submitted_at":"2026-07-21T05:15:00Z"}]'
  local out state
  out=$(fixture_review_by "${CODEX_REVIEW_LOGINS[@]}")
  state=$(echo "$out" | jq -r '.state')
  assert_eq "fleet-App review resolves to policy state" "APPROVED" "$state"
}

# Only one policy reviewer posts per PR, but resolving across both logins must
# still return the newest verdict when (hypothetically) both appear.
t_latest_review_by_policy_reviewer_picks_newest_across_logins() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"COMMENTED","submitted_at":"2026-07-21T05:00:00Z"},{"user":{"login":"coding-policy-fleet-reviewer[bot]"},"state":"CHANGES_REQUESTED","submitted_at":"2026-07-21T05:10:00Z"}]'
  local out state
  out=$(fixture_review_by "${CODEX_REVIEW_LOGINS[@]}")
  state=$(echo "$out" | jq -r '.state')
  assert_eq "newest policy verdict across both logins" "CHANGES_REQUESTED" "$state"
}

# Fail-safe: an active CHANGES_REQUESTED from one policy-reviewer identity must
# NOT be masked by a LATER clean review from the other identity — a gating
# watcher that surfaced the newest-overall would think the reviewer was clean
# while GitHub still blocked the merge.
t_latest_review_by_changes_requested_not_masked_by_later_other_login() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"CHANGES_REQUESTED","submitted_at":"2026-07-21T05:00:00Z"},{"user":{"login":"coding-policy-fleet-reviewer[bot]"},"state":"COMMENTED","submitted_at":"2026-07-21T05:10:00Z"}]'
  local out state
  out=$(fixture_review_by "${CODEX_REVIEW_LOGINS[@]}")
  state=$(echo "$out" | jq -r '.state')
  assert_eq "active block not masked by later clean review" "CHANGES_REQUESTED" "$state"
}

t_main_surfaces_fleet_app_review_as_codex() {
  MOCK_MERGE_STATE=clean
  MOCK_REVIEWS_BODY='[{"id":1,"user":{"login":"coding-policy-fleet-reviewer[bot]"},"state":"APPROVED","submitted_at":"2026-07-21T05:15:00Z","commit_id":"'"$HEAD_SHA"'","body":"<!-- codex-policy-sha schema_version=2 '"$HEAD_SHA"' -->"}]'
  local out state
  out=$(main "owner" "repo" "1")
  state=$(echo "$out" | jq -r '.reviews.codex.state')
  assert_eq "fleet-App review surfaced as .reviews.codex.state" "APPROVED" "$state"
}

t_toplevel_comments_by_counts_fleet_app_login() {
  MOCK_COMMENTS_BODY='[{"user":{"login":"coding-policy-fleet-reviewer[bot]"},"in_reply_to_id":null}]'
  local count
  count=$(fixture_comments_by "${CODEX_COMMENT_LOGINS[@]}")
  assert_eq "fleet-App inline comment counted for policy reviewer" "1" "$count"
}

# A login's own latest review must be selected by submitted_at, NOT by the
# API's array position: jq group_by preserves input order within a group, so
# if the reviews API returns a login's reviews out of chronological order, a
# `last`-based pick would gate on a superseded verdict. Here the newest review
# (CHANGES_REQUESTED @18:00) is NOT last in the input — a correct max_by pick
# surfaces it; a `last` pick would wrongly return the APPROVED @16:00.
t_latest_review_by_picks_max_by_time_not_array_position() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"CHANGES_REQUESTED","submitted_at":"2026-07-25T18:00:00Z"},{"user":{"login":"github-actions[bot]"},"state":"COMMENTED","submitted_at":"2026-07-25T17:00:00Z"},{"user":{"login":"github-actions[bot]"},"state":"APPROVED","submitted_at":"2026-07-25T16:00:00Z"}]'
  local out state submitted_at
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  submitted_at=$(echo "$out" | jq -r '.submitted_at')
  assert_eq "latest by time, not array position" "CHANGES_REQUESTED"     "$state"        || return 1
  assert_eq "latest submitted_at"                "2026-07-25T18:00:00Z"  "$submitted_at"
}

# GitHub review states outside the snapshot schema (DISMISSED, PENDING) are
# not live verdicts, but watch-pr-reviews.sh treats any non-"none" state as
# "a bot posted" and would let one satisfy the ready gate. They must normalize
# to "none".
t_latest_review_by_normalizes_dismissed_to_none() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"DISMISSED","submitted_at":"2026-07-25T16:00:00Z","body":"was dismissed"}]'
  local out state
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  assert_eq "DISMISSED normalizes to none" "none" "$state"
}

t_latest_review_by_normalizes_pending_to_none() {
  MOCK_REVIEWS_BODY='[{"user":{"login":"github-actions[bot]"},"state":"PENDING","submitted_at":"2026-07-25T16:00:00Z"}]'
  local out state
  out=$(fixture_review_by "github-actions[bot]")
  state=$(echo "$out" | jq -r '.state')
  assert_eq "PENDING normalizes to none" "none" "$state"
}

# --- #186: review verdicts bound to the PR head SHA ---

# A verdict on the current head passes through unchanged, flagged not-stale.
t_resolve_against_head_fresh_passes_through() {
  local review out state stale
  review='{"state":"APPROVED","submitted_at":"2026-07-25T10:00:00Z","body":"<!-- codex-policy-sha schema_version=2 '"$HEAD_SHA"' -->","commit_id":"'"$HEAD_SHA"'"}'
  out=$(resolve_review_against_head "$review" "$HEAD_SHA")
  state=$(echo "$out" | jq -r '.state')
  stale=$(echo "$out" | jq -r '.stale')
  assert_eq "fresh review keeps its state" "APPROVED" "$state" || return 1
  assert_eq "fresh review not stale"       "false"    "$stale"
}

# A verdict on a superseded SHA collapses to "none" (absent, not clean) with
# stale=true, but keeps its body/commit_id visible for diagnosis. This is the
# #186 fix: a stale APPROVED/COMMENTED must not read as a live clean verdict.
t_resolve_against_head_stale_collapses_to_none() {
  local review out state stale body commit
  review='{"state":"APPROVED","submitted_at":"2026-07-25T09:00:00Z","body":"reviewed old code","commit_id":"'"$OLD_SHA"'"}'
  out=$(resolve_review_against_head "$review" "$HEAD_SHA")
  state=$(echo "$out" | jq -r '.state')
  stale=$(echo "$out" | jq -r '.stale')
  body=$(echo "$out" | jq -r '.body')
  commit=$(echo "$out" | jq -r '.commit_id')
  assert_eq "stale review resolves to none" "none"                "$state"  || return 1
  assert_eq "stale review flagged stale"    "true"                "$stale"  || return 1
  assert_eq "stale verdict body kept"       "reviewed old code"   "$body"   || return 1
  assert_eq "stale verdict commit kept"     "$OLD_SHA"            "$commit"
}

# GitHub may reattach an old review to a new commit. The trusted publisher's
# first line records which revision it actually reviewed.
t_reattributed_policy_approval_stays_pending() {
  local review out
  review=$(jq -cn --arg head "$HEAD_SHA" --arg old "$OLD_SHA" '
    {state:"APPROVED", submitted_at:"2026-07-25T09:00:00Z", commit_id:$head,
     body:"<!-- codex-policy-sha schema_version=2 \($old) -->"}') || return 1
  out=$(resolve_review_against_head "$review" "$HEAD_SHA") || return 1
  assert_eq "reattributed approval is stale" "none:true" "$(jq -r '[.state,.stale] | join(":")' <<<"$out")"
}

# A genuinely-absent review (never posted) stays none, stale=false — an agent
# can tell "never reviewed" (stale false) from "reviewed older commit" (true).
t_resolve_against_head_none_stays_none_not_stale() {
  local review out state stale
  review='{"state":"none","submitted_at":null,"body":null,"commit_id":null}'
  out=$(resolve_review_against_head "$review" "$HEAD_SHA")
  state=$(echo "$out" | jq -r '.state')
  stale=$(echo "$out" | jq -r '.stale')
  assert_eq "absent review stays none"        "none"  "$state" || return 1
  assert_eq "absent review is not stale" "false" "$stale"
}

# End-to-end #186 symptom 2 (false ready): a stale COMMENTED from an earlier
# SHA must NOT surface as a live verdict — it collapses to none so the watcher
# keeps waiting instead of merging unreviewed code.
t_main_stale_review_collapses_to_none() {
  MOCK_MERGE_STATE=clean
  MOCK_REVIEWS_BODY='[{"id":1,"user":{"login":"github-actions[bot]"},"state":"COMMENTED","submitted_at":"2026-07-25T09:00:00Z","body":"looks fine","commit_id":"'"$OLD_SHA"'"}]'
  local out state stale
  out=$(main "owner" "repo" "1")
  state=$(echo "$out" | jq -r '.reviews.codex.state')
  stale=$(echo "$out" | jq -r '.reviews.codex.stale')
  assert_eq "stale codex verdict reads none in snapshot" "none" "$state" || return 1
  assert_eq "stale codex verdict flagged stale"          "true" "$stale"
}

# A fresh verdict (commit_id == head) surfaces normally.
t_main_fresh_review_surfaces_state() {
  MOCK_MERGE_STATE=clean
  MOCK_REVIEWS_BODY='[{"id":1,"user":{"login":"github-actions[bot]"},"state":"APPROVED","submitted_at":"2026-07-25T10:00:00Z","body":"<!-- codex-policy-sha schema_version=2 '"$HEAD_SHA"' -->","commit_id":"'"$HEAD_SHA"'"}]'
  local out state stale
  out=$(main "owner" "repo" "1")
  state=$(echo "$out" | jq -r '.reviews.codex.state')
  stale=$(echo "$out" | jq -r '.reviews.codex.stale')
  assert_eq "fresh codex verdict surfaces" "APPROVED" "$state" || return 1
  assert_eq "fresh codex verdict not stale" "false"   "$stale"
}

# A dismissal leaves the body in review history and the policy lane waiting.
t_main_dismissal_requires_fresh_verdict() {
  local message out
  local MOCK_MERGE_STATE=clean MOCK_REVIEWS_BODY MOCK_TIMELINE_BODY
  for message in "dismissed by hand" "JUDGE-RULED: historical dismissal"; do
    MOCK_REVIEWS_BODY='[{"id":501,"user":{"login":"coding-policy-fleet-reviewer[bot]"},"state":"DISMISSED","submitted_at":"2026-07-25T10:00:00Z","body":"blocking","commit_id":"'"$HEAD_SHA"'"}]'
    MOCK_TIMELINE_BODY=$(jq -nc --arg message "$message" '[{event:"review_dismissed",dismissed_review:{review_id:501,dismissal_message:$message}}]')
    out=$(main owner repo 1) || return 1
    assert_eq "dismissal leaves policy pending" "none" "$(jq -r '.reviews.codex.state' <<<"$out")" || return 1
    assert_eq "dismissed body stays readable" "blocking" "$(jq -r '.review_bodies[0].body' <<<"$out")" || return 1
  done
  MOCK_REVIEWS_BODY=$(jq --arg head "$HEAD_SHA" '. + [{id:502,user:{login:"coding-policy-fleet-reviewer[bot]"},state:"APPROVED",submitted_at:"2026-07-25T11:00:00Z",body:("<!-- codex-policy-sha schema_version=2 " + $head + " -->"),commit_id:$head}]' <<<"$MOCK_REVIEWS_BODY")
  out=$(main owner repo 1) || return 1
  assert_eq "fresh verdict on the same head" "APPROVED" "$(jq -r '.reviews.codex.state' <<<"$out")"
}

t_main_surfaces_head_sha_top_level() {
  MOCK_MERGE_STATE=clean
  MOCK_REVIEWS_BODY='[]'
  local out head
  out=$(main "owner" "repo" "1")
  head=$(echo "$out" | jq -r '.head_sha')
  assert_eq "head_sha surfaced top-level" "$HEAD_SHA" "$head"
}

# Guard: an empty headRefOid must fail loudly, never silently void the review
# gate by marking every verdict stale.
t_main_no_head_sha_fails() {
  MOCK_MERGE_STATE=no-head
  MOCK_REVIEWS_BODY='[]'
  # Subshell: main() calls `exit` on the guard, which would otherwise
  # terminate this sourced test script rather than just the call.
  local rc=0
  ( main "owner" "repo" "1" ) >/dev/null 2>&1 || rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: main should exit non-zero on empty headRefOid, got rc=0" >&2; return 1; }
}

# --- #182: cancelled superseded runs are no-signal, not failure ---

# A cancelled bucket alongside a success is still success (the cancelled twin
# was superseded; its replacement concluded). Folding cancel into pending would
# have wedged this.
t_ci_status_cancel_with_success_is_success() {
  MOCK_MERGE_STATE=clean
  MOCK_CHECKS_BODY='[{"name":"CI","bucket":"success"},{"name":"CI","bucket":"cancel"}]'
  local out ci
  out=$(main "owner" "repo" "1")
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "success alongside a cancelled twin is success" "success" "$ci"
}

# Only cancels present (replacement not yet registered) → pending, so the
# watcher waits rather than concluding.
t_ci_status_only_cancels_is_pending() {
  MOCK_MERGE_STATE=clean
  MOCK_CHECKS_BODY='[{"name":"CI","bucket":"cancel"},{"name":"review","bucket":"cancel"}]'
  local out ci
  out=$(main "owner" "repo" "1")
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "all-cancelled reads pending" "pending" "$ci"
}

t_ci_status_unreplaced_cancel_with_other_passes_is_pending() {
  local MOCK_MERGE_STATE=clean
  local MOCK_CHECKS_BODY='[{"name":"extraction","bucket":"cancel"},{"name":"skill-review","bucket":"pass"},{"name":"trigger","bucket":"pass"}]'
  local out ci
  out=$(main "owner" "repo" "1")
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "other passing checks do not settle the cancelled job" "pending" "$ci"
}

t_ci_status_replacement_does_not_cover_another_cancelled_job() {
  local MOCK_MERGE_STATE=clean
  local MOCK_CHECKS_BODY='[{"name":"CI","bucket":"cancel"},{"name":"CI","bucket":"pass"},{"name":"deployment","bucket":"cancel"}]'
  local out ci
  out=$(main "owner" "repo" "1")
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "each cancelled check requires its own replacement" "pending" "$ci"
}

# A real failure on head still fails, even next to a cancelled run.
t_ci_status_fail_with_cancel_is_failure() {
  MOCK_MERGE_STATE=clean
  MOCK_CHECKS_BODY='[{"name":"CI","bucket":"fail"},{"name":"old","bucket":"cancel"}]'
  local out ci
  out=$(main "owner" "repo" "1")
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "a real fail still fails next to a cancel" "failure" "$ci"
}

# gh prints hints on stderr even when it succeeds (#986).
t_ci_status_ignores_stderr_hint_on_success() {
  local MOCK_MERGE_STATE=clean MOCK_CHECKS_BODY='[{"name":"CI","bucket":"pass"}]'
  local MOCK_CHECKS_STDERR='hint: use gh event listen instead of polling'
  local out ci
  out=$(main "owner" "repo" "1") || { echo "    FAIL: main exited non-zero on a stderr hint" >&2; return 1; }
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "a stderr hint leaves the checks JSON intact" "success" "$ci"
}

# The no-checks message arrives on stderr with a non-zero exit.
t_ci_status_no_checks_message_on_stderr_is_none() {
  local MOCK_MERGE_STATE=clean MOCK_CHECKS_BODY=''
  local MOCK_CHECKS_STDERR="no checks reported on the 'x' branch" MOCK_CHECKS_RC=1
  local out ci
  out=$(main "owner" "repo" "1") || { echo "    FAIL: main exited non-zero on no checks" >&2; return 1; }
  ci=$(echo "$out" | jq -r '.ci.status')
  assert_eq "no checks reads none" "none" "$ci"
}

# --- driver ---

t_main_reads_inline_bodies_and_replies_from_every_page() {
  local MOCK_MERGE_STATE=clean MOCK_REVIEWS_BODY='[]' MOCK_TIMELINE_BODY='[]'
  local MOCK_COMMENTS_BODY='[{"id":1,"user":{"login":"Copilot"},"body":"First finding","path":"a.py","line":4}]
[{"id":2,"user":{"login":"human"},"body":"Second finding","path":"b.py","line":8},{"id":3,"in_reply_to_id":1,"user":{"login":"owner"},"body":"Fixed in abc"}]'
  local out
  out=$(main owner repo 1) || return 1
  assert_eq "all comment bodies including replies" '["First finding","Second finding","Fixed in abc"]' \
    "$(printf '%s' "$out" | jq -c '[.inline_comment_bodies[].body]')" || return 1
  assert_eq "second-page location" 'b.py:8' \
    "$(printf '%s' "$out" | jq -r '.inline_comment_bodies[1] | .path + ":" + (.line | tostring)')"
}

t_main_reads_every_review_body_without_changing_bot_verdicts() {
  local MOCK_MERGE_STATE=clean MOCK_COMMENTS_BODY='[]' MOCK_TIMELINE_BODY='[]'
  local sha_line="<!-- codex-policy-sha schema_version=2 ${HEAD_SHA} -->"
  local MOCK_REVIEWS_BODY='[{"id":1,"user":{"login":"github-actions[bot]"},"state":"COMMENTED","body":"'"${sha_line}"'\n\nPolicy clear","commit_id":"'"$HEAD_SHA"'","submitted_at":"2026-10-07T00:00:00Z"},{"id":2,"user":{"login":"human"},"state":"APPROVED","body":"Read my concern","commit_id":"'"$OLD_SHA"'"}]
[{"id":3,"user":null,"state":"DISMISSED","body":"Historical concern"},{"id":4,"user":{"login":"human"},"state":"PENDING","body":"Pending concern"},{"id":5,"user":null,"body":""},{"id":6,"user":null,"body":null}]'
  local out expected_bodies
  out=$(main owner repo 1) || return 1
  expected_bodies=$(jq -cn --arg head "$HEAD_SHA" '["<!-- codex-policy-sha schema_version=2 " + $head + " -->\n\nPolicy clear","Read my concern","Historical concern","Pending concern"]')
  assert_eq "all nonempty bodies across authors, states and pages" \
    "$expected_bodies" \
    "$(printf '%s' "$out" | jq -c '[.review_bodies[].body]')" || return 1
  assert_eq "human identity and reviewed commit retained" "2:human:$OLD_SHA" \
    "$(printf '%s' "$out" | jq -r '.review_bodies[1] | (.id | tostring) + ":" + .author + ":" + .commit_id')" || return 1
  assert_eq "policy verdict still bot-specific" COMMENTED \
    "$(printf '%s' "$out" | jq -r '.reviews.codex.state')" || return 1
  assert_eq "other reviewers never fabricate a Copilot verdict" none \
    "$(printf '%s' "$out" | jq -r '.reviews.copilot.state')"
}

t_main_streams_large_review_and_comment_bodies() (
  local MOCK_MERGE_STATE=clean MOCK_TIMELINE_BODY='[]'
  local MOCK_REVIEWS_BODY MOCK_COMMENTS_BODY out
  MOCK_REVIEWS_BODY=$(jq -n '[{id:1, user:{login:"human"}, state:"COMMENTED", body:("r" * 160000)}]') || return 1
  MOCK_COMMENTS_BODY=$(jq -n '[{id:2, user:{login:"human"}, body:("c" * 160000)}]') || return 1
  # Model Linux's per-argument bound on every jq invocation, also on macOS.
  # The public snapshot must deliver both bodies intact without a large argv.
  jq() {
    local arg
    for arg in "$@"; do
      if [[ ${#arg} -gt 131072 ]]; then
        echo "fixture: JSON exceeds per-argument limit — stream it on stdin" >&2
        return 99
      fi
    done
    command jq "$@"
  }
  out=$(main owner repo 1) || return 1
  assert_eq "large review preserved" 160000 \
    "$(printf '%s' "$out" | jq '.review_bodies[0].body | length')" || return 1
  assert_eq "large inline comment preserved" 160000 \
    "$(printf '%s' "$out" | jq '.inline_comment_bodies[0].body | length')"
)

# `run_suite`, not `main`: the sourced script under test owns `main`.
# Progress goes to stderr; stdout carries one JSON result.
t_lanes_from_distinct_bots_are_independent() {
  local MOCK_MERGE_STATE=clean MOCK_TIMELINE_BODY='[]'
  local MOCK_REVIEWS_BODY
  MOCK_REVIEWS_BODY=$(jq -n --arg h "$HEAD_SHA" --arg q "$CLAUDE_REVIEW_LOGIN" '[
    {id:1,user:{login:"github-actions[bot]"},commit_id:$h,state:"CHANGES_REQUESTED",submitted_at:"2026-10-20T01:00:00Z",body:"<!-- codex-policy-sha schema_version=2 \($h) -->\n\nblocking policy"},
    {id:2,user:{login:$q},commit_id:$h,state:"COMMENTED",submitted_at:"2026-10-20T02:00:00Z",body:"<!-- coding-policy:claude-quality-review:v1 -->\n## Claude code review\n\nAdvisory.\n\nReviewed commit: \($h). Code quality and bugs only.\n"}]')
  local out
  out=$(main owner repo 1) || return 1
  assert_eq "policy block remains" "CHANGES_REQUESTED" "$(jq -r '.reviews.codex.state' <<<"$out")" || return 1
  assert_eq "quality comment arrives" "COMMENTED" "$(jq -r '.reviews.claude.state' <<<"$out")" || return 1
  local history order
  history=$(jq --argjson mismatch "$OBSERVED_REVIEW" '
    ($mismatch + {body: .[1].body}) as $bound
    | [(.[0] | .state="COMMENTED"), ($bound | .id -= 1 | .state="CHANGES_REQUESTED"),
       $mismatch, ($bound | .id += 1 | .state="COMMENTED")]' <<<"$MOCK_REVIEWS_BODY") || return 1
  for order in '.[]' 'reverse[]'; do
    MOCK_REVIEWS_BODY=$(jq -c "$order | [.]" <<<"$history") || return 1
    out=$(main owner repo 1) || return 1
    assert_eq "quality block remains" "CHANGES_REQUESTED" "$(jq -r '.reviews.claude.state' <<<"$out")" || return 1
    assert_eq "policy comment separate" "COMMENTED" "$(jq -r '.reviews.codex.state' <<<"$out")" || return 1
    assert_eq "all feedback retained" 4 "$(jq '.review_bodies | length' <<<"$out")" || return 1
  done
}

t_review_verdict_and_feedback_share_one_inventory() (
  local MOCK_MERGE_STATE=clean MOCK_REVIEWS_BODY MOCK_REVIEWS_NEXT MOCK_REVIEW_READS
  local policy_and_bound pages order first second
  MOCK_REVIEW_READS=$(mktemp) || return 1
  trap 'rm -f "$MOCK_REVIEW_READS"' EXIT
  policy_and_bound=$(jq -c '[{id:1,user:{login:"github-actions[bot]"},state:"APPROVED",commit_id,body:"<!-- codex-policy-sha schema_version=2 \(.commit_id) -->"},
    (. + {id:2,submitted_at:"2020-01-01T00:00:00Z",
      body:("<!-- coding-policy:claude-quality-review:v1 -->\nReviewed commit: " + .commit_id + ". Code quality and bugs only.")})]' <<<"$OBSERVED_REVIEW") || return 1
  MOCK_REVIEWS_NEXT=$policy_and_bound
  pages=$(jq -c --argjson initial "$policy_and_bound" '[$initial, [.]]' <<<"$OBSERVED_REVIEW") || return 1
  for order in '.[]' 'reverse[]'; do
    : > "$MOCK_REVIEW_READS" || return 1
    MOCK_REVIEWS_BODY=$(jq -c "$order" <<<"$pages") || return 1
    first=$(main owner repo 1) || return 1
    if ! jq -e '.reviews.codex.state == "APPROVED" and
      (.reviews.claude | .state == "none" and .stale == true) and
      any(.review_bodies[]; .id == 5962464346)' <<<"$first" >/dev/null; then
      echo "expected one snapshot to retain the mismatch and hold its quality verdict ($order)" >&2
      return 1
    fi
    assert_eq "one reviews read for the first snapshot" read "$(cat "$MOCK_REVIEW_READS")" || return 1
    second=$(main owner repo 1) || return 1
    assert_eq "next snapshot reflects the next inventory" APPROVED "$(jq -r '.reviews.claude.state' <<<"$second")" || return 1
    assert_eq "no mismatched feedback in the next inventory" false "$(jq 'any(.review_bodies[]; .id == 5962464346)' <<<"$second")" || return 1
  done
)

t_misattributed_quality_approval_keeps_release_pending() (
  local MOCK_REVIEWS_BODY MOCK_MERGE_STATE=clean out result rc=0 history recovered
  assert_eq "API attribution matches the requested head" "$HEAD_SHA" "$(jq -r .commit_id <<<"$OBSERVED_REVIEW")" || return 1
  # A newer inconsistent review must not revive an earlier valid approval.
  MOCK_REVIEWS_BODY=$(jq '[{id:3,user:{login:"github-actions[bot]"},state:"APPROVED",commit_id,body:"<!-- codex-policy-sha schema_version=2 \(.commit_id) -->"},
    (. + {id:1, submitted_at:"2020-01-01T00:00:00Z",
      body:("<!-- coding-policy:claude-quality-review:v1 -->\nReviewed commit: " + .commit_id + ". Code quality and bugs only.\n")}), .]' <<<"$OBSERVED_REVIEW") || return 1
  out=$(main owner repo 1) || return 1
  assert_eq "quality unresolved" none "$(jq -r '.reviews.claude.state' <<<"$out")" || return 1
  assert_eq "original review retained" "$(jq -r .body <<<"$OBSERVED_REVIEW")" "$(jq -r '.reviews.claude.body' <<<"$out")" || return 1
  history=$MOCK_REVIEWS_BODY
  local mutation
  for mutation in '.[1].id=5962464347' '.[2].body=null' '.[2].body="missing marker"' \
      '.[2].body=.[1].body | .[2].state="DISMISSED"' \
      '.[1].submitted_at=.[2].submitted_at' '(.[1].submitted_at=.[2].submitted_at) | reverse'; do
    MOCK_REVIEWS_BODY=$(jq "$mutation" <<<"$history") || return 1
    out=$(main owner repo 1) || return 1
    assert_eq "quality unresolved for $mutation" none "$(jq -r '.reviews.claude.state' <<<"$out")" || return 1
  done
  for mutation in '.[2].submitted_at=null' '.[2].submitted_at="2026-02-30T00:00:00Z"' '.[2].id="13"'; do
    MOCK_REVIEWS_BODY=$(jq "$mutation" <<<"$history") || return 1
    if (main owner repo 1) >/dev/null; then
      echo "expected unreadable submission order to stop the snapshot ($mutation)" >&2; return 1
    fi
  done
  # A later valid submission settles readiness even with an outstanding draft.
  MOCK_REVIEWS_BODY=$(jq '. + [(.[1] + {id:5962464347,submitted_at:.[2].submitted_at}),
    (.[2] + {id:5962464348,state:"PENDING",submitted_at:null})]' <<<"$history") || return 1
  recovered=$(main owner repo 1) || return 1
  assert_eq "fresh approval accepted" APPROVED "$(jq -r '.reviews.claude.state' <<<"$recovered")" || return 1

  export WATCH_PR_REVIEWS_INTERVAL_SEC=1 WATCH_PR_REVIEWS_BUDGET_SEC=1
  # shellcheck disable=SC1090,SC1091  # Load the ordinary watcher alongside the tested poll.
  source "${SCRIPT%/*}/watch-pr-reviews.sh" || [[ $? == 1 ]] || return 1
  set +e
  # shellcheck disable=SC2329  # Called by the sourced watcher.
  fetch_snapshot() { printf '%s' "$out"; }
  result=$(main owner repo 1) || rc=$?
  assert_eq "unresolved watch exit" 1 "$rc" || return 1
  assert_eq "release waits for quality" pending_at_budget "$(jq -r '.watch.result' <<<"$result")" || return 1
  out=$recovered
  result=$(main owner repo 1) || return 1
  assert_eq "successor releases watch" ready "$(jq -r '.watch.result' <<<"$result")"
)

t_quality_observation_errors() (
  local MOCK_MERGE_STATE=clean MOCK_REVIEWS_BODY pages diagnostic mutation expected actor order
  pages=$(jq -c '[., (.body = ("<!-- coding-policy:claude-quality-review:v1 -->\nReviewed commit: " + .commit_id + ". Code quality and bugs only."))]' <<<"$OBSERVED_REVIEW") || return 1
  # Exercise the watcher with its real snapshot and only the native reads mocked.
  # shellcheck source=/dev/null  # The fixture loads the watcher in its own subshell.
  source "${SCRIPT%/*}/watch-pr-reviews.sh" || true
  set +e
  # shellcheck disable=SC2329  # Invoked by the watcher.
  fetch_snapshot() (
    # shellcheck source=/dev/null  # The real poll runs with the fixture gh function.
    source "$SCRIPT"
    main "$@"
  )
  for mutation in copies reverse missing_actor reverse_missing_actor lookalike reverse_lookalike decimal row omitted login body historical_body; do
    actor='.'
    order='.[]'
    case "$mutation" in
      *missing_actor) actor='null' ;;
      *lookalike) actor='{login:"similar-reviewer[bot]"}' ;;
    esac
    case "$mutation" in
      reverse*) order='reverse[]' ;;
    esac
    case "$mutation" in
      copies|reverse|*missing_actor|*lookalike)
        MOCK_REVIEWS_BODY=$(jq -c ".[0].user |= $actor | $order | [.]" <<<"$pages"); expected="Repeated native review ID" ;;
      decimal) MOCK_REVIEWS_BODY=$(jq -c '.[1:]' <<<"$pages" | sed 's/"id":5962464346/"id":5962464347.0/'); expected="Invalid native review ID" ;;
      row) MOCK_REVIEWS_BODY=$(jq '.[1:] + [null]' <<<"$pages"); expected="Invalid native review row" ;;
      omitted) MOCK_REVIEWS_BODY=$(jq '.[1:] + [{id:7}]' <<<"$pages"); expected="Missing review attribution" ;;
      login) MOCK_REVIEWS_BODY=$(jq '.[1:] + [{id:7,user:{login:42}}]' <<<"$pages"); expected="Invalid review attribution" ;;
      body) MOCK_REVIEWS_BODY=$(jq '[.body = {"bad":true}]' <<<"$OBSERVED_REVIEW"); expected="Invalid quality review body" ;;
      historical_body) MOCK_REVIEWS_BODY=$(jq '.[0].body = {"bad":true} | .[1].id += 1' <<<"$pages"); expected="Invalid quality review body" ;;
    esac
    local rc=0
    diagnostic=$(main owner repo 1 2>&1) || rc=$?
    assert_eq "watch refused $mutation" 2 "$rc" || return 1
    [[ "$diagnostic" == *"$expected"* && "$diagnostic" == *"owner/repo#1"* ]] || {
      echo "$mutation: missing PR and field diagnostic: $diagnostic" >&2; return 1; }
  done
)

t_copilot_unavailable_does_not_block_new_reviewers() (
  local MOCK_MERGE_STATE=clean MOCK_REVIEWS_BODY
  MOCK_REVIEWS_BODY=$(jq -n --arg h "$HEAD_SHA" --arg q "$CLAUDE_REVIEW_LOGIN" '[
    {id:1,user:{login:"github-actions[bot]"},commit_id:$h,state:"APPROVED",submitted_at:"2026-10-20T01:00:00Z",body:"<!-- codex-policy-sha schema_version=2 \($h) -->\n\npolicy clean"},
    {id:2,user:{login:$q},commit_id:$h,state:"APPROVED",submitted_at:"2026-10-20T02:00:00Z",body:"<!-- coding-policy:claude-quality-review:v1 -->\n## Claude code review\n\nClean.\n\nReviewed commit: \($h). Code quality and bugs only.\n"}]')
  local out MOCK_COPILOT_UNAVAILABLE=1
  out=$(main owner repo 1) || return 1
  # shellcheck disable=SC1090,SC1091  # The separately checked watcher is loaded by a test-derived path.
  source "${SCRIPT%/*}/watch-pr-reviews.sh" || true
  set +e
  # shellcheck disable=SC2329  # Called by the sourced watcher's main through its snapshot interface.
  fetch_snapshot() { printf '%s' "$out"; }
  local result
  result=$(main owner repo 1) || return 1
  assert_eq "ready without Copilot APIs" "ready" "$(jq -r '.watch.result' <<<"$result")"
)

run_suite() {
  run "reattributed policy approval stays pending" t_reattributed_policy_approval_stays_pending
  run "snapshot verdict and feedback use the same paginated reviews" t_review_verdict_and_feedback_share_one_inventory
  run "unreadable quality ordering or body stops the watcher" t_quality_observation_errors
  run "misattributed quality approval keeps the ordinary release pending" t_misattributed_quality_approval_keeps_release_pending
  run "Copilot endpoint failures cannot block Codex/Claude readiness" t_copilot_unavailable_does_not_block_new_reviewers
  run "distinct policy and quality identities cannot mask each other" t_lanes_from_distinct_bots_are_independent
  echo "== poll-pr-reviews.sh tests ==" >&2
  run "main reads all inline bodies and replies across pages" t_main_reads_inline_bodies_and_replies_from_every_page
  run "main reads every review body while preserving bot verdict routing" t_main_reads_every_review_body_without_changing_bot_verdicts
  run "main streams large review and comment bodies without argv limits" t_main_streams_large_review_and_comment_bodies
  run "fetch_merge_state returns {CLEAN, MERGEABLE} for a clean PR"     t_fetch_merge_state_clean_returns_mergeable_envelope
  run "fetch_merge_state returns {DIRTY, CONFLICTING} on conflict"      t_fetch_merge_state_dirty_returns_conflicting_envelope
  run "fetch_merge_state propagates UNKNOWN/UNKNOWN while computing"    t_fetch_merge_state_unknown_returns_unknown_envelope
  run "main surfaces merge_state as a top-level field"                  t_main_surfaces_merge_state_as_top_level_field
  run "main propagates DIRTY merge_state end-to-end"                    t_main_propagates_dirty_state
  run "latest_review_by picks newest review on page 2 (issue #83)"      t_latest_review_by_picks_from_last_page
  run "latest_review_by returns 'none' for empty reviews"               t_latest_review_by_returns_none_when_no_reviews
  run "latest_review_by surfaces the review body text"                  t_latest_review_by_surfaces_body_text
  run "latest_review_by ignores other logins across pages"              t_latest_review_by_filters_other_logins_across_pages
  run "toplevel_comments_by sums counts across pages (issue #83)"       t_toplevel_comments_by_sums_across_pages
  run "toplevel_comments_by returns 0 for empty comments"               t_toplevel_comments_by_returns_zero_for_no_comments
  run "toplevel_comments_by counts the 'Copilot' comment login"         t_toplevel_comments_by_counts_copilot_login
  run "toplevel_comments_by matches either Copilot login"               t_toplevel_comments_by_matches_either_copilot_login
  run "toplevel_comments_by excludes replies and foreign logins"        t_toplevel_comments_by_excludes_replies_and_other_logins
  run "main counts Copilot comments in the snapshot"                    t_main_counts_copilot_comments_in_snapshot
  run "toplevel_comments_by survives a non-object element (#300)"       t_toplevel_comments_by_survives_non_object_element
  run "toplevel_comments_by warns about the dropped element (#300)"     t_toplevel_comments_by_warns_on_non_object_element
  run "latest_review_by survives a non-object element (#300)"           t_latest_review_by_survives_non_object_element
  run "main returns a snapshot despite a non-object element (#300)"     t_main_survives_non_object_comment_element
  run "latest_review_by resolves the fleet App login (#202)"            t_latest_review_by_resolves_fleet_app_login
  run "latest_review_by picks newest policy verdict across logins"      t_latest_review_by_policy_reviewer_picks_newest_across_logins
  run "latest_review_by never masks an active block with a later clean" t_latest_review_by_changes_requested_not_masked_by_later_other_login
  run "latest_review_by picks latest by time, not array position"       t_latest_review_by_picks_max_by_time_not_array_position
  run "latest_review_by normalizes DISMISSED to none"                   t_latest_review_by_normalizes_dismissed_to_none
  run "latest_review_by normalizes PENDING to none"                     t_latest_review_by_normalizes_pending_to_none
  run "main surfaces the fleet App review as .reviews.codex"            t_main_surfaces_fleet_app_review_as_codex
  run "toplevel_comments_by counts the fleet App comment login"         t_toplevel_comments_by_counts_fleet_app_login
  run "resolve_review_against_head: fresh verdict passes through"       t_resolve_against_head_fresh_passes_through
  run "resolve_review_against_head: stale verdict collapses to none"    t_resolve_against_head_stale_collapses_to_none
  run "resolve_review_against_head: absent stays none, not stale"       t_resolve_against_head_none_stays_none_not_stale
  run "main collapses a stale review to none (#186 false ready)"        t_main_stale_review_collapses_to_none
  run "main surfaces a fresh (head-bound) review's state"               t_main_fresh_review_surfaces_state
  run "dismissed policy reviews require a fresh verdict"                t_main_dismissal_requires_fresh_verdict
  run "main surfaces head_sha as a top-level field"                     t_main_surfaces_head_sha_top_level
  run "main fails loudly on an empty headRefOid"                        t_main_no_head_sha_fails
  run "ci.status: success next to a cancelled twin is success (#182)"   t_ci_status_cancel_with_success_is_success
  run "ci.status: only-cancels reads pending (#182)"                    t_ci_status_only_cancels_is_pending
  run "ci.status: an unreplaced cancellation stays pending"            t_ci_status_unreplaced_cancel_with_other_passes_is_pending
  run "ci.status: one replacement cannot settle a different cancel"    t_ci_status_replacement_does_not_cover_another_cancelled_job
  run "ci.status: a real fail next to a cancel still fails (#182)"      t_ci_status_fail_with_cancel_is_failure
  run "ci.status: a stderr hint on success is ignored (#986)"          t_ci_status_ignores_stderr_hint_on_success
  run "ci.status: a no-checks message on stderr reads none"            t_ci_status_no_checks_message_on_stderr_is_none
  printf '{"suite":"test_poll_pr_reviews.sh","passed":%d,"failed":%d}\n' "$PASS_COUNT" "$FAIL_COUNT"
  [[ $FAIL_COUNT -eq 0 ]]
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  run_suite
fi
