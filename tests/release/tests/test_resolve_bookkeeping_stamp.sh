#!/usr/bin/env bash
# Exercise the shipped CLI with raw GitHub response fixtures and real Git
# commits fetched from an isolated bare remote.
set -euo pipefail

SCRIPT="$(cd "$(dirname "$0")/../../../skills/release" && pwd)/resolve-bookkeeping-stamp.sh"
TEST_ROOT=$(mktemp -d "${TMPDIR:-/tmp}/resolve-bookkeeping-test.XXXXXX")
cleanup() {
  if ! rm -rf "$TEST_ROOT"; then
    echo "warning: remove test fixtures at $TEST_ROOT" >&2
  fi
  return 0
}
trap cleanup EXIT

export GIT_AUTHOR_DATE='2025-01-01T00:00:00Z' GIT_COMMITTER_DATE='2025-01-01T00:00:00Z'
export GIT_ALLOW_PROTOCOL=file
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
RUN=142
export OWNER=jbaruch REPO=coding-policy

gh() (
  cd "$BOOKKEEPING_FIXTURE"
  local route=repos/$OWNER/$REPO/actions/runs/142
  case "$*" in
    "run view 142 --json conclusion --jq .conclusion") jq -r '.conclusion' run.json ;;
    "api --hostname github.com $route --jq "*) jq -r "$6" run.json ;;
    "api --hostname github.com repos/$OWNER/$REPO/actions/jobs/573 --jq "*) jq '.jobs[0]' jobs-1.json | jq -r "$6" ;;
    "api --hostname github.com --paginate $route/attempts/"*"/jobs --jq "*)
      local attempt=${5#"$route/attempts/"}
      jq -r "$7" "jobs-${attempt%/jobs}.json"
      ;;
    "run view --repo github.com/$OWNER/$REPO --attempt 1 --job 573 --log"|\
    "run view --repo github.com/$OWNER/$REPO --attempt 2 --job 675 --log")
      cat "job-$8.log"
      exit "${LOG_EXIT:-0}"
      ;;
    *) echo "unexpected GitHub read: $*" >&2; exit 99 ;;
  esac
)
export -f gh

tessl() {
  [[ "$*" == 'api v1/tiles/sample/plugin/versions' ]] || return 1
  echo '{"data":[{"attributes":{"version":"0.1.1"}},{"attributes":{"version":"0.1.2"}}]}'
}
export -f tessl

setup() {
  export BOOKKEEPING_FIXTURE="$TEST_ROOT/$1"
  mkdir -p "$BOOKKEEPING_FIXTURE"
  cd "$BOOKKEEPING_FIXTURE"
  git init --bare --quiet -b main remote.git
  git init --quiet -b main work
  cd work
  git config "url.file://$BOOKKEEPING_FIXTURE/remote.git.insteadOf" "https://github.com/$OWNER/$REPO.git"
  git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet --allow-empty -m source
  SOURCE=$(git rev-parse HEAD)
  git push --quiet ../remote.git HEAD:main
  git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet --allow-empty -m stamp
  STAMP=$(git rev-parse HEAD)
  cat > ../run.json <<JSON
{"id":142,"path":".github/workflows/publish.yml","head_branch":"main","head_sha":"$SOURCE","run_attempt":1,"event":"push","status":"completed","conclusion":"success"}
JSON
  cat > ../jobs-1.json <<JSON
{"total_count":2,"jobs":[
  {"id":573,"name":"publish","run_id":142,"head_sha":"$SOURCE","run_attempt":1,
   "status":"completed","conclusion":"success","steps":[
     {"name":"Run unit tests","status":"completed","conclusion":"success"},
     {"name":"Stamp CHANGELOG and publish next patch","status":"completed","conclusion":"success",
      "started_at":"2025-01-01T00:00:00Z","completed_at":"2025-01-01T00:00:01Z"}]},
  {"id":574,"name":"acr","run_id":142,"head_sha":"$SOURCE","run_attempt":1,"status":"completed","conclusion":"success"}]}
JSON
  : > ../job-573.log
}

log_line() {
  printf '%s\t%s\t%s %s\n' "${LOG_JOB:-publish}" "$1" "${LOG_AT:-2025-01-01T00:00:00.0000000Z}" "$2" >> ../job-573.log
}

# The fleet publish-plugin.yml called from job `publish`: GitHub logs every
# line as UNKNOWN STEP, and a separate CHANGELOG stamp may precede the bump.
fleet_layout() {
  edit_fixture jobs-1 '.jobs[0] |= (.name = "publish / publish" | .steps[1].name = "Publish" |
    .steps = [.steps[0], {name:"Stamp CHANGELOG with the version being published",status:"completed",
      conclusion:"skipped",started_at:"2025-01-01T00:00:00Z",completed_at:"2025-01-01T00:00:01Z"}, .steps[1]])'
  export LOG_JOB='publish / publish' LOG_STEP='UNKNOWN STEP'
}

# The fleet stamp step pushed a CHANGELOG-only child of the source.
fleet_changelog_pushed() {
  edit_fixture jobs-1 '.jobs[0].steps[1].conclusion = "success"'
  git reset --quiet --hard "$SOURCE"
  changelog_commit stamp CHANGELOG.md
  log_line 'UNKNOWN STEP' "[main $(git rev-parse --short HEAD)] Stamp CHANGELOG for the published version"
  log_line 'UNKNOWN STEP' '{"outcome": "pushed", "ref": "main"}'
}

changelog_commit() {
  echo "$1" >> "$2"
  git add "$2"
  git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet -m "$1"
}

stamp_line() { log_line "${LOG_STEP:-Stamp CHANGELOG and publish next patch}" "smart-publish: pushing bookkeeping commit $1 to main."; }
noop_line() { log_line "${LOG_STEP:-Stamp CHANGELOG and publish next patch}" 'smart-publish: manifest already at 0.1.1, nothing to commit back.'; }
push_main() { git push --quiet ../remote.git HEAD:main; }

edit_fixture() {
  jq "$2" "../$1.json" > "../$1.new"
  mv "../$1.new" "../$1.json"
}

publish_retry() {
  jq '.jobs[0].id = 675 | del(.jobs[0].run_attempt) |
      .jobs[1] |= (.id = 676 | .run_attempt = 2 | .conclusion = "failure")' ../jobs-1.json > ../jobs-2.json
  edit_fixture run '.run_attempt = 2 | .conclusion = "failure"'
  stamp_line "$STAMP"
  mv ../job-573.log ../job-675.log
  push_main
}

expect_result() {
  local result
  result=$(bash "$SCRIPT" "$OWNER" "$REPO" "$SOURCE" "$RUN")
  jq -e --arg outcome "$1" --arg source "$2" '. == {outcome:$outcome,source_commit:$source}' <<< "$result" >/dev/null
}

expect_refusal() {
  local result rc=0
  result=$(bash "$SCRIPT" "$OWNER" "$REPO" "$SOURCE" "$RUN" "${@:2}" 2>../err) || rc=$?
  if [[ "$rc" != 1 || -n "$result" || "$(cat ../err)" != *"$1"* ]]; then
    echo "expected exit 1, no JSON and diagnostic containing '$1'; got exit $rc, stdout '$result'" >&2
    cat ../err >&2
    return 1
  fi
}

for scenario in as_is_acr_retry fleet_upload reconciled_upload ambiguous_upload missing_upload failed_upload independent independent_legacy_manifest independent_missing_manifest pushed lost_reply noop acr_retry publish_then_acr_retry unavailable_run unavailable_log wrong_run absent_job \
  ambiguous_job wrong_attempt wrong_job_source unclear_earlier_attempt two_publish_attempts skipped_stamp \
  missing_marker outside_step_window ambiguous_stamps conflicting_noop wrong_ref wrong_parent unlanded fetch_failure \
  fleet_pushed fleet_changelog_stamp fleet_other_parent own_layout_changelog_parent \
  fleet_noop_changelog_stamp fleet_noop_without_stamp fleet_noop_non_changelog_stamp; do
  (
    if [[ "$scenario" == fleet_* ]]; then
      REPO=consumer-plugin
    fi
    setup "$scenario"
    case "$scenario" in
      as_is_acr_retry|reconciled_upload|ambiguous_upload|missing_upload|failed_upload)
        # Direct smart-publish users choose their own workflow, job and step names.
        edit_fixture run '.path = ".github/workflows/release.yaml" | .run_attempt = 2'
        edit_fixture jobs-1 '.jobs[0] |= (.name = "Tessl upload" | .steps[1].name = "Ship plugin") |
          .jobs[1].conclusion = "failure"'
        jq '{jobs:[.jobs[1] | .id = 676 | .run_attempt = 2 | .conclusion = "success"]}' ../jobs-1.json > ../jobs-2.json
        export LOG_JOB='Tessl upload'
        later='smart-publish: published sample/plugin@0.1.2.'
        log_line 'Run unit tests' "$later"
        LOG_AT=2025-01-01T00:00:02.0000000Z log_line 'UNKNOWN STEP' "$later"
        if [[ "$scenario" == reconciled_upload ]]; then
          log_line 'Ship plugin' 'smart-publish: publish exited 1 (credit), but sample/plugin@0.1.1 IS on the registry — the artifact LANDED and the exit is post-publish. Failing line: out of credits'
        elif [[ "$scenario" != missing_upload ]]; then
          log_line 'Ship plugin' 'smart-publish: published sample/plugin@0.1.1.'
        fi
        git tag v0.1.1 "$SOURCE"
        git tag v0.1.2 "$STAMP"
        push_main
        # The old instructions used the registry-advance gate's stdout for the tag.
        # Both releases exist and the completed retry is green, but latest is N+1.
        registry=$(bash "${SCRIPT%/*}/verify-publish-landed.sh" sample plugin 0.1.0 "$RUN")
        latest=$(jq -er 'select(.ok == true) | .current' <<< "$registry")
        [[ "$latest" == 0.1.2 && "$(git rev-list -1 "v$latest")" != "$SOURCE" ]]
        args=(sample/plugin release.yaml 'Tessl upload' 'Ship plugin')
        case "$scenario" in
          ambiguous_upload) log_line 'Ship plugin' "$later"; expect_refusal 'no unique upload result' "${args[@]}" ;;
          missing_upload) log_line 'Ship plugin' 'smart-publish: published sample/other@0.1.1.'; expect_refusal 'no unique upload result' "${args[@]}" ;;
          failed_upload) edit_fixture jobs-1 '.jobs[0].conclusion = "failure"'; expect_refusal 'no successful upload' "${args[@]}" ;;
          *)
            result=$(bash "$SCRIPT" "$OWNER" "$REPO" "$SOURCE" "$RUN" "${args[@]}")
            version=$(jq -er '.version' <<< "$result")
            [[ "$version" == 0.1.1 && "$(git rev-list -1 "v$version")" == "$SOURCE" ]]
            ;;
        esac
        ;;
      fleet_upload)
        fleet_layout
        log_line 'UNKNOWN STEP' 'smart-publish: published sample/plugin@0.1.1.'
        stamp_line "$STAMP"
        push_main
        result=$(bash "$SCRIPT" "$OWNER" "$REPO" "$SOURCE" "$RUN" sample/plugin)
        jq -e --arg stamp "$STAMP" '. == {outcome:"pushed",source_commit:$stamp,version:"0.1.1"}' <<< "$result" >/dev/null
        ;;
      independent|independent_legacy_manifest|independent_missing_manifest)
        edit_fixture jobs-1 '.jobs[0] |= (.name = "release-checks" | .steps[1].name = "Prepare release commit")'
        export LOG_JOB='release-checks' LOG_STEP='Prepare release commit'
        if [[ "$scenario" == independent_missing_manifest ]]; then
          stamp_line "$STAMP"
          push_main
          expect_refusal 'cannot read the prepared version'
        else
          git reset --quiet --hard "$SOURCE"
          manifest=tile.json
          if [[ "$scenario" == independent ]]; then
            mkdir -p .tessl-plugin
            manifest=.tessl-plugin/plugin.json
            echo '{"version":"0.0.9"}' > tile.json
            git add tile.json
          fi
          echo '{"version":"0.1.1"}' > "$manifest"
          git add "$manifest"
          git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet -m stamp
          STAMP=$(git rev-parse HEAD)
          stamp_line "$STAMP"
          echo '{"version":"0.1.2"}' > "$manifest"
          git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet -am later
          push_main
          mkdir operator
          result=$(cd operator && bash "$SCRIPT" "$OWNER" "$REPO" "$SOURCE" "$RUN")
          jq -e --arg stamp "$STAMP" '. == {outcome:"pushed",source_commit:$stamp,version:"0.1.1"}' <<< "$result" >/dev/null
        fi
        ;;
      pushed)
        log_line 'Run unit tests' 'smart-publish: manifest already at 0.1.1, nothing to commit back.'
        stamp_line "$STAMP"
        git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet --allow-empty -m later
        push_main
        expect_result pushed "$STAMP"
        ;;
      lost_reply)
        stamp_line "$STAMP"
        log_line 'Stamp CHANGELOG and publish next patch' 'error: git push reported failure.'
        edit_fixture run '.conclusion = "failure"'
        edit_fixture jobs-1 '.jobs[0] |= (.conclusion = "failure" | .steps[1].conclusion = "failure")'
        push_main
        expect_result pushed "$STAMP"
        ;;
      noop)
        noop_line
        edit_fixture run '.event = "workflow_dispatch"'
        expect_result noop "$SOURCE"
        ;;
      acr_retry)
        jq '{total_count:1,jobs:[.jobs[1] | .id = 676 | .run_attempt = 2]}' ../jobs-1.json > ../jobs-2.json
        edit_fixture run '.run_attempt = 2'
        stamp_line "$STAMP"
        push_main
        expect_result pushed "$STAMP"
        ;;
      publish_then_acr_retry)
        # Run 40945432139 failed its tests before stamping, then reran publish.
        publish_retry
        edit_fixture jobs-1 '.jobs[0] |= (.conclusion = "failure" |
          .steps[0].conclusion = "failure" | .steps[1].conclusion = "skipped") |
          .jobs[1].conclusion = "skipped"'
        expect_result pushed "$STAMP"
        jq '{total_count:1,jobs:[.jobs[1] | .id = 776 | .run_attempt = 3 | .conclusion = "success"]}' ../jobs-2.json > ../jobs-3.json
        edit_fixture run '.run_attempt = 3 | .conclusion = "success"'
        expect_result pushed "$STAMP"
        ;;
      unavailable_run) rm ../run.json; expect_refusal 'cannot read run' ;;
      unavailable_log) noop_line; LOG_EXIT=7 expect_refusal 'cannot read the log' ;;
      wrong_run) edit_fixture run '.path = ".github/workflows/tests.yml"'; expect_refusal 'does not match publish.yml' ;;
      absent_job) edit_fixture jobs-1 'del(.jobs[0])'; expect_refusal 'no unique source-bound completed publish job' ;;
      ambiguous_job) edit_fixture jobs-1 '.jobs += [.jobs[0] | .id = 575]'; expect_refusal 'no unique source-bound completed publish job' ;;
      wrong_attempt) edit_fixture jobs-1 '.jobs[0].run_attempt = 2'; expect_refusal 'no unique source-bound completed publish job' ;;
      wrong_job_source) edit_fixture jobs-1 '.jobs[0].head_sha = "other"'; expect_refusal 'no unique source-bound completed publish job' ;;
      unclear_earlier_attempt)
        publish_retry
        edit_fixture jobs-1 '.jobs[0] |= (.conclusion = "failure" | del(.steps[1]))'
        expect_refusal 'attempt 1 job 573 has no conclusive stamp step metadata'
        ;;
      two_publish_attempts)
        publish_retry
        expect_refusal 'attempts 1 and 2 both have a publish job with an unskipped stamp step'
        ;;
      skipped_stamp)
        edit_fixture jobs-1 '.jobs[0].steps[1].conclusion = "skipped"'
        expect_refusal 'no publish job that ran the stamp step'
        ;;
      missing_marker) log_line 'Run unit tests' 'smart-publish: manifest already at 0.1.1, nothing to commit back.'; expect_refusal 'no unique bookkeeping result' ;;
      outside_step_window)
        LOG_AT=2025-01-01T00:00:02.0000000Z log_line 'UNKNOWN STEP' 'smart-publish: manifest already at 0.1.1, nothing to commit back.'
        expect_refusal 'no unique bookkeeping result'
        ;;
      ambiguous_stamps) stamp_line "$STAMP"; stamp_line "$SOURCE"; expect_refusal 'no unique bookkeeping result' ;;
      conflicting_noop) stamp_line "$STAMP"; noop_line; expect_refusal 'no unique bookkeeping result' ;;
      wrong_ref) log_line 'Stamp CHANGELOG and publish next patch' "smart-publish: pushing bookkeeping commit $STAMP to other."; expect_refusal 'no unique bookkeeping result' ;;
      wrong_parent)
        git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet --allow-empty -m wrong-parent
        stamp_line "$(git rev-parse HEAD)"
        push_main
        expect_refusal 'must have sole parent'
        ;;
      unlanded)
        stamp_line "$STAMP"
        git update-ref refs/remotes/origin/main "$STAMP"
        expect_refusal 'not proven on fetched jbaruch/coding-policy main'
        ;;
      fetch_failure) noop_line; mv ../remote.git ../unavailable.git; expect_refusal 'cannot fetch jbaruch/coding-policy main' ;;
      fleet_pushed)
        fleet_layout
        stamp_line "$STAMP"
        push_main
        expect_result pushed "$STAMP"
        ;;
      fleet_changelog_stamp)
        # tripit-api run 47984738416: merge, CHANGELOG stamp, then the bump.
        fleet_layout
        git reset --quiet --hard "$SOURCE"
        changelog_commit stamp CHANGELOG.md
        changelog_commit bump plugin.json
        stamp_line "$(git rev-parse HEAD)"
        push_main
        expect_result pushed "$(git rev-parse HEAD)"
        ;;
      fleet_other_parent)
        fleet_layout
        git reset --quiet --hard "$SOURCE"
        changelog_commit other README.md
        changelog_commit bump plugin.json
        stamp_line "$(git rev-parse HEAD)"
        push_main
        expect_refusal 'must have sole parent'
        ;;
      fleet_noop_changelog_stamp)
        # A pre-set manifest: the fleet stamp step pushes, smart-publish no-ops.
        fleet_layout
        fleet_changelog_pushed
        noop_line
        push_main
        expect_result noop "$(git rev-parse HEAD)"
        ;;
      fleet_noop_without_stamp)
        fleet_layout
        noop_line
        expect_result noop "$SOURCE"
        ;;
      fleet_noop_non_changelog_stamp)
        fleet_layout
        fleet_changelog_pushed
        changelog_commit other README.md
        git reset --quiet --soft HEAD~2
        git -c user.name=fixture -c user.email=fixture@example.invalid commit --quiet -m stamp
        : > ../job-573.log
        log_line 'UNKNOWN STEP' "[main $(git rev-parse --short HEAD)] Stamp CHANGELOG for the published version"
        log_line 'UNKNOWN STEP' '{"outcome": "pushed", "ref": "main"}'
        noop_line
        push_main
        expect_refusal 'must be a unique CHANGELOG-only child'
        ;;
      own_layout_changelog_parent)
        git reset --quiet --hard "$SOURCE"
        changelog_commit stamp CHANGELOG.md
        changelog_commit bump plugin.json
        stamp_line "$(git rev-parse HEAD)"
        push_main
        expect_refusal 'must have sole parent'
        ;;
    esac
    echo "  pass: $scenario"
  )
done
