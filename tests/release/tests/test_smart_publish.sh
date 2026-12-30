#!/usr/bin/env bash
# Outcome-based tests for smart-publish.sh — the owned publish + credit-signature
# capture that replaces tesslio/patch-version-publish so the confirm gate can
# NAME the failing step (skills/release/references/release-contract.md "Credits Never Block Publishing").
#
# The load-bearing properties:
#   - auto-bump computes the next version REGISTRY-aware (registry empty -> the
#     manifest; manifest strictly ahead -> the manifest; otherwise -> registry
#     latest + one patch), so a manifest that fell behind the registry does NOT
#     collide the way tessl `--bump patch` would;
#   - the out-of-credits SIGNATURE is read from the publish command's own output
#     (terminal failure line only) and reported only on a non-zero exit;
#   - a non-credit failure reports credit_signature=false (stays red downstream);
#   - commit-back runs ONLY on an auto-bump success, pushes HEAD:<ref-name>, and
#     a rejected push reds the run (no PR fallback);
#   - a registry read failure publishes nothing and reds.
#
# Approach: run the real script against an isolated temporary bare remote + work
# clone (mirrors test_commit_stamp.sh), with a fake `tessl` first on PATH.
# MOCK_REGISTRY drives the versions-API result registry-version.sh reads;
# MOCK_PUBLISH drives the publish result; both are exported through the
# invocation. Real git/jq/python3 stay reachable so the JSON contract, the
# registry read, and the git side effects are exercised for real.
#
# Run: bash skills/release/tests/test_smart_publish.sh
# Exit 0 on all-pass; non-zero with a per-test diagnostic on failure.

set -uo pipefail

SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../skills/release" && pwd)/smart-publish.sh"
[[ -f "$SCRIPT" ]] || { echo "fatal: smart-publish.sh not found at $SCRIPT" >&2; exit 2; }

TESTTMP="$(mktemp -d)" || { echo "fatal: mktemp -d failed" >&2; exit 2; }
cleanup_tmp() {
  if [[ -n "${TESTTMP:-}" ]]; then
    if ! rm -rf "$TESTTMP"; then
      echo "warning: could not remove temp dir ${TESTTMP} — remove it by hand" >&2
    fi
  fi
  return 0
}
trap cleanup_tmp EXIT

FAIL_COUNT=0
PASS_COUNT=0
run() {
  local name="$1"; shift
  if "$@"; then
    PASS_COUNT=$((PASS_COUNT + 1)); echo "  pass: $name"
  else
    FAIL_COUNT=$((FAIL_COUNT + 1)); echo "  FAIL: $name" >&2
  fi
}

# --- fake tessl on PATH (real git/jq/python3 stay reachable) ---
STUBDIR="$TESTTMP/stub"
mkdir -p "$STUBDIR"

# Fake tessl:
#   api v1/tiles/<ws>/<tile>/versions — MOCK_REGISTRY: a version string ->
#       {"data":[{"attributes":{"version":"<v>"}}]}; "empty" -> {"data":[]}
#       (never published); "error" -> non-zero (auth/network failure).
#   api v1/tiles/<ws>/<tile>/versions/<v> — the EXACT-version endpoint
#       registry-has-version.sh probes BEFORE the publish and again after a
#       non-zero exit. MOCK_VERSION_EXISTS:
#         "after" -> 404 until the publish stub runs, 200 afterwards. This is
#                    the real landed-after-error sequence (absent before, there
#                    after) and the only one that earns the tolerance.
#         "yes"   -> 200 always: the version ALREADY existed, so a post-failure
#                    sighting proves nothing (an as-is republish, or the loser
#                    of two merges racing for the same auto-bump number).
#         "error" -> non-zero with a NON-404 body (indeterminate, fails closed).
#         default -> the real 404 body + exit 1 (absent).
#       Body shapes are the live ones, probed against jbaruch/coding-policy.
#       The publish stub records that it ran in $MOCK_STATE_DIR/published, which
#       is what makes "after" a SEQUENCE rather than a constant.
#   plugin publish [--skip-evals] <path> — records the invocation, then
#       MOCK_PUBLISH: ok -> exit 0 (verbatim; smart-publish has already written
#       the target version into the manifest); the *_fail modes print their
#       failure log and exit 1.
cat > "$STUBDIR/tessl" <<'STUB'
#!/usr/bin/env bash
set -uo pipefail
if [[ "${1:-}" == "whoami" ]]; then
  printf '{"authenticated":false}\n'; exit 1
fi
if [[ "${1:-}" == "api" ]]; then
  # A path with a segment AFTER `versions/` is the single-version probe.
  if [[ "${2:-}" == */versions/* ]]; then
    want="${2##*/versions/}"
    case "${MOCK_VERSION_EXISTS:-}" in
      yes)   printf '{"data":{"attributes":{"version":"%s"}}}\n' "$want"; exit 0 ;;
      after)
        if [[ -f "${MOCK_STATE_DIR:-/nonexistent}/published" ]]; then
          printf '{"data":{"attributes":{"version":"%s"}}}\n' "$want"; exit 0
        fi
        echo '{"error":{"title":"Not Found","status":404,"message":"Not Found"}}'; exit 1 ;;
      late)
        # Absent for the first post-publish read and the first two rereads,
        # present from the third reread on (#815).
        if [[ -f "${MOCK_STATE_DIR}/published" ]]; then
          reads=0
          if [[ -f "${MOCK_STATE_DIR}/post-reads" ]]; then reads="$(< "${MOCK_STATE_DIR}/post-reads")"; fi
          reads=$(( reads + 1 ))
          printf '%s' "$reads" > "${MOCK_STATE_DIR}/post-reads"
          if (( reads >= 4 )); then
            printf '{"data":{"attributes":{"version":"%s"}}}\n' "$want"; exit 0
          fi
        fi
        echo '{"error":{"title":"Not Found","status":404,"message":"Not Found"}}'; exit 1 ;;
      delayed|post_error)
        if [[ -f "${MOCK_STATE_DIR}/published" ]]; then
          if [[ "$MOCK_VERSION_EXISTS" == "post_error" ]]; then
            echo '{"error":{"title":"Unauthorized","status":401,"message":"Unauthorized"}}'; exit 1
          fi
          if [[ -f "${MOCK_STATE_DIR}/first-post-read" ]]; then
            printf '{"data":{"attributes":{"version":"%s"}}}\n' "$want"; exit 0
          fi
          : > "${MOCK_STATE_DIR}/first-post-read"
        fi
        echo '{"error":{"title":"Not Found","status":404,"message":"Not Found"}}'; exit 1 ;;
      error) echo '{"error":{"title":"Unauthorized","status":401,"message":"Unauthorized"}}'; exit 1 ;;
      *)     echo '{"error":{"title":"Not Found","status":404,"message":"Not Found"}}'; exit 1 ;;
    esac
  fi
  case "${MOCK_REGISTRY:-}" in
    empty) echo '{"data":[]}' ;;
    error) echo "error: registry unreachable" >&2; exit 1 ;;
    logged_out_404) printf '{"error":{"title":"Not Found","status":404}}\n'; exit 1 ;;
    *)     printf '{"data":[{"attributes":{"version":"%s"}}]}\n' "${MOCK_REGISTRY:-}" ;;
  esac
  exit 0
fi
if [[ "${1:-}" == "plugin" && "${2:-}" == "publish" ]]; then
  if [[ -n "${MOCK_STATE_DIR:-}" ]]; then
    printf '%s\n' "$*" > "${MOCK_STATE_DIR}/publish-invocation"
    printf 'publish\n' >> "${MOCK_STATE_DIR}/publish-calls"
  fi
  # Modes whose SERVER side completes (a clean publish, and the two exits that
  # happen after the artifact is already stored) record the landing.
  case "${MOCK_PUBLISH:-}" in
    ok|credit_fail|timeout_fail|other_fail_landed)
      [[ -n "${MOCK_STATE_DIR:-}" ]] && : > "${MOCK_STATE_DIR}/published" ;;
  esac
  case "${MOCK_PUBLISH:-}" in
    ok)
      echo "✔ Published"
      exit 0 ;;
    credit_fail)
      # The REAL tessl out-of-credits tail, observed live (fifty-tabs-of-fares
      # 0.16.3): the credit message is followed by a benign `→ URL` link, so the
      # terminal SUBSTANTIVE line is the `✘ …out of credits…` line, NOT the URL.
      echo "✔ Published testws/testplugin@0.1.1"
      echo "✔ Uploaded 3 eval scenarios"
      echo "##[error]Out of credits. Upgrade at https://tessl.io/pricing"
      echo "✘ Your organization has run out of credits. Upgrade your plan or buy more credits to continue."
      echo "→ https://tessl.io/pricing"
      exit 1 ;;
    credit_warning_then_fail)
      # An early credit WARNING (contains 'out of credits'), then a DIFFERENT
      # terminal ##[error]. The credit text is present but is NOT the terminal
      # line — must stay red.
      echo "##[warning]Heads up — you are nearly out of credits"
      echo "✔ Published testws/testplugin@0.1.1"
      echo "##[error]Failed to publish eval scenarios: server error"
      exit 1 ;;
    credit_then_plain_fail)
      # The credit ##[error] is NOT the terminal line — a plain-text failure
      # follows it, so the credit error was not the exit cause. Must stay red.
      echo "##[error]Out of credits"
      echo "Fatal: eval upload connection reset by peer"
      exit 1 ;;
    credit_then_url_fail)
      # Credit mention, then an UNRELATED url-only terminal failure (NOT tessl's
      # pricing link). Only tessl's exact pricing link is benign, so this url
      # stays substantive as the terminal line and the run stays red.
      echo "##[error]Out of credits. Upgrade at https://tessl.io/pricing"
      echo "https://status.example.com/incident/42"
      exit 1 ;;
    timeout_fail)
      # The REAL client-side publish-timeout tail, observed live
      # (jbaruch/nanoclaw-admin run 32450781941): the CLI gives up at 20s while
      # the server completes the upload, so the artifact lands and the command
      # still exits 1. No credit text anywhere — this is NOT the credit case.
      echo "✔ Version 0.1.1 is available"
      echo "- Publishing..."
      echo "✘ Failed to publish"
      echo "✘ Publish timed out after 20 seconds: The operation timed out."
      exit 1 ;;
    other_fail_landed)
      # An UNRELATED failure whose version still shows up afterwards — what a
      # concurrent publisher taking the same number looks like from here. The
      # version being present is not evidence THIS run published it.
      echo "✘ Failed to upload eval scenarios: network error"
      exit 1 ;;
    other_fail)
      echo "✘ Failed to upload eval scenarios: network error"
      exit 1 ;;
    *) echo "stub tessl: unknown MOCK_PUBLISH='${MOCK_PUBLISH:-}'" >&2; exit 99 ;;
  esac
fi
echo "stub tessl: unsupported invocation: $*" >&2
exit 2
STUB
chmod +x "$STUBDIR/tessl"

# Keep readback timing deterministic; inspect calls instead of waiting on a clock.
cat > "$STUBDIR/sleep" <<'STUB'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$*" >> "$MOCK_STATE_DIR/sleep-calls"
STUB
chmod +x "$STUBDIR/sleep"

export PATH="$STUBDIR:$PATH"

# Isolated bare remote + work clone on `main`, seeded with a plugin manifest at
# the given version. Echoes the sandbox root ($root/work, $root/remote.git).
_sandbox() {
  local version="$1" acr_version="${2:-$1}" root
  root="$(mktemp -d "$TESTTMP/sbx.XXXXXX")" || { echo "fatal: sandbox mktemp -d failed" >&2; return 1; }
  git init --bare -q -b main "$root/remote.git"
  git init -q -b main "$root/work"
  git -C "$root/work" remote add origin "$root/remote.git"
  git -C "$root/work" config user.name "seed"
  git -C "$root/work" config user.email "seed@example.com"
  mkdir -p "$root/work/.tessl-plugin"
  printf '{\n  "name": "testws/testplugin",\n  "version": "%s",\n  "description": "x"\n}\n' "$version" \
    > "$root/work/.tessl-plugin/plugin.json"
  printf 'name: testws/testplugin\nversion: "%s" # preserve formatting\n' "$acr_version" > "$root/work/agent-plugin.yaml"
  git -C "$root/work" add .tessl-plugin/plugin.json agent-plugin.yaml
  git -C "$root/work" commit -q -m "seed"
  git -C "$root/work" push -q -u origin main
  echo "$root"
}

# Advance the remote's main from a throwaway clone so the work clone's next push
# is non-fast-forward (simulates a branch-protection-blocked direct push).
_advance_remote_main() {
  local root="$1" scratch="$1/scratch"
  git clone -q "$root/remote.git" "$scratch"
  git -C "$scratch" config user.name "other"
  git -C "$scratch" config user.email "other@example.com"
  printf 'diverge\n' > "$scratch/other.txt"
  git -C "$scratch" add other.txt
  git -C "$scratch" commit -q -m "remote advanced"
  git -C "$scratch" push -q origin main
}

_remote_count()   { git -C "$1/remote.git" rev-list --count main; }
_remote_msg()     { git -C "$1/remote.git" log -1 --format=%B main; }
_remote_version() { git -C "$1/remote.git" show main:.tessl-plugin/plugin.json | python3 -c 'import json,sys;print(json.load(sys.stdin)["version"])'; }
_remote_has_bump_branch() { git -C "$1/remote.git" for-each-ref --format='%(refname)' 'refs/heads/tessl-bump-*' | grep . >/dev/null; }
_publish_invocation() { cat "$1/publish-invocation"; }

# Run smart-publish.sh in $work with the given MOCK_* + args; capture JSON stdout.
_run() {
  local root="$1" registry="$2" pub="$3"; shift 3
  ( cd "$root/work" && MOCK_REGISTRY="$registry" MOCK_PUBLISH="$pub" \
      MOCK_VERSION_EXISTS="${MOCK_VERSION_EXISTS:-}" MOCK_STATE_DIR="$root" \
      bash "$SCRIPT" "$@" )
}

# --- test bodies ---

t_autobump_success_commits_and_pushes_bump() {
  # manifest 0.1.0, registry 0.1.0 -> target 0.1.1 (registry + patch).
  local root; root="$(_sandbox 0.1.0)"
  local out; out="$(_run "$root" 0.1.0 ok auto-bump . main branch)" \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["version"]=="0.1.1" and d["credit_signature"] is False and d["first_publish"] is False' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "2" ]] || { echo "    FAIL: expected the bump commit on the remote" >&2; return 1; }
  [[ "$(_remote_msg "$root")" == *"Bump testws/testplugin to 0.1.1"* ]] || { echo "    FAIL: bump commit message wrong: $(_remote_msg "$root")" >&2; return 1; }
  [[ "$(_remote_msg "$root")" == "Bump testws/testplugin to 0.1.1" ]] || { echo "    FAIL: unexpected bump commit message" >&2; return 1; }
  [[ "$(_remote_version "$root")" == "0.1.1" ]] || { echo "    FAIL: remote manifest not bumped to 0.1.1" >&2; return 1; }
  [[ "$(git -C "$root/remote.git" show main:agent-plugin.yaml)" == $'name: testws/testplugin\nversion: "0.1.1" # preserve formatting' ]] || return 1
  [[ "$(echo "$out" | python3 -c 'import json,sys;print(json.load(sys.stdin)["source_commit"])')" == "$(git -C "$root/remote.git" rev-parse main)" ]] || return 1
}

t_combined_stamp_pushes_only_bookkeeping_once() {
  local publication="$1"; shift
  local root; root="$(_sandbox 0.1.0 7.8.9)"
  printf '# Changelog\n\n### A merged change\n' > "$root/work/CHANGELOG.md"
  git -C "$root/work" add CHANGELOG.md
  git -C "$root/work" commit -q -m 'fixture changelog'
  git -C "$root/work" push -q origin main
  printf '#!/bin/sh\nprintf "push\\n" >> "%s/pushes"\n' "$root" > "$root/remote.git/hooks/post-receive"
  chmod +x "$root/remote.git/hooks/post-receive"
  printf 'unrelated\n' > "$root/work/unrelated.txt"
  git -C "$root/work" add unrelated.txt
  local out; out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 "$publication" auto-bump . main branch false true "$@")" || return 1
  [[ "$(cat "$root/pushes")" == push ]] || return 1
  [[ "$(git -C "$root/work" diff --cached --name-only)" == unrelated.txt ]] || return 1
  local expected_paths=$'.tessl-plugin/plugin.json\nCHANGELOG.md'
  if [[ "${1:-true}" == false ]]; then
    git -C "$root/remote.git" diff --exit-code main^ main -- agent-plugin.yaml || return 1
    git -C "$root/work" diff --exit-code HEAD -- agent-plugin.yaml || return 1
  else
    expected_paths+=$'\nagent-plugin.yaml'
    [[ "$(git -C "$root/remote.git" show main:agent-plugin.yaml)" == $'name: testws/testplugin\nversion: "0.1.1" # preserve formatting' ]] || return 1
  fi
  [[ "$(git -C "$root/remote.git" diff-tree --no-commit-id --name-only -r main)" == "$expected_paths" ]] || return 1
  [[ "$(_remote_version "$root")" == 0.1.1 ]] || return 1
  git -C "$root/remote.git" show main:CHANGELOG.md | grep '^## 0.1.1 — ' >/dev/null || return 1
  [[ "$(_remote_msg "$root")" == "Bump testws/testplugin to 0.1.1" ]] || return 1
}

t_unstamped_opt_out_commits_only_tessl() {
  local publication="$1" landed_after_error="$2" root out stamp
  root="$(_sandbox 0.1.0 7.8.9)" || return 1
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 "$publication" auto-bump . main branch false false false)" || return 1
  [[ "$(_remote_count "$root")" == 2 && "$(_remote_version "$root")" == 0.1.1 ]] || return 1
  [[ "$(git -C "$root/remote.git" diff-tree --no-commit-id --name-only -r main)" == .tessl-plugin/plugin.json ]] || return 1
  git -C "$root/work" diff --exit-code HEAD -- agent-plugin.yaml || return 1
  stamp="$(git -C "$root/remote.git" rev-parse main)" || return 1
  python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["outcome"] == "success" and d["version"] == "0.1.1", d
assert d["landed_after_error"] is (sys.argv[1] == "true") and d["source_commit"] == sys.argv[2], d
' "$landed_after_error" "$stamp" <<< "$out"
}

t_autobump_without_acr_manifest_still_publishes() {
  local root; root="$(_sandbox 0.1.0)"
  git -C "$root/work" rm -q agent-plugin.yaml
  git -C "$root/work" commit -q -m 'Tessl-only fixture'
  git -C "$root/work" push -q origin main
  local out; out="$(_run "$root" 0.1.0 ok auto-bump . main branch)" || return 1
  [[ "$(_remote_version "$root")" == 0.1.1 ]] || return 1
  [[ ! -e "$root/work/agent-plugin.yaml" ]] || return 1
}

t_invalid_acr_sync_input_stops_before_publish() {
  local root; root="$(_sandbox 0.1.0 7.8.9)"
  local err rc=0
  err="$(_run "$root" 0.1.0 ok auto-bump . main branch false false typo 2>&1)" || rc=$?
  [[ $rc -eq 2 && "$err" == *"sync-acr-manifest must be 'true' or 'false'"* ]] || return 1
  [[ ! -f "$root/publish-invocation" && "$(_remote_count "$root")" == 1 ]] || return 1
  git -C "$root/work" diff --exit-code HEAD
}

t_invalid_acr_version_stops_before_publish() {
  local root; root="$(_sandbox 0.1.0)"
  printf 'version: unsupported\n' > "$root/work/agent-plugin.yaml"
  local out rc=0
  out="$(_run "$root" 0.1.0 ok auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 && ! -f "$root/publish-invocation" ]] || return 1
  [[ "$(_remote_version "$root")" == 0.1.0 && "$(_remote_count "$root")" == 1 ]] || return 1
}

t_commit_failure_stays_red_without_publishing_old_source() {
  local root; root="$(_sandbox 0.1.0)"
  printf '#!/bin/sh\nexit 1\n' > "$root/work/.git/hooks/pre-commit"
  chmod +x "$root/work/.git/hooks/pre-commit"
  local out rc=0
  out="$(_run "$root" 0.1.0 ok auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 && "$(_remote_version "$root")" == 0.1.0 ]] || return 1
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["source_commit"] is None and d["credit_signature"] is False' || return 1
}

t_stale_manifest_bumps_from_registry_no_collision() {
  # THE REGRESSION: manifest fell behind (0.1.0) while the registry advanced to
  # 0.1.5 (a credit-outage run skipped the commit-back). tessl `--bump patch`
  # would try 0.1.1 and collide; registry-aware compute targets 0.1.6.
  local root; root="$(_sandbox 0.1.0)"
  local out; out="$(_run "$root" 0.1.5 ok auto-bump . main branch)" \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["version"]=="0.1.6"' \
    || { echo "    FAIL: a stale manifest must bump from the registry (0.1.5 -> 0.1.6), not the manifest (0.1.1): $out" >&2; return 1; }
  [[ "$(_remote_version "$root")" == "0.1.6" ]] || { echo "    FAIL: remote manifest not set to 0.1.6" >&2; return 1; }
  [[ "$(_remote_msg "$root")" == *"Bump testws/testplugin to 0.1.6"* ]] || { echo "    FAIL: bump commit message wrong: $(_remote_msg "$root")" >&2; return 1; }
}

t_manifest_ahead_publishes_manifest() {
  # A human bumped the manifest to 0.2.0 (minor) while the registry is at 0.1.5.
  # The manifest is ahead -> publish it as-is (0.2.0), do not registry-patch.
  local root; root="$(_sandbox 0.2.0)"
  local out; out="$(_run "$root" 0.1.5 ok auto-bump . main branch)" \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["version"]=="0.2.0"' \
    || { echo "    FAIL: a manifest ahead of the registry must publish the manifest version (0.2.0): $out" >&2; return 1; }
}

t_credit_fail_reports_signature_no_commit() {
  local root; root="$(_sandbox 0.1.0)"
  local before; before="$(_remote_count "$root")"
  local out rc
  out="$(_run "$root" 0.1.0 credit_fail auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: expected non-zero exit on a failed publish" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is True and d["version"] is None' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "$before" ]] || { echo "    FAIL: a commit was pushed on a failed publish" >&2; return 1; }
}

t_credit_warning_then_other_fail_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc
  out="$(_run "$root" 0.1.0 credit_warning_then_fail auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: expected non-zero exit" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False' \
    || { echo "    FAIL: an early credit warning + a different terminal failure must report credit_signature=false: $out" >&2; return 1; }
}

t_credit_error_then_plain_terminal_fail_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc
  out="$(_run "$root" 0.1.0 credit_then_plain_fail auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: expected non-zero exit" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False' \
    || { echo "    FAIL: a credit error followed by a plain-text terminal failure must report credit_signature=false: $out" >&2; return 1; }
}

t_credit_then_unrelated_url_fail_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc
  out="$(_run "$root" 0.1.0 credit_then_url_fail auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: expected non-zero exit" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False' \
    || { echo "    FAIL: a credit mention + an unrelated url-only terminal failure must report credit_signature=false: $out" >&2; return 1; }
}

t_other_fail_no_signature_no_commit() {
  local root; root="$(_sandbox 0.1.0)"
  local before; before="$(_remote_count "$root")"
  local out rc
  out="$(_run "$root" 0.1.0 other_fail auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: expected non-zero exit" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False' \
    || { echo "    FAIL: a non-credit failure must report credit_signature=false: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "$before" ]] || { echo "    FAIL: a commit was pushed on a failed publish" >&2; return 1; }
}

t_asis_success_does_not_commit_back() {
  # as-is publishes the manifest version verbatim, never reading the registry.
  local root; root="$(_sandbox 0.2.0)"
  local before; before="$(_remote_count "$root")"
  local out; out="$(_run "$root" error ok as-is . main branch)" \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["version"]=="0.2.0"' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "$before" ]] || { echo "    FAIL: as-is mode must not commit back" >&2; return 1; }
  git -C "$root/work" diff --exit-code -- .tessl-plugin/plugin.json agent-plugin.yaml || return 1
}

t_first_publish_sets_flag_no_bump() {
  # registry empty (never published) -> target = manifest, first_publish true;
  # manifest unchanged -> nothing to commit back.
  local root; root="$(_sandbox 0.1.0)"
  local before; before="$(_remote_count "$root")"
  local out; out="$(_run "$root" empty ok auto-bump . main branch)" \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["first_publish"] is True and d["version"]=="0.1.0"' \
    || { echo "    FAIL: first publish should set first_publish=true, version 0.1.0: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "$before" ]] || { echo "    FAIL: first publish should not commit a bump" >&2; return 1; }
}

t_default_publish_includes_evals() {
  local root; root="$(_sandbox 0.1.0)"
  _run "$root" error ok as-is . main branch >/dev/null \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  [[ "$(_publish_invocation "$root")" == "plugin publish ." ]] \
    || { echo "    FAIL: default invocation changed: $(_publish_invocation "$root")" >&2; return 1; }
}

t_skip_evals_forwards_flag() {
  local root; root="$(_sandbox 0.1.0)"
  _run "$root" error ok as-is . main branch true >/dev/null \
    || { echo "    FAIL: script exited non-zero" >&2; return 1; }
  [[ "$(_publish_invocation "$root")" == "plugin publish --skip-evals ." ]] \
    || { echo "    FAIL: --skip-evals was not forwarded: $(_publish_invocation "$root")" >&2; return 1; }
}

t_invalid_skip_evals_is_usage_error() {
  local root; root="$(_sandbox 0.1.0)"
  local err rc=0
  err="$(_run "$root" error ok as-is . main branch yes 2>&1 >/dev/null)" || rc=$?
  [[ "$rc" -eq 2 ]] || { echo "    FAIL: expected exit 2, got $rc" >&2; return 1; }
  [[ "$err" == *"skip-evals must be 'true' or 'false'"* ]] \
    || { echo "    FAIL: missing validation diagnostic: $err" >&2; return 1; }
  [[ ! -e "$root/publish-invocation" ]] \
    || { echo "    FAIL: invalid skip-evals reached tessl" >&2; return 1; }
}

t_registry_read_failure_publishes_nothing() {
  local root; root="$(_sandbox 0.1.0)"
  local before; before="$(_remote_count "$root")"
  local out rc
  out="$(_run "$root" error ok auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: a registry read failure must exit non-zero" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False and d["version"] is None' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "$before" ]] || { echo "    FAIL: nothing should be committed on a pre-publish failure" >&2; return 1; }
}

t_logged_out_404_publishes_nothing() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(_run "$root" logged_out_404 ok auto-bump . main branch 2>"$root/err")" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: logged-out 404 must fail, got $rc" >&2; return 1; }
  echo "$out" | jq -e '.outcome == "failure" and .first_publish == false and .version == null' >/dev/null \
    || { echo "    FAIL: logged-out 404 emitted unexpected JSON: $out" >&2; return 1; }
  [[ ! -e "$root/publish-invocation" && "$(_remote_count "$root")" == 1 ]] \
    || { echo "    FAIL: logged-out 404 must not publish or commit" >&2; return 1; }
  [[ "$(cat "$root/err")" == *"tessl login"* ]] \
    || { echo "    FAIL: missing login diagnostic" >&2; return 1; }
}

t_push_blocked_reds_the_run() {
  # manifest 0.1.0, registry 0.1.0 -> target 0.1.1; publish ok; commit-back push
  # blocked (non-ff) -> red, no PR fallback.
  local root; root="$(_sandbox 0.1.0)"
  _advance_remote_main "$root"
  local out rc
  out="$(_run "$root" 0.1.0 ok auto-bump . main branch)"; rc=$?
  [[ "$rc" -ne 0 ]] || { echo "    FAIL: a rejected bump-push must red the run" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False and d["version"]=="0.1.1" and d["source_commit"] is None' \
    || { echo "    FAIL: blocked push should emit outcome=failure, credit_signature=false, version 0.1.1: $out" >&2; return 1; }
  if _remote_has_bump_branch "$root"; then
    echo "    FAIL: a fallback bump branch was pushed — there must be no PR fallback" >&2; return 1
  fi
}

t_prepare_reserves_unpublished_version() {
  local root first second
  root="$(_sandbox 0.1.0)"
  first="$(PREPARE_TESSL_BASELINE=0.1.0 _run "$root" 0.1.0 ok prepare . main branch)" || return 1
  second="$(PREPARE_TESSL_BASELINE=0.1.0 _run "$root" 0.1.0 ok prepare . main branch)" || return 1
  [[ ! -e "$root/publish-invocation" ]] &&
    jq -e '.version == "0.1.1"' <<< "$first" >/dev/null &&
    jq -e '.version == "0.1.2"' <<< "$second" >/dev/null
}

t_accepted_push_with_lost_reply_returns_stamp_but_stays_red() {
  local root real_git out rc=0 stamp
  root="$(_sandbox 0.1.0)"
  real_git="$(command -v git)"
  mkdir "$root/bin"
  cat > "$root/bin/git" <<'STUB'
#!/usr/bin/env bash
if [[ "$1" == push ]]; then
  "$REAL_GIT" "$@" || exit 2
  exit 1
fi
exec "$REAL_GIT" "$@"
STUB
  chmod +x "$root/bin/git"
  out="$(PATH="$root/bin:$PATH" REAL_GIT="$real_git" PREPARE_TESSL_BASELINE=0.1.0 _run "$root" 0.1.0 ok "${1:-auto-bump}" . main branch)" || rc=$?
  stamp="$(git -C "$root/remote.git" rev-parse main)"
  [[ "$rc" == 1 && "$(_remote_version "$root")" == 0.1.1 ]] || return 1
  jq -e --arg stamp "$stamp" '.outcome == "failure" and .source_commit == $stamp and .credit_signature == false' <<< "$out" >/dev/null
}

t_wrong_arity_is_usage_error() {
  local root; root="$(_sandbox 0.1.0)"
  local err rc
  err="$( ( cd "$root/work" && bash "$SCRIPT" auto-bump . ) 2>&1 >/dev/null )"; rc=$?
  [[ "$rc" -eq 2 ]] || { echo "    FAIL: expected exit 2 on wrong arity, got $rc" >&2; return 1; }
  [[ "$err" == *"usage:"* ]] || { echo "    FAIL: missing usage message: $err" >&2; return 1; }
}


# --- landed-after-error reconciliation (the ~20s publish timeout) ---

# THE REGRESSION this path exists for: the tessl CLI gave up at 20 seconds while
# the server completed the upload, so `tessl plugin publish` exited 1 for a
# publish that LANDED (jbaruch/nanoclaw-admin run 32450781941 — 0.1.497 was
# created inside that run's window). Exit code alone cannot tell that from a
# real failure, and "the registry advanced" cannot either (an interleaved
# publish advances it too) — the EXACT version can.
t_timeout_but_landed_greens_and_commits_back() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 0 ]] || { echo "    FAIL: expected exit 0 for a landed publish, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="success", d
assert d["landed_after_error"] is True, d
assert d["version"]=="0.1.1", d
assert d["credit_signature"] is False, d
assert "timed out" in (d["terminal_line"] or ""), d
# The reconciled exit is 0, but the PUBLISH command exited 1 — a caller that
# reports the failure needs the real one, not the reconciled verdict.
assert d["exit_code"] == 0, d
assert d["publish_exit_code"] == 1, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  # The commit-back is the half that used to be skipped, leaving the manifest
  # behind the registry after every tolerated failure.
  [[ "$(_remote_version "$root")" == "0.1.1" ]] || { echo "    FAIL: manifest not bumped on the landed path: $(_remote_version "$root")" >&2; return 1; }
  [[ "$(_remote_msg "$root")" == "Bump testws/testplugin to 0.1.1" ]] || { echo "    FAIL: unexpected bump commit message" >&2; return 1; }
}

# Regression: the server finishes after the first post-timeout read, without
# another upload. The exact same version earns the existing tolerance.
t_timeout_landing_after_first_read() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=delayed _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 0 ]] || return 1
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["landed_after_error"] is True and d["version"]=="0.1.1",d' || return 1
  [[ "$(_remote_version "$root")" == "0.1.1" ]] || return 1
  [[ "$(wc -l < "$root/publish-calls" | tr -d ' ')" == "1" ]] || return 1
  [[ "$(wc -l < "$root/sleep-calls" | tr -d ' ')" == "1" ]]
}

# Total seconds smart-publish asked the sleep stub for.
_slept() { # <root>
  local total=0 s
  while IFS= read -r s; do total=$(( total + s )); done < "$1/sleep-calls"
  printf '%s' "$total"
}

# A version that never appears is polled within the budget, then stays red
# with a single upload.
t_timeout_still_absent_does_not_upload_again() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=no _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 ]] || return 1
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["landed_after_error"] is False,d' || return 1
  [[ "$(_remote_count "$root")" == "1" ]] || return 1
  [[ "$(wc -l < "$root/publish-calls" | tr -d ' ')" == "1" ]] || return 1
  local slept; slept="$(_slept "$root")"
  (( slept > 0 && slept <= 60 )) || { echo "    FAIL: expected a poll within the 60 s budget, slept ${slept} s" >&2; return 1; }
}

# #815: the version appears only after the first two rereads. The bounded poll
# finds it on the third and greens without another upload.
t_timeout_landing_after_two_rereads() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=late _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 0 ]] || { echo "    FAIL: expected exit 0 for a late landing, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="success" and d["landed_after_error"] is True and d["version"]=="0.1.1",d' || return 1
  [[ "$(_remote_version "$root")" == "0.1.1" ]] || return 1
  [[ "$(wc -l < "$root/publish-calls" | tr -d ' ')" == "1" ]] || return 1
  local slept; slept="$(_slept "$root")"
  (( slept > 0 && slept < 60 )) || { echo "    FAIL: expected the poll to stop early once found, slept ${slept} s" >&2; return 1; }
}

t_timeout_unknown_post_read_is_not_retried() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=post_error _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 ]] || return 1
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["landed_after_error"] is False,d' || return 1
  [[ "$(_remote_count "$root")" == "1" ]] || return 1
  [[ "$(wc -l < "$root/publish-calls" | tr -d ' ')" == "1" ]] || return 1
  [[ ! -e "$root/sleep-calls" ]]
}

# The real out-of-credits case lands the artifact too, so it greens on the same
# evidence — the signature is now descriptive, not the deciding factor.
t_credit_fail_that_landed_greens() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 credit_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 0 ]] || { echo "    FAIL: expected exit 0, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="success" and d["landed_after_error"] is True and d["credit_signature"] is True, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
}

# version_exists must answer "unknown" — never "false" — for a payload it
# cannot read as an explicit boolean. "false" on the PRE-publish probe is
# fail-OPEN: it asserts the version was absent beforehand, which is the
# precondition that enables the landed-after-error tolerance. Sourcing the
# script (its main() guard keeps main from running) exposes the helper, and
# pointing _sp_dir at a stub replaces the probe it shells out to.
t_version_exists_answers_unknown_for_a_non_boolean_payload() {
  local stub_dir="$TESTTMP/rhv-stub"
  mkdir -p "$stub_dir" || { echo "    FAIL: cannot create $stub_dir" >&2; return 1; }
  # Parseable JSON, exit 0, but no boolean `exists`.
  cat > "$stub_dir/registry-has-version.sh" <<'STUB'
#!/usr/bin/env bash
echo '{"version":"0.1.1"}'
STUB
  local out
  out="$(
    # shellcheck disable=SC1090  # SCRIPT resolves at runtime to the script under test
    source "$SCRIPT" || true
    set +e
    _sp_dir="$stub_dir"
    version_exists ws slug 0.1.1 "probe" 2>/dev/null
  )"
  [[ "$out" == "unknown" ]] \
    || { echo "    FAIL: expected 'unknown' for a non-boolean payload, got '${out}'" >&2; return 1; }
}

# The tolerance is a CLOSED allowlist of terminal failures (the signature
# constants at the top of smart-publish.sh), not "any failure whose version
# turns up". An unrelated failure stays RED even when the exact version appears
# right afterwards — which is what a concurrent publisher taking that number
# looks like from inside this run.
t_unrelated_failure_stays_red_even_if_version_appears() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 other_fail_landed auto-bump . main branch 2>/dev/null)" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: an unrecognized failure must stay red, got exit ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="failure" and d["landed_after_error"] is False and d["version"] is None, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "1" ]] || { echo "    FAIL: an unrecognized failure must not commit a bump back" >&2; return 1; }
}
# A version that was ALREADY on the registry before this run cannot prove this
# run landed anything: an as-is republish, or the loser of two merges racing for
# the same auto-bump number, would otherwise green a run that published nothing.
t_preexisting_version_earns_no_tolerance() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=yes _run "$root" 0.1.0 timeout_fail as-is . main branch 2>/dev/null)" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: expected exit 1 for a pre-existing version, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="failure" and d["landed_after_error"] is False, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
}

# Fail CLOSED: the version is NOT on the registry, so nothing landed — red, and
# no bump commit.
t_failed_publish_absent_version_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=no _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: expected exit 1, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="failure" and d["landed_after_error"] is False and d["version"] is None, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "1" ]] || { echo "    FAIL: nothing landed, so nothing should be committed back" >&2; return 1; }
}

# An INDETERMINATE read (auth/network, not a 404) is not a landing either — a
# caller that cannot tell must never report a release.
t_indeterminate_existence_read_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=error _run "$root" 0.1.0 timeout_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: expected exit 1, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="failure" and d["landed_after_error"] is False, d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
}

# The bump-push stays deliberately OUTSIDE the tolerance: landed, but the push
# was rejected -> still red (rules/ci-safety.md).
t_landed_after_error_but_blocked_push_stays_red() {
  local root; root="$(_sandbox 0.1.0)"
  _advance_remote_main "$root"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 timeout_fail auto-bump . main branch 2>/dev/null)" || rc=$?
  [[ $rc -eq 1 ]] || { echo "    FAIL: expected exit 1 on a blocked push, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="failure" and d["landed_after_error"] is True and d["version"]=="0.1.1", d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
}

t_credit_landed_but_blocked_push_cannot_pass_confirm_gate() {
  local root; root="$(_sandbox 0.1.0)"
  _advance_remote_main "$root"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 credit_fail auto-bump . main branch)" || rc=$?
  [[ $rc -eq 1 ]] || return 1
  echo "$out" | python3 -c 'import json,sys;d=json.load(sys.stdin);assert d["outcome"]=="failure" and d["credit_signature"] is False and d["source_commit"] is None' || return 1
  [[ "$(_remote_version "$root")" == 0.1.0 ]] || return 1
}

# as-is mode has no commit-back, so a landed-after-error publish greens without
# touching the remote.
t_asis_landed_after_error_greens_without_commit() {
  local root; root="$(_sandbox 0.1.0)"
  local out rc=0
  out="$(MOCK_VERSION_EXISTS=after _run "$root" 0.1.0 timeout_fail as-is . main branch)" || rc=$?
  [[ $rc -eq 0 ]] || { echo "    FAIL: expected exit 0, got ${rc}" >&2; return 1; }
  echo "$out" | python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["outcome"]=="success" and d["landed_after_error"] is True and d["version"]=="0.1.0", d' \
    || { echo "    FAIL: unexpected JSON: $out" >&2; return 1; }
  [[ "$(_remote_count "$root")" == "1" ]] || { echo "    FAIL: as-is must not commit back" >&2; return 1; }
}

main() {
  echo "== smart-publish.sh tests =="
  run "stamp and both manifests share one guarded push" t_combined_stamp_pushes_only_bookkeeping_once ok
  run "opt-out stamps and bumps Tessl without changing divergent ACR manifest" t_combined_stamp_pushes_only_bookkeeping_once ok false
  run "opt-out preserves divergent ACR manifest after credit landing" t_combined_stamp_pushes_only_bookkeeping_once credit_fail false
  run "unstamped opt-out commits only Tessl on success" t_unstamped_opt_out_commits_only_tessl ok false
  run "unstamped opt-out commits only Tessl after credit landing" t_unstamped_opt_out_commits_only_tessl credit_fail true
  run "unstamped opt-out commits only Tessl after timeout landing" t_unstamped_opt_out_commits_only_tessl timeout_fail true
  run "invalid ACR sync input stops before publish" t_invalid_acr_sync_input_stops_before_publish
  run "credit landing pushes stamp and both manifests once" t_combined_stamp_pushes_only_bookkeeping_once credit_fail
  run "timeout landing pushes stamp and both manifests once" t_combined_stamp_pushes_only_bookkeeping_once timeout_fail
  run "Tessl-only auto-bump needs no ACR manifest" t_autobump_without_acr_manifest_still_publishes
  run "invalid ACR version stops before publishing" t_invalid_acr_version_stops_before_publish
  run "failed commit cannot report the old source as published" t_commit_failure_stays_red_without_publishing_old_source
  run "lost push reply emits the verified stamp and preserves failure" t_accepted_push_with_lost_reply_returns_stamp_but_stays_red
  run "lost prepare reply preserves the verified stamp and failure" t_accepted_push_with_lost_reply_returns_stamp_but_stays_red prepare
  run "unpublished preparation reserves its version" t_prepare_reserves_unpublished_version
  run "credit landing plus rejected push cannot pass confirm" t_credit_landed_but_blocked_push_cannot_pass_confirm_gate
  run "auto-bump success commits + pushes the bump without a CI-skip marker"    t_autobump_success_commits_and_pushes_bump
  run "stale manifest bumps from the registry (no collision)"    t_stale_manifest_bumps_from_registry_no_collision
  run "manifest ahead of registry publishes the manifest"        t_manifest_ahead_publishes_manifest
  run "credit failure reports credit_signature, no commit"       t_credit_fail_reports_signature_no_commit
  run "early credit warning + other terminal failure -> red"     t_credit_warning_then_other_fail_stays_red
  run "credit error + plain-text terminal failure -> red"        t_credit_error_then_plain_terminal_fail_stays_red
  run "credit + unrelated url-only terminal failure -> red"      t_credit_then_unrelated_url_fail_stays_red
  run "non-credit failure reports no signature, no commit"       t_other_fail_no_signature_no_commit
  run "as-is success does not commit back"                       t_asis_success_does_not_commit_back
  run "first publish (empty registry) sets flag, no bump"        t_first_publish_sets_flag_no_bump
  run "default publish leaves eval upload enabled"              t_default_publish_includes_evals
  run "skip-evals forwards Tessl's supported flag"              t_skip_evals_forwards_flag
  run "invalid skip-evals is rejected before publish"           t_invalid_skip_evals_is_usage_error
  run "registry read failure publishes nothing"                  t_registry_read_failure_publishes_nothing
  run "logged-out 404 publishes nothing"                         t_logged_out_404_publishes_nothing
  run "a blocked bump-push reds the run (no PR fallback)"        t_push_blocked_reds_the_run
  run "wrong arity is a usage error (exit 2)"                    t_wrong_arity_is_usage_error
  run "publish timeout that LANDED greens + commits back (#310)" t_timeout_but_landed_greens_and_commits_back
  run "timeout landing after first read commits without another upload" t_timeout_landing_after_first_read
  run "timeout still absent stays red without another upload" t_timeout_still_absent_does_not_upload_again
  run "timeout landing after two rereads greens without another upload (#815)" t_timeout_landing_after_two_rereads
  run "timeout with unknown post-read stays red without a retry" t_timeout_unknown_post_read_is_not_retried
  run "out-of-credits exit that landed greens on the same test"  t_credit_fail_that_landed_greens
  run "failed publish whose version is absent stays red"         t_failed_publish_absent_version_stays_red
  run "indeterminate existence read stays red (fail closed)"     t_indeterminate_existence_read_stays_red
  run "landed but blocked bump-push stays red"                   t_landed_after_error_but_blocked_push_stays_red
  run "as-is landed-after-error greens without a commit"         t_asis_landed_after_error_greens_without_commit
  run "a pre-existing version earns no landed tolerance"         t_preexisting_version_earns_no_tolerance
  run "an unrelated failure stays red even if the version appears" t_unrelated_failure_stays_red_even_if_version_appears
  run "version_exists answers unknown for a non-boolean payload" t_version_exists_answers_unknown_for_a_non_boolean_payload
  echo "== summary: ${PASS_COUNT} passed, ${FAIL_COUNT} failed =="
  [[ "$FAIL_COUNT" -eq 0 ]]
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
