#!/usr/bin/env bash
# Usage: resolve-bookkeeping-stamp.sh <owner> <repo> <source-sha> <bound-publish-run-id>
#        [<workspace/plugin> [<workflow-file> <upload-job-name> <upload-step-name>]]
# Run in a Git checkout. Accepts a bound <owner>/<repo>
# .github/workflows/publish.yml run for main (push or workflow_dispatch).
# Recognizes publisher layouts by job and step name:
#   - independent publishers: job `release-checks`, step `Prepare release commit`
#   - earlier coding-policy publish.yml: job `publish`,
#     step `Stamp CHANGELOG and publish next patch`
#   - a consumer calling the fleet publish-plugin.yml from job `publish`:
#     job `publish / publish`, step `Publish`
# Reads the stamp-producing publish job's attempt log, including after an
# ACR-only retry, and fetches <owner>/<repo> main. Only lines inside that
# step's reported time window count. It does not confirm the publisher or
# watch Tests.
# Exit 0 emits {"outcome":"pushed"|"noop","source_commit":"<sha>"}.
# The independent layout also returns "version" from that commit’s plugin manifest.
# With workspace/plugin, an auto-bump layout also returns the version in its
# upload result. With workflow filename and exact job/step display names, return
# only {"version":"x.y.z"} from the successful smart-publish upload on main.
# Both upload forms read the original attempt, including a reconciled landing.
# Omit the optional arguments when reconciling an uncertain bookkeeping push.
# Pushed means the logged commit is a single-parent child of the source and on
# fetched main, even if the push command reported failure. In the fleet layout
# its sole parent may instead be the fleet CHANGELOG stamp: a single-parent
# child of the source that changes only CHANGELOG.md. An explicit no-op keeps
# the original source SHA, which must still be reachable from main. A fleet
# no-op whose step `Stamp CHANGELOG with the version being published` logged a
# pushed stamp reports that CHANGELOG-only child of the source instead.
# Exit 1 means the evidence is unavailable, ambiguous or inconsistent.
# Exit 2 means invalid arguments. Non-zero exits produce no JSON.
set -euo pipefail

LAYOUTS='{"release-checks":"Prepare release commit","publish":"Stamp CHANGELOG and publish next patch","publish / publish":"Publish"}'
FLEET_JOB='publish / publish'
FLEET_CHANGELOG_STEP='Stamp CHANGELOG with the version being published'
STEP_TIME='^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z$'

fail() {
  echo "resolve-bookkeeping-stamp: $1" >&2
  exit 1
}

# Print the sole parent of $1. Print nothing for a missing or merge commit.
sole_parent() {
  local parents
  if ! parents=$(git --no-replace-objects rev-list --parents -n 1 "$1" 2>/dev/null); then
    return 0
  fi
  if [[ "$parents" =~ ^$1\ ([0-9a-f]{40})$ ]]; then
    echo "${BASH_REMATCH[1]}"
  fi
}

# Print the messages of job $1's lines in step $2 within [$3, $4] that match
# the ERE $5. Reads gh run view --log output on stdin.
step_lines() {
  KEEP="$5" awk -F '\t' -v job="$1" -v step="$2" -v from="$3" -v to="$4" '
    BEGIN { keep = ENVIRON["KEEP"] }
    $1 == job && ($2 == step || $2 == "UNKNOWN STEP") {
      at = substr($3, 1, 19)
      if (!sub(/^[0-9][0-9][0-9][0-9]-[^ ]+ /, "", $3) || at < from || at > to) next
      sub(/\r$/, "", $3)
      if ($3 ~ keep) print $3
    }'
}

# Succeed when $1 is a single-parent child of $2 that changes only CHANGELOG.md.
changelog_child() {
  [[ "$(sole_parent "$1")" == "$2" &&
    "$(git --no-replace-objects diff-tree --no-commit-id --name-only -r "$1")" == CHANGELOG.md ]]
}

# For a fleet no-op, print the abbreviated SHA of the CHANGELOG stamp that the
# fleet stamp step logged as pushed, or nothing when it pushed none. Reads the
# job log on stdin. Fails when that step's evidence is unclear.
fleet_changelog_stamp() {
  local repo="$1" job_id="$2" raw meta conclusion started completed outcome commit_line
  raw=$(cat)
  meta=$(gh api --hostname github.com "repos/$repo/actions/jobs/$job_id" --jq "
    [.steps[]? | select(.name == \"$FLEET_CHANGELOG_STEP\")]
    | if length == 0 then \"absent\" elif length > 1 then \"ambiguous\"
      else .[0] | [.conclusion // \"-\", .started_at // \"-\", .completed_at // \"-\"] | @tsv end") ||
    fail "cannot read job $job_id steps; restore Actions read access and retry"
  case "$meta" in
    absent|skipped$'\t'*) return 0 ;;
    success$'\t'*) ;;
    *) fail "job $job_id has no conclusive CHANGELOG stamp step; inspect that step before retrying" ;;
  esac
  IFS=$'\t' read -r conclusion started completed <<< "$meta"
  if [[ "$conclusion" != success || ! "$started" =~ $STEP_TIME || ! "$completed" =~ $STEP_TIME ]]; then
    fail "job $job_id has no conclusive CHANGELOG stamp step; inspect that step before retrying"
  fi
  outcome=$(step_lines "$FLEET_JOB" "$FLEET_CHANGELOG_STEP" "${started%Z}" "${completed%Z}" '^\{"outcome": ' <<< "$raw")
  case "$outcome" in
    '{"outcome": "noop"}') return 0 ;;
    '{"outcome": "pushed", "ref": "main"}') ;;
    *) fail "job $job_id has no unique CHANGELOG stamp outcome; inspect that step log" ;;
  esac
  commit_line=$(step_lines "$FLEET_JOB" "$FLEET_CHANGELOG_STEP" "${started%Z}" "${completed%Z}" \
    '^\[main [0-9a-f]+\] Stamp CHANGELOG for the published version$' <<< "$raw")
  if [[ ! "$commit_line" =~ ^\[main\ ([0-9a-f]{7,40})\]\ Stamp\ CHANGELOG\ for\ the\ published\ version$ ]]; then
    fail "job $job_id has no unique CHANGELOG stamp commit; inspect that step log"
  fi
  echo "${BASH_REMATCH[1]}"
}

# Read smart-publish's success or exact-version reconciliation diagnostic.
uploaded_version() {
  local plugin="$1" result="$2" package version
  local published='^smart-publish: published ([^ @]+)@([0-9]+\.[0-9]+\.[0-9]+)\.$'
  local reconciled='^smart-publish: publish exited [1-9][0-9]* \((credit|timeout)\), but ([^ @]+)@([0-9]+\.[0-9]+\.[0-9]+) IS on the registry — the artifact LANDED and the exit is post-publish\. Failing line: '
  if [[ "$result" != *$'\n'* ]]; then
    if [[ "$result" =~ $published ]]; then
      package=${BASH_REMATCH[1]} version=${BASH_REMATCH[2]}
    elif [[ "$result" =~ $reconciled ]]; then
      package=${BASH_REMATCH[2]} version=${BASH_REMATCH[3]}
    fi
  fi
  [[ "${package:-}" == "$plugin" ]] || fail "no unique upload result for $plugin; inspect the bound smart-publish step log"
  echo "$version"
}

main() {
  if [[ ( $# != 4 && $# != 5 && $# != 8 ) || ! "$1" =~ ^[A-Za-z0-9_.-]+$ || ! "$2" =~ ^[A-Za-z0-9_.-]+$ ||
    ! "$3" =~ ^[0-9a-f]{40}$ || ! "$4" =~ ^[1-9][0-9]*$ ||
    ( $# -gt 4 && ! "${5:-}" =~ ^[a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+$ ) ||
    ( $# == 8 && ( ! "${6:-}" =~ ^[A-Za-z0-9_.-]+\.ya?ml$ || -z "${7:-}" || -z "${8:-}" ) ) ]]; then
    echo "usage: $0 <owner> <repo> <full-source-sha> <bound-publish-run-id> [<workspace/plugin> [<workflow-file> <upload-job-name> <upload-step-name>]]" >&2
    return 2
  fi
  local repo="$1/$2" source_sha="$3" run_id="$4"
  local plugin="${5:-}" workflow="${6:-publish.yml}" layouts="$LAYOUTS" upload_only=false version
  if [[ $# == 8 ]]; then
    upload_only=true
    layouts=$(jq -cn --arg job "$7" --arg step "$8" '{($job):$step}')
  fi
  local run_path="repos/$repo/actions/runs/$run_id" run latest_attempt
  local binding="$run_id"$'\t'".github/workflows/$workflow"$'\tmain\t'"$source_sha"$'\t'
  run=$(gh api --hostname github.com "$run_path" --jq '[.id,.path,.head_branch,.head_sha,.event,.run_attempt] | @tsv') ||
    fail "cannot read run $run_id; restore Actions read access and retry the bound run"
  latest_attempt=${run##*$'\t'}
  if [[ ! "$latest_attempt" =~ ^[1-9][0-9]*$ ||
    ( "$run" != "${binding}push"$'\t'"$latest_attempt" && "$run" != "${binding}workflow_dispatch"$'\t'"$latest_attempt" ) ]]; then
    fail "run $run_id does not match $workflow on main at $source_sha with a valid attempt; check the bound publisher run"
  fi

  local attempt job id job_binding name job_conclusion conclusion started completed
  local job_id="" job_name="" step="" from="" to="" publish_attempt="" log
  for ((attempt = 1; attempt <= latest_attempt; attempt++)); do
    # The attempt-scoped endpoint binds jobs even if run_attempt is absent.
    # Missing or incomplete stamp metadata becomes "-" so no TSV field is empty.
    job=$(gh api --hostname github.com --paginate "$run_path/attempts/$attempt/jobs" --jq "
      $layouts as \$layouts
      | .jobs | if length == 0 then error(\"empty attempt job list\") else .[] end
      | select(\$layouts[.name] != null)
      | \$layouts[.name] as \$step
      | [.steps[]? | select(.name == \$step)] as \$stamp
      | [.id,.run_id,.head_sha,(if has(\"run_attempt\") then .run_attempt else $attempt end),.status,.name,(.conclusion // \"-\")]
        + ((if (\$stamp | length) == 1 and \$stamp[0].status == \"completed\"
            then [\$stamp[0].conclusion, \$stamp[0].started_at, \$stamp[0].completed_at] else [] end
            | map(. // \"-\")) + [\"-\",\"-\",\"-\"] | .[0:3])
      | @tsv") ||
      fail "cannot list publish jobs for run $run_id attempt $attempt; inspect that attempt and restore Actions read access"
    # A retry can contain only ACR. The initial attempt must have a publisher.
    if [[ -z "$job" && "$attempt" != 1 ]]; then
      continue
    fi
    id=${job%%$'\t'*}
    job_binding="$id"$'\t'"$run_id"$'\t'"$source_sha"$'\t'"$attempt"$'\tcompleted\t'
    if [[ ! "$id" =~ ^[1-9][0-9]*$ || "$job" != "$job_binding"* || "$job" == *$'\n'* ]]; then
      fail "run $run_id attempt $attempt has no unique source-bound completed publish job; inspect that attempt's job list"
    fi
    IFS=$'\t' read -r name job_conclusion conclusion started completed <<< "${job#"$job_binding"}"
    if [[ -n "$plugin" && ( "$upload_only" == true || "$name" != release-checks ) ]]; then
      case "$job_conclusion/$conclusion" in
        success/success) ;;
        failure/*|cancelled/*|skipped/*|success/skipped) continue ;;
        *) fail "run $run_id attempt $attempt job $id has unclear upload metadata; inspect the bound job and step" ;;
      esac
    fi
    case "$conclusion" in
      skipped) continue ;;
      success|failure|cancelled) ;;
      *) fail "run $run_id attempt $attempt job $id has no conclusive stamp step metadata; inspect its steps before retrying" ;;
    esac
    if [[ ! "$started" =~ $STEP_TIME || ! "$completed" =~ $STEP_TIME ]]; then
      fail "run $run_id attempt $attempt job $id has no conclusive stamp step metadata; inspect its steps before retrying"
    fi
    if [[ -n "$job_id" ]]; then
      fail "run $run_id attempts $publish_attempt and $attempt both have a publish job with an unskipped stamp step; inspect both attempts"
    fi
    job_id=$id
    job_name=$name
    step=$(jq -nr --arg name "$name" "${layouts}[\$name]")
    from=${started%Z}
    to=${completed%Z}
    publish_attempt=$attempt
  done
  if [[ -z "$job_id" ]]; then
    if [[ -n "$plugin" ]]; then
      fail "run $run_id has no successful upload job and step; inspect the bound workflow attempts"
    fi
    fail "run $run_id has no publish job that ran the stamp step; inspect the bound run before retrying"
  fi

  # Select both the archive and the job. Bind each line to its step so
  # diagnostics from other steps cannot prove a stamp or no-op. Reusable
  # workflow jobs log every line as UNKNOWN STEP; the step's time window binds
  # those lines.
  local raw
  if ! raw=$(gh run view --repo "github.com/$repo" --attempt "$publish_attempt" --job "$job_id" --log); then
    fail "cannot read the log for run $run_id attempt $publish_attempt job $job_id; restore access to that archive before retrying"
  fi
  if [[ -n "$plugin" && ( "$upload_only" == true || "$job_name" != release-checks ) ]]; then
    local upload
    upload=$(step_lines "$job_name" "$step" "$from" "$to" '^smart-publish: (published |publish exited .* IS on the registry — the artifact LANDED )' <<< "$raw")
    version=$(uploaded_version "$plugin" "$upload")
    if [[ "$upload_only" == true ]]; then
      printf '{"version":"%s"}\n' "$version"
      return 0
    fi
  fi
  log=$(step_lines "$job_name" "$step" "$from" "$to" '^smart-publish: (pushing bookkeeping commit |manifest already at )' <<< "$raw")

  local push_line='^smart-publish: pushing bookkeeping commit ([0-9a-f]{40}) to main\.$'
  local noop_line='^smart-publish: manifest already at [0-9]+\.[0-9]+\.[0-9]+, nothing to commit back\.$'
  local outcome commit parent fleet_stamp=""
  if [[ "$log" =~ $push_line ]]; then
    outcome=pushed
    commit=${BASH_REMATCH[1]}
  elif [[ "$log" =~ $noop_line ]]; then
    outcome=noop
    commit=$source_sha
    if [[ "$job_name" == "$FLEET_JOB" ]] && ! fleet_stamp=$(fleet_changelog_stamp "$repo" "$job_id" <<< "$raw"); then
      exit 1
    fi
  else
    fail "run $run_id attempt $publish_attempt job $job_id has no unique bookkeeping result; inspect that publish step log"
  fi

  if ! git fetch --no-tags "https://github.com/$repo.git" refs/heads/main >/dev/null 2>&1; then
    fail "cannot fetch $repo main; check the Git checkout and remote read access, then retry"
  fi
  if [[ "$outcome" == pushed ]]; then
    parent=$(sole_parent "$commit")
    if [[ "$parent" != "$source_sha" ]] &&
      { [[ "$job_name" != "$FLEET_JOB" || -z "$parent" ]] || ! changelog_child "$parent" "$source_sha"; }; then
      fail "stamp $commit must have sole parent $source_sha, or in the fleet layout a CHANGELOG-only stamp on it; inspect the selected publish attempt and local history"
    fi
  elif [[ -n "$fleet_stamp" ]]; then
    if ! commit=$(git --no-replace-objects rev-parse --verify --quiet "$fleet_stamp^{commit}") ||
      ! changelog_child "$commit" "$source_sha"; then
      fail "fleet CHANGELOG stamp $fleet_stamp must be a unique CHANGELOG-only child of $source_sha; inspect the stamp step log and local history"
    fi
  fi
  if ! git --no-replace-objects merge-base --is-ancestor "$commit" FETCH_HEAD; then
    fail "commit $commit is not proven on fetched $repo main; inspect the remote history before retrying"
  fi

  if [[ "$job_name" == release-checks ]]; then
    # Match smart-publish's manifest precedence, at the verified release commit.
    local manifest
    manifest=$(git --no-replace-objects ls-tree --full-tree --name-only "$commit" -- .tessl-plugin/plugin.json tile.json) ||
      fail "cannot inspect manifests at $commit; restore the fetched release commit and retry"
    manifest=${manifest%%$'\n'*}
    if [[ -z "$manifest" ]] || ! version=$(git --no-replace-objects show "$commit:$manifest" | jq -er '.version | strings'); then
      fail "cannot read the prepared version at $commit; inspect its plugin manifest"
    fi
    [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] ||
      fail "invalid prepared version at $commit; inspect its plugin manifest"
  fi
  if [[ -n "${version:-}" ]]; then
    printf '{"outcome":"%s","source_commit":"%s","version":"%s"}\n' "$outcome" "$commit" "$version"
  else
    printf '{"outcome":"%s","source_commit":"%s"}\n' "$outcome" "$commit"
  fi
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
