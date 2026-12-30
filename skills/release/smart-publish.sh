#!/usr/bin/env bash
# Publish a tessl plugin, CAPTURING the publish command's output so a
# post-publish out-of-credits exit can be told apart from any other failure.
#
# Why this exists (skills/release/references/release-contract.md "Credits Never Block Publishing"): a
# tessl org out-of-credits makes `tessl plugin publish` exit non-zero AFTER
# the artifact already published —
#   ✔ Published …@X  ->  ✔ Uploaded evals  ->  ##[error]Out of credits  ->  exit 1
# The release LANDED; the non-zero exit is a post-publish billing failure. The
# confirm gate tolerates that ONLY when it can NAME the failing step from the
# logs (the rule's requirement: "confirming the artifact landing AND naming the
# failing step from the logs"). A live org-credit-state proxy cannot — a
# genuine eval or bump-push failure during the same out-of-credits window looks
# identical. The out-of-credits SIGNATURE in the publish command's own output
# is the discriminator, and reading it requires OWNING the publish call rather
# than delegating to the opaque third-party `tesslio/patch-version-publish`
# composite action (a `uses:` step's stdout cannot be captured for a later
# step). So this script replaces that action: auto-bump on publish + a manifest
# commit-back, plus the output capture the gate needs. The bump is REGISTRY-
# aware (registry empty -> the manifest; manifest strictly ahead -> the manifest;
# otherwise -> registry latest + one patch), not patch-version-publish's
# manifest-based `--bump patch`, which collides once a credit-outage run skips
# the commit-back and the manifest falls behind the registry.
#
# Landed-after-error reconciliation: a non-zero exit does NOT prove the artifact
# did not land, and credits are not the only way that happens. The tessl CLI's
# ~20s client-side publish timeout prints `✘ Failed to publish` / `✘ Publish
# timed out after 20 seconds` and exits 1 for an upload the SERVER completed
# (jbaruch/nanoclaw-admin run 32450781941: 0.1.497 was created at 05:30:46,
# inside that run's window, with no other publish in flight). So on ANY non-zero
# exit this script asks the registry whether the EXACT version it just tried to
# publish is there (registry-has-version.sh) — and ONLY for the closed set of
# terminal failures whose exit is known to follow a completed publish (the two
# signature constants below). If it is, the release LANDED: the
# manifest bump is committed back as usual and the script exits 0, reporting
# `landed_after_error` with the terminal failure line so the caller can name the
# failing step (rules/ci-safety.md — confirm the artifact landed AND name the
# failing step). "Registry advanced past a baseline" could not do this job: an
# interleaved publish advances it too. An exact-version hit cannot be faked, and
# an INDETERMINATE read fails closed — still red.
#
# The bump-push is deliberately outside that tolerance: a rejected push after a
# landed publish still exits non-zero and reds the run, exactly as before.
#
# The credit signature is bound CAUSALLY to the exit, not matched anywhere in
# the log: it must BE the TERMINAL FAILURE line — the last SUBSTANTIVE line the
# process printed before exiting non-zero, after tessl's benign trailing
# continuation lines (a `→ https://tessl.io/pricing` link, blanks) are stripped.
# A DIFFERENT failure after the credit mention leaves its own error text as the
# terminal line and stays red (fail CLOSED); an early low-credit warning ahead of
# a different terminal failure likewise stays red. Only on a non-zero exit; no
# substantive line or a scan error also fails closed. A tessl wording change
# stops matching and degrades to red, never to a wrongly-green release. The
# credit text is the top-of-file constant below.
#
# Usage: smart-publish.sh <mode> <plugin-path> <ref-name> <ref-type> [<skip-evals>] [<stamp-changelog>] [<sync-acr-manifest>]
#   <mode>        auto-bump = compute the next version REGISTRY-aware (registry
#                 empty -> the manifest; manifest strictly ahead -> the manifest;
#                 otherwise -> registry latest + one patch), write it into the
#                 manifest, publish it, and commit the manifest back; as-is =
#                 publish the manifest version verbatim, no bump, no commit-back.
#                 prepare = reserve and commit the dual release before either publisher
#                 using PREPARE_TESSL_BASELINE from the successful baseline check.
#   <plugin-path> directory to publish (usually '.'); the manifest is
#                 auto-detected under it (.tessl-plugin/plugin.json, then
#                 tile.json).
#   <ref-name>    GITHUB_REF_NAME — the protected branch the auto-bump commit is
#                 pushed to (HEAD:<ref-name>). A rejected push reds the run (a
#                 bump-push failure). Unused by as-is mode.
#   <ref-type>    GITHUB_REF_TYPE — commit-back only pushes on "branch"; a
#                 non-branch ref skips the bump-push with a warning (the publish
#                 still succeeded), never fails a landed release.
#   <skip-evals>  true = pass `--skip-evals` to `tessl plugin publish`; false
#                 (default) = publish scenarios from <plugin-path>/evals when
#                 present.
#   <stamp-changelog> true = stamp CHANGELOG.md before auto-bump publication,
#                 then push it with the manifest update(s) in one bookkeeping commit.
#                 Default false; as-is consumers retain their own stamp step.
#   <sync-acr-manifest> true (default) = mirror the auto-bump to agent-plugin.yaml
#       when present; false = do not rewrite or commit that file.
# Out:  ONE JSON object on stdout —
#         {"outcome":"success"|"failure","exit_code":N,
#          "version":"x.y.z"|null,"credit_signature":true|false,
#          "first_publish":true|false,"landed_after_error":true|false,
#          "terminal_line":"<last substantive line>"|null,
#          "publish_exit_code":N,"source_commit":"<source SHA>"|null}
#       On a branch, source_commit identifies the acknowledged push, a commit
#       verified in remote history after a push error, or HEAD on a no-op.
#       A verified SHA does not clear a push error.
#       `landed_after_error` is true when the publish command exited non-zero
#       and the registry proved the exact version landed anyway;
#       `terminal_line` carries that exit's last substantive output line and
#       `publish_exit_code` the publish command's OWN exit, so the caller can
#       name the failing step accurately — `exit_code` is this script's
#       reconciled exit and is 0 on that path. The publish command's own output and
#       all diagnostics go to stderr (so the CI log still shows the publish),
#       keeping stdout a clean JSON line.
# Exit: In prepare mode, 0 confirms the release bookkeeping before any upload.
#       In upload modes, 0 when the artifact is on the registry — a clean publish, OR a non-zero
#       publish exit whose exact version the registry confirms landed (the
#       landed-after-error path above); the publish command's real exit code
#       when nothing landed or the check was indeterminate; 1 when the publish
#       landed but the manifest bump-push was rejected (a post-publish failure
#       that stays red); 2 on a usage error; 1 on a pre-publish setup failure
#       (bad manifest, registry unreachable) — nothing published, gate reds it.

set -euo pipefail

# Directory of this script — used to locate the sibling registry-version.sh.
# Command substitution strips every trailing newline, so the script directory
# never passes through one bare: parameter expansion derives it (#487), and a
# sentinel carries `pwd` across the strip (#466).
case "${BASH_SOURCE[0]}" in
  */*) _sp_src="${BASH_SOURCE[0]%/*}" ;;
  *) _sp_src=. ;;
esac
if ! _sp_dir="$(CDPATH='' cd -- "${_sp_src:-/}" && pwd && printf x)"; then
  echo "error: cannot enter the script directory ${_sp_src:-/} — restore read and search access to the plugin directory, or reinstall the plugin, then re-run" >&2
  exit 1
fi
_sp_dir="${_sp_dir%x}"
_sp_dir="${_sp_dir%$'\n'}"

# The out-of-credits signature. tessl's real out-of-credits tail is a multi-line
# block, observed live (fifty-tabs-of-fares 0.16.3, jbaruch-travel-policy 0.7.59):
#   ##[error]Out of credits. Upgrade at https://tessl.io/pricing
#   ✘ Your organization has run out of credits. …
#   → https://tessl.io/pricing            <- benign trailing link, NOT the failure
# Matched case-insensitively against the TERMINAL FAILURE line — the last
# SUBSTANTIVE output line, after tessl's benign trailing link/blank lines are
# stripped — never anywhere earlier. So neither an early credit warning nor a
# credit mention trailed by a DIFFERENT failure (its own error text, which
# becomes the terminal line) greens a genuine failure, while the real block above
# still matches on its `✘ …out of credits…` line. Conservative: a wording change
# stops matching and the failure stays RED (safe). Update this constant if tessl
# changes the wording; ONLY tessl's exact pricing link (optionally arrow-prefixed)
# is stripped as benign — every other URL stays substantive.
readonly CREDIT_SIGNATURE_REGEX='out of credits'

# The OTHER terminal failure whose exit happens AFTER the server-side publish
# completed: the tessl CLI's client-side publish timeout. It gives up at ~20s
# while the upload finishes server-side, printing `✘ Failed to publish` then
# `✘ Publish timed out after 20 seconds: The operation timed out.` and exiting
# 1 (jbaruch/nanoclaw-admin run 32450781941). Matched the same way as the credit
# signature — against the TERMINAL failure line only.
#
# These two constants are the CLOSED allowlist of exits the landed-after-error
# reconciliation tolerates. Every other non-zero exit stays RED even when the
# version appears on the registry afterwards: "the version is there" and "this
# run put it there" are different claims, and only a known
# publish-completed-then-exited failure makes the second safe to infer. Add a
# class HERE, never by loosening the check; skills/release/references/release-contract.md points at these
# constants rather than restating them (rules/script-as-black-box.md).
readonly TIMEOUT_SIGNATURE_REGEX='publish timed out'

# After a client timeout the server can finish the upload, or the exact-version
# endpoint can catch up, many seconds later: nanoclaw-admin runs saw the version
# 3.5 s, about 15 s and 16 s after the timeout, and one created 17 s before it
# still read absent (#815). So a definite "absent" is reread on a doubling delay
# until the version appears or the budget runs out. Never republish.
readonly TIMEOUT_LANDING_FIRST_DELAY_SECONDS=2
readonly TIMEOUT_LANDING_MAX_DELAY_SECONDS=16
readonly TIMEOUT_LANDING_BUDGET_SECONDS=60

# Temp file for the captured publish output; script-global so the EXIT trap can
# clean it up after main() returns (a main-local would be out of scope and
# `set -u` would turn cleanup into an unbound-variable failure).
SP_LOG_FILE=""
SP_SOURCE_COMMIT=""

# EXIT-trap cleanup. `return 0` is load-bearing: an EXIT trap's final command
# status becomes the script's exit status, so a failing `rm` here would rewrite
# the publish's real exit code (rules/error-handling.md Shell Error Handling).
# `if ! rm` rather than a bare `rm`: under `set -e` a failing rm would abort the
# handler before `return 0`; an `if` condition suspends `set -e`.
cleanup_sp_log() {
  if [[ -n "${SP_LOG_FILE:-}" ]]; then
    if ! rm -f "$SP_LOG_FILE"; then
      echo "smart-publish.sh: warning: could not remove temp file ${SP_LOG_FILE} — remove it by hand" >&2
    fi
    SP_LOG_FILE=""
  fi
  return 0
}

# Emit the one-line JSON result. python3 (not printf/jq) handles escaping and
# the null version, matching commit-stamp.sh (rules/script-authoring — shipped
# scripts produce JSON via python3, never an undocumented jq dependency).
#   $1 outcome  $2 exit_code  $3 version("" -> null)  $4 credit_signature
#   $5 first_publish  $6 landed_after_error  $7 terminal_line("" -> null)
#   $8 publish_exit_code — the PUBLISH COMMAND's own exit, which is NOT $2 on
#      the landed-after-error path (this script exits 0 there). A caller that
#      reports the failure needs the real one, or it prints "the publish
#      command exited 0" next to a warning about that command failing.
emit_json() {
  python3 -c '
import json, sys
outcome, exit_code, version, credit_sig, first, landed, terminal, pub_exit = sys.argv[1:9]
print(json.dumps({
    "outcome": outcome,
    "exit_code": int(exit_code),
    "version": (None if version == "" else version),
    "credit_signature": credit_sig == "true",
    "first_publish": first == "true",
    "landed_after_error": landed == "true",
    "terminal_line": (None if terminal == "" else terminal),
    "publish_exit_code": int(pub_exit),
    "source_commit": sys.argv[9] or None,
}))' "$1" "$2" "$3" "$4" "$5" "$6" "${7:-}" "${8:-0}" "$SP_SOURCE_COMMIT"
}

# Read a top-level string field from the plugin manifest with python3 (no jq
# dependency). Prints the value (empty if absent); returns non-zero only when
# the file is unreadable or not JSON — the caller decides what an empty field
# means.
manifest_field() {
  local manifest="$1" field="$2"
  python3 -c '
import json, sys
with open(sys.argv[1]) as f:
    d = json.load(f)
v = d.get(sys.argv[2])
print(v if isinstance(v, str) else "")' "$manifest" "$field"
}

# Compute the auto-bump target version, REGISTRY-aware. tessl `--bump patch`
# bumps from the (possibly stale) MANIFEST and fails with "already exists" once
# a credit-outage run skips the commit-back and the manifest falls behind the
# registry; computing from the registry never collides. Rules:
#   - registry empty (never published) -> the manifest version (first publish)
#   - manifest strictly ahead of registry (a human minor/major bump) -> manifest
#   - otherwise -> registry latest + one patch (always a free version)
# Prints the target; exits 3 if a present registry version is not numeric
# MAJOR.MINOR.PATCH (a tool/shape failure the caller reds).
compute_target_version() {
  local reg="$1" man="$2"
  python3 -c '
import sys
reg, man = sys.argv[1], sys.argv[2]
def parse(v):
    p = v.split(".")
    return tuple(int(x) for x in p) if len(p) == 3 and all(x.isdigit() for x in p) else None
if not reg:
    print(man); sys.exit(0)                 # first publish: manifest as-is
rp = parse(reg)
if rp is None:
    sys.exit(3)                             # registry version unparseable
mp = parse(man)
if mp is not None and mp > rp:
    print(man)                              # human bumped the manifest ahead
else:
    print(f"{rp[0]}.{rp[1]}.{rp[2] + 1}")   # registry latest + one patch
' "$reg" "$man"
}

# Write a version into the manifest, preserving all other formatting — a
# targeted swap of the `"version": "<current>"` value, not a json.dump rewrite
# (which would reflow the file and noise up the commit-back diff). Also handles
# agent-plugin.yaml's top-level numeric scalar without a YAML dependency.
# Exits 4 if JSON has no version, 5 if the value cannot be uniquely located.
write_manifest_version() {
  local manifest="$1" target="$2"
  python3 -c '
import json, re, sys
m, target = sys.argv[1], sys.argv[2]
text = open(m).read()
if m.endswith(".yaml"):
    # ACR manifests use one top-level numeric version scalar. Preserve quotes,
    # comments and every other byte; reject unsupported/ambiguous versions.
    pat = re.compile(r"^(version:[ \t]*)([\"\x27]?)[0-9]+\.[0-9]+\.[0-9]+(\2[ \t]*(?:#.*)?)$", re.MULTILINE)
    new, n = pat.subn(lambda match: match[1] + match[2] + target + match[3], text)
else:
    cur = json.loads(text).get("version")
    if cur is None:
        sys.exit(4)
    pat = re.compile(r"(\"version\"\s*:\s*\")" + re.escape(cur) + r"(\")")
    new, n = pat.subn(lambda match: match[1] + target + match[2], text, count=1)
if n != 1:
    sys.exit(5)
open(m, "w").write(new)
' "$manifest" "$target"
}

# Commit the resolved version back to the manifest and push it directly to the
# protected branch — the auto-bump half of tesslio/patch-version-publish.
# Pushes HEAD:<ref-name> (not a bare `git push`, which fails on the detached
# HEAD actions/checkout leaves). Returns non-zero when the push is REJECTED so
# the caller reds the run: a blocked bump-push is a post-publish failure and
# stays red (rules/ci-safety.md). Recover through the publication contract;
# re-bumping through a PR would loop the publish on merge.
commit_back() {
  local manifest="$1" name="$2" version="$3" ref_name="$4" ref_type="$5"
  shift 5
  local -a paths=("$manifest" "$@")

  if [[ "$ref_type" != "branch" ]]; then
    echo "smart-publish: ref-type='${ref_type}' is not a branch — skipping the manifest bump-push (the publish itself succeeded)." >&2
    return 0
  fi

  # Explicitly propagate failures: callers use `if ! commit_back`, which
  # suspends errexit throughout this function.
  git config user.name "github-actions[bot]" || return 1
  git config user.email "github-actions[bot]@users.noreply.github.com" || return 1
  git add -- "${paths[@]}" || return 1
  local diff_rc=0
  git diff --cached --quiet -- "${paths[@]}" || diff_rc=$?
  if (( diff_rc == 0 )); then
    echo "smart-publish: manifest already at ${version}, nothing to commit back." >&2
    SP_SOURCE_COMMIT="$(git rev-parse HEAD)" || return 1
    return 0
  elif (( diff_rc != 1 )); then
    echo 'error: cannot inspect release bookkeeping; repair the Git index before retrying.' >&2
    return 1
  fi

  # The caller's publish trigger prevents bookkeeping loops without skipping
  # tests. Pathspec-scoped so unrelated staged files stay out of the commit.
  git commit -m "Bump ${name} to ${version}" -- "${paths[@]}" >&2 || return 1

  local stamp
  stamp="$(git rev-parse HEAD)" || return 1
  # Keep the exact candidate in the run log if cancellation interrupts the receipt.
  echo "smart-publish: pushing bookkeeping commit ${stamp} to ${ref_name}." >&2
  if ! git push origin "HEAD:${ref_name}" >&2; then
    # The server may have accepted the update before the client lost its reply.
    if git fetch --no-tags origin "refs/heads/${ref_name}" >&2 && git merge-base --is-ancestor "$stamp" FETCH_HEAD; then
      SP_SOURCE_COMMIT="$stamp"
      echo "smart-publish: verified bookkeeping commit ${stamp} on ${ref_name} after the push error." >&2
    fi
    echo "error: git push reported failure for the ${name}@${version} bookkeeping commit. Check ${stamp} against the remote ${ref_name} history before retrying publication." >&2
    return 1
  fi
  SP_SOURCE_COMMIT="$stamp"
  echo "smart-publish: pushed the manifest bump to ${version} on ${ref_name}." >&2
  return 0
}

# Ask the registry whether <version> is published for the current
# workspace/plugin. Prints "true", "false", or "unknown" — never fails the
# caller, because every use of it must fail CLOSED on "unknown" rather than
# abort. Callers read "unknown" as "not landed".
version_exists() { # <workspace> <plugin> <version> <context-for-diagnostics>
  local ws="$1" slug="$2" version="$3" ctx="$4" json="" rc=0
  json="$(bash "${_sp_dir}/registry-has-version.sh" "$ws" "$slug" "$version")" || rc=$?
  if [[ $rc -ne 0 ]]; then
    echo "smart-publish: warning: ${ctx}: could not determine whether ${ws}/${slug}@${version} is on the registry (registry-has-version.sh exit ${rc}) — treating the answer as unknown. Re-check by hand with 'bash skills/release/registry-has-version.sh ${ws} ${slug} ${version}'." >&2
    printf 'unknown'
    return 0
  fi
  # registry-has-version.sh guarantees a well-formed {"exists":bool} on exit 0.
  # Anything else is "unknown" — including JSON that PARSES but carries no
  # explicit boolean. Reading such a payload as "false" would be fail-OPEN on
  # the pre-publish probe below: "false" there asserts the version was absent
  # beforehand, which is the precondition that ENABLES the landed-after-error
  # tolerance. Only an explicit true or false is an answer
  # (rules/error-handling.md — a tool failure is not a result).
  local parsed="" parse_rc=0
  parsed="$(printf '%s' "$json" | python3 -c 'import json,sys;v=json.load(sys.stdin).get("exists");print("true" if v is True else "false" if v is False else "unknown")')" || parse_rc=$?
  if [[ $parse_rc -ne 0 ]]; then
    echo "smart-publish: warning: ${ctx}: registry-has-version.sh returned unparseable JSON (${json}) — treating the answer as unknown." >&2
    printf 'unknown'
    return 0
  fi
  printf '%s' "$parsed"
}

main() {
  if [[ $# -lt 4 || $# -gt 7 ]]; then
    echo "usage: $0 <mode> <plugin-path> <ref-name> <ref-type> [<skip-evals>] [<stamp-changelog>] [<sync-acr-manifest>]" >&2
    exit 2
  fi
  local mode="$1" path="$2" ref_name="$3" ref_type="$4" skip_evals="${5:-false}"
  local stamp_changelog="${6:-false}" sync_acr_manifest="${7-true}"

  case "$mode" in
    auto-bump|as-is|prepare) ;;
    *) echo "error: mode must be 'auto-bump', 'prepare' or 'as-is', got '${mode}'" >&2; exit 2 ;;
  esac
  case "$skip_evals" in
    true|false) ;;
    *) echo "error: skip-evals must be 'true' or 'false', got '${skip_evals}'" >&2; exit 2 ;;
  esac
  case "$stamp_changelog" in
    true|false) ;;
    *) echo "error: stamp-changelog must be 'true' or 'false', got '${stamp_changelog}'" >&2; exit 2 ;;
  esac
  case "$sync_acr_manifest" in
    true|false) ;;
    *) echo "error: sync-acr-manifest must be 'true' or 'false', got '${sync_acr_manifest}'" >&2; exit 2 ;;
  esac
  if [[ "$mode" == "prepare" && ( "$ref_type" != "branch" || "$ref_name" != "main" || ! -f "$path/agent-plugin.yaml" || "$sync_acr_manifest" != "true" ) ]]; then
    echo 'error: prepare requires main and both synchronized release manifests.' >&2
    exit 2
  fi
  if [[ "$stamp_changelog" == "true" && ( "$mode" == "as-is" || "$ref_type" != "branch" ) ]]; then
    echo 'error: combined CHANGELOG stamp requires auto-bump on a branch or prepare on main; use the standalone stamp action otherwise.' >&2
    exit 2
  fi

  command -v tessl >/dev/null 2>&1 \
    || { echo "error: tessl CLI not found on PATH — install it ('npm i -g @tessl/cli') or add it to PATH, then re-run" >&2; exit 2; }
  command -v python3 >/dev/null 2>&1 \
    || { echo "error: python3 not found on PATH — required to emit the JSON result; install Python 3 and re-run" >&2; exit 2; }

  # Auto-detect the manifest under the plugin path (plugin.json authoritative,
  # tile.json legacy) — same precedence as tesslio/patch-version-publish and
  # the publish-landed-gate action.
  local manifest
  if [[ -f "${path}/.tessl-plugin/plugin.json" ]]; then
    manifest="${path}/.tessl-plugin/plugin.json"
  elif [[ -f "${path}/tile.json" ]]; then
    manifest="${path}/tile.json"
  else
    echo "error: no plugin manifest under '${path}' (expected .tessl-plugin/plugin.json or tile.json) — pass the plugin directory as <plugin-path>" >&2
    exit 1
  fi

  local name manifest_version workspace plugin_slug
  name="$(manifest_field "$manifest" name)" \
    || { echo "error: cannot read '${manifest}' as JSON — fix the manifest and re-run" >&2; exit 1; }
  manifest_version="$(manifest_field "$manifest" version)"
  if [[ -z "$name" || "$name" != */* ]]; then
    echo "error: '${manifest}' name is '${name}', expected '<workspace>/<plugin>'" >&2
    exit 1
  fi
  if [[ -z "$manifest_version" ]]; then
    echo "error: '${manifest}' is missing a .version field" >&2
    exit 1
  fi
  workspace="${name%%/*}"
  plugin_slug="${name#*/}"

  # The version this run is trying to put on the registry — the manifest version
  # in as-is mode, the computed target in auto-bump (assigned below). The
  # landed-after-error check asks the registry for exactly this.
  local intended_version="$manifest_version"

  # Choose the version + publish invocation. Both modes publish the manifest
  # version VERBATIM (`tessl plugin publish <path>`); the difference is what the
  # manifest holds:
  #   as-is     -> the pre-computed manifest version untouched (fifty-tabs-style;
  #                no bump, no commit-back).
  #   auto-bump -> the REGISTRY-aware next version, computed here and written into
  #                the manifest before publishing. NOT tessl `--bump patch`,
  #                which bumps from the manifest and collides once a credit-outage
  #                run skips the commit-back and the manifest falls behind.
  #                registry-version.sh reads the authoritative versions API
  #                (immediate) and doubles as the first-publish / tool-failure
  #                discriminator: {"version":null} = never published (first
  #                publish, target = manifest); exit 2/3 (including logged-out
  #                404) = pre-publish failure, mapped to failure JSON / exit 1.
  local -a pub_args
  # Bash 3.2 with nounset needs a guarded expansion when there are no extra paths.
  local -a bookkeeping=()
  local first_publish=false
  if [[ "$mode" != "as-is" ]]; then
    local reg_json reg="" rc_reg=0
    if [[ "$mode" == "prepare" ]]; then
      # Every prepared version, even one whose publishers both failed, belongs
      # to its original SHA. Preserve explicit minor/major version intent.
      local reservations tags
      reservations="$(git log --first-parent --author='^github-actions\[bot\] <github-actions\[bot\]@users\.noreply\.github\.com>$' --format=%s HEAD)"
      tags="$(git tag --list 'v*')"
      reg="$({
        printf '%s\n' "${PREPARE_TESSL_BASELINE?capture the existing Tessl release before preparing a dual release}"
        awk -v name="$name" 'NF == 4 && $1 == "Bump" && $2 == name && $3 == "to" {print $4}' <<< "$reservations"
        awk '{print substr($0, 2)}' <<< "$tags"
      } | awk '/^[0-9]+\.[0-9]+\.[0-9]+$/' | sort -V | tail -n 1)"
    else
      reg_json="$(bash "${_sp_dir}/registry-version.sh" "$workspace" "$plugin_slug")" || rc_reg=$?
      if [[ $rc_reg -ne 0 ]]; then
        echo "error: could not read the registry latest for '${name}' (registry-version.sh exit ${rc_reg}) — a pre-publish auth/network failure; nothing was published. Fix the cause and re-run." >&2
        emit_json failure 1 "" false false false "" 0
        exit 1
      fi
      # registry-version.sh guarantees a well-formed {"version":...} on exit 0, so
      # this parse should never fail; handle it explicitly anyway (fail CLOSED with
      # a diagnosed JSON result, like the two neighbouring pre-publish failures)
      # rather than leaning on set -e to abort with no result — a bad parse must
      # never fall through to an empty reg and a wrong first-publish.
      reg="$(printf '%s' "$reg_json" | python3 -c 'import json,sys;v=json.load(sys.stdin).get("version");print(v if v else "")')" || {
        echo "error: registry-version.sh returned unparseable JSON for '${name}' (${reg_json}) — a pre-publish tool failure; nothing was published. Inspect the registry read and re-run." >&2
        emit_json failure 1 "" false false false "" 0
        exit 1
      }
    fi
    [[ -z "$reg" ]] && first_publish=true
    local target rc_t=0
    target="$(compute_target_version "$reg" "$manifest_version")" || rc_t=$?
    if [[ $rc_t -ne 0 ]]; then
      echo "error: could not compute the next version for '${name}' (registry='${reg:-<none>}', manifest='${manifest_version}') — the registry latest is not numeric MAJOR.MINOR.PATCH. Nothing was published; inspect the registry." >&2
      emit_json failure 1 "" false false false "" 0
      exit 1
    fi
    intended_version="$target"
    echo "smart-publish: auto-bump target ${target} (registry=${reg:-<none>}, manifest=${manifest_version})." >&2
    if ! write_manifest_version "$manifest" "$target"; then
      echo "error: could not write version ${target} into '${manifest}' — nothing was published." >&2
      emit_json failure 1 "" false false false "" 0
      exit 1
    fi
    if [[ "$sync_acr_manifest" == "true" && -f "${path}/agent-plugin.yaml" ]]; then
      if ! write_manifest_version "${path}/agent-plugin.yaml" "$target"; then
        echo "error: cannot update '${path}/agent-plugin.yaml' to ${target}; repair its top-level numeric version before publishing. Nothing was published." >&2
        emit_json failure 1 "" false false false "" 0
        exit 1
      fi
      bookkeeping+=("${path}/agent-plugin.yaml")
    fi
    if [[ "$stamp_changelog" == "true" ]]; then
      local -a stamp_args=(--manifest "${manifest#"$path"/}")
      if [[ -n "$reg" ]]; then stamp_args+=(--latest "$reg"); fi
      if ! (cd "$path" && python3 "${_sp_dir}/stamp-changelog.py" "${stamp_args[@]}") >&2; then
        echo 'error: cannot stamp CHANGELOG.md; repair the stamp failure before publishing. Nothing was published.' >&2
        emit_json failure 1 "" false false false "" 0
        exit 1
      fi
      bookkeeping+=("${path}/CHANGELOG.md")
    fi
  fi
  if [[ "$mode" == "prepare" ]]; then
    if ! commit_back "$manifest" "$name" "$intended_version" "$ref_name" "$ref_type" "${bookkeeping[@]}"; then
      echo 'error: release preparation failed before either publisher started.' >&2
      emit_json failure 1 "$intended_version" false "$first_publish" false "" 0
      exit 1
    fi
    emit_json success 0 "$intended_version" false "$first_publish" false "" 0
    return 0
  fi
  pub_args=(plugin publish)
  if [[ "$skip_evals" == "true" ]]; then
    pub_args+=(--skip-evals)
  fi
  pub_args+=("$path")

  trap cleanup_sp_log EXIT
  SP_LOG_FILE="$(mktemp "${TMPDIR:-/tmp}/smart-publish.XXXXXX")" \
    || { echo "error: mktemp failed — cannot capture the publish output without a writable TMPDIR" >&2; exit 2; }

  # Run the publish, CAPTURING combined stdout+stderr while still streaming it
  # to the CI log. `set +e`/`rc=$?`/`set -e` is the sanctioned explicit
  # exit-code capture (rules/error-handling.md) — a bare pipeline under `set -e`
  # would abort before we read the publish's real code, and the whole point is
  # to keep going past a non-zero exit to inspect it.
  # Pre-publish existence probe. The landed-after-error tolerance below rests on
  # "the exact version is on the registry AFTER a failed publish" — which only
  # means THIS run put it there if it was ABSENT beforehand. Without this probe
  # two cases would wrongly read as landed: an as-is republish of an
  # already-published version, and two concurrent merges computing the same
  # auto-bump target where the loser fails with "already exists". Both would
  # green a run that published nothing. "unknown" fails closed — the tolerance
  # is simply unavailable for that run, which reds rather than over-greens.
  local pre_existed
  pre_existed="$(version_exists "$workspace" "$plugin_slug" "$intended_version" "pre-publish probe")"
  if [[ "$pre_existed" == "true" ]]; then
    echo "smart-publish: warning: ${name}@${intended_version} is ALREADY on the registry before this publish — a post-failure sighting of it cannot prove this run landed anything, so the landed-after-error tolerance is off for this run." >&2
  fi

  echo "smart-publish: running 'tessl ${pub_args[*]}' (mode=${mode}) …" >&2
  local rc=0
  set +e
  tessl "${pub_args[@]}" >"$SP_LOG_FILE" 2>&1
  rc=$?
  set -e
  cat "$SP_LOG_FILE" >&2

  # Credit signature ONLY on a non-zero exit, and bound to the TERMINAL FAILURE
  # line. tessl prints its out-of-credits error then a benign trailing
  # `→ https://tessl.io/pricing` link, so the terminal line is found by peeling
  # ONLY that EXACT pricing continuation (and trailing blanks) off the end — no
  # other URL is stripped, so an unrelated URL-only terminal failure stays
  # substantive and keeps the run RED. A DIFFERENT failure after the credit
  # mention (its own error text) is likewise the terminal line -> red. An empty
  # result fails closed (no signature); a python scan error warns to stderr and
  # also fails closed (rules/error-handling.md — a best-effort failure that
  # continues emits a warning, never nothing). python3 (already a dependency)
  # does the trailing-only strip precisely.
  # terminal_class: which known post-publish failure this exit was, if any.
  # "other" covers every unrecognized failure and is NEVER tolerated below.
  local credit_signature=false terminal_line="" terminal_class=other
  if [[ $rc -ne 0 ]]; then
    local last_line="" scan_rc=0
    last_line="$(python3 -c '
import re, sys
# Benign TRAILING continuation only: a blank line, or the EXACT tessl pricing
# link (optionally arrow-prefixed). Nothing else is stripped.
benign = re.compile(r"^\s*$|^\s*(?:" + "→" + r"\s*)?" + re.escape("https://tessl.io/pricing") + r"\s*$")
lines = sys.stdin.read().splitlines()
while lines and benign.match(lines[-1]):
    lines.pop()
sys.stdout.write(lines[-1] if lines else "")
' < "$SP_LOG_FILE")" || scan_rc=$?
    if [[ $scan_rc -ne 0 ]]; then
      echo "smart-publish: warning: terminal-line scan failed (python3 exit ${scan_rc}) — the run stays RED (no credit signature); inspect the publish step's captured output in the run log by hand before retrying." >&2
      last_line=""
    fi
    terminal_line="$last_line"
    if [[ -n "$last_line" ]]; then
      # Distinguish grep no-match (exit 1 = no signature, the run stays red)
      # from a grep TOOL failure (exit >1) — the latter warns and also fails
      # closed, never a silent "no signature" (rules/error-handling.md Shell
      # Error Handling: an expected non-result is not a tool failure).
      local match_rc=0
      grep -qiE "$CREDIT_SIGNATURE_REGEX" <<< "$last_line" || match_rc=$?
      if [[ $match_rc -eq 0 ]]; then
        credit_signature=true
        terminal_class=credit
      elif [[ $match_rc -ne 1 ]]; then
        echo "smart-publish: warning: credit-signature match failed (grep exit ${match_rc}) — the run stays RED (no credit signature); inspect the publish step's captured output in the run log by hand before retrying." >&2
      fi
      if [[ "$terminal_class" == "other" ]]; then
        local timeout_rc=0
        grep -qiE "$TIMEOUT_SIGNATURE_REGEX" <<< "$last_line" || timeout_rc=$?
        if [[ $timeout_rc -eq 0 ]]; then
          terminal_class='timeout'
        elif [[ $timeout_rc -ne 1 ]]; then
          echo "smart-publish: warning: timeout-signature match failed (grep exit ${timeout_rc}) — the run stays RED; inspect the publish step's captured output in the run log by hand before retrying." >&2
        fi
      fi
    fi
  fi
  cleanup_sp_log

  if [[ $rc -ne 0 ]]; then
    # Did it land anyway? Ask the registry for the EXACT version this run tried
    # to publish. A CLI that exits non-zero after a completed server-side upload
    # (an out-of-credits billing exit, a ~20s publish timeout) is indistinguish-
    # able from a real failure by exit code alone, and "the registry advanced"
    # cannot tell either — an interleaved publish advances it too. The exact
    # version can. An INDETERMINATE read is NOT a landing (fail closed).
    local landed=false
    if [[ "$terminal_class" == "other" ]]; then
      # An unrecognized failure. The version appearing afterwards would not mean
      # THIS run published it (a concurrent publisher can take the same number),
      # so the reconciliation is not attempted at all.
      echo "smart-publish: publish exited ${rc} on an unrecognized failure — the landed-after-error tolerance covers only the signature constants at the top of this script, so the run stays RED. Failing line: ${terminal_line:-<none captured>}" >&2
    elif [[ "$pre_existed" == "false" ]]; then
      local observed
      observed="$(version_exists "$workspace" "$plugin_slug" "$intended_version" "landed check")"
      if [[ "$terminal_class" == "timeout" && "$observed" == "false" ]]; then
        echo "smart-publish: timeout readback has not found ${name}@${intended_version}; rereading the exact version for up to ${TIMEOUT_LANDING_BUDGET_SECONDS}s while the server completes." >&2
        local waited=0 delay="$TIMEOUT_LANDING_FIRST_DELAY_SECONDS"
        # Only a definite "false" keeps polling: an "unknown" read fails closed
        # at once, the same as before the poll existed.
        while [[ "$observed" == "false" ]] && (( waited < TIMEOUT_LANDING_BUDGET_SECONDS )); do
          if (( delay > TIMEOUT_LANDING_BUDGET_SECONDS - waited )); then
            delay=$(( TIMEOUT_LANDING_BUDGET_SECONDS - waited ))
          fi
          sleep "$delay"
          waited=$(( waited + delay ))
          observed="$(version_exists "$workspace" "$plugin_slug" "$intended_version" "timeout reread")"
          delay=$(( delay * 2 ))
          if (( delay > TIMEOUT_LANDING_MAX_DELAY_SECONDS )); then
            delay="$TIMEOUT_LANDING_MAX_DELAY_SECONDS"
          fi
        done
      fi
      if [[ "$observed" == "true" ]]; then
        landed=true
      fi
    else
      echo "smart-publish: the landed-after-error check is unavailable (the pre-publish probe answered '${pre_existed}' for ${name}@${intended_version}) — staying RED." >&2
    fi

    if [[ "$landed" == "true" ]]; then
      echo "smart-publish: publish exited ${rc} (${terminal_class}), but ${name}@${intended_version} IS on the registry — the artifact LANDED and the exit is post-publish. Failing line: ${terminal_line:-<none captured>}" >&2
      # The manifest bump-push runs on this path too — skipping it is what left
      # the manifest behind the registry after every tolerated failure, drift
      # that only a later successful publish cleaned up.
      if [[ "$mode" == "auto-bump" ]]; then
        if ! commit_back "$manifest" "$name" "$intended_version" "$ref_name" "$ref_type" ${bookkeeping[@]+"${bookkeeping[@]}"}; then
          # Landed, but the bump-push was rejected — a post-publish failure that
          # stays RED, deliberately outside this tolerance. Clear the credit
          # signature so the downstream confirm gate cannot tolerate this
          # bookkeeping failure as the earlier billing exit.
          emit_json failure 1 "$intended_version" false "$first_publish" true "$terminal_line" "$rc"
          exit 1
        fi
      fi
      emit_json success 0 "$intended_version" "$credit_signature" "$first_publish" true "$terminal_line" "$rc"
      exit 0
    fi

    echo "smart-publish: publish exited ${rc} and ${name}@${intended_version} has no confirmed landing (credit_signature=${credit_signature}). The confirm gate stays red; inspect the exact version before another publish." >&2
    emit_json failure "$rc" "" "$credit_signature" "$first_publish" false "$terminal_line" "$rc"
    exit "$rc"
  fi

  # Success. The manifest on disk already holds the published version — auto-bump
  # wrote the target into it before publishing, as-is never touched it (neither
  # path passes `--bump`, so tessl does not rewrite it); read it back for the
  # result and the bump commit.
  local published_version
  published_version="$(manifest_field "$manifest" version)"
  echo "smart-publish: published ${name}@${published_version}." >&2

  if [[ "$mode" == "auto-bump" ]]; then
    if ! commit_back "$manifest" "$name" "$published_version" "$ref_name" "$ref_type" ${bookkeeping[@]+"${bookkeeping[@]}"}; then
      # The artifact published, but the manifest bump-push was rejected — a
      # post-publish failure that stays red (the confirm gate sees advanced +
      # failure + no credit signature -> non-credit post-publish failure).
      emit_json failure 1 "$published_version" false "$first_publish" false "" 0
      exit 1
    fi
  fi

  emit_json success 0 "$published_version" false "$first_publish" false "" 0
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
