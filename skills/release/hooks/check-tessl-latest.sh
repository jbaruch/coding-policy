#!/usr/bin/env bash
# Renew tessl.json dependencies at session start and report what changed.
#
# A SessionStart hook with two jobs, both driven by one `tessl update --yes`
# run (best-effort) every session in which the manifest exists, whatever it
# declares:
#
#   1. Renewal mechanism for third-party pins (rules/dependency-management.md
#      Pinning). `tessl update --yes` rewrites any pin the registry has passed.
#      The hook reports each third-party pin it changed and, when the manifest
#      file was rewritten, says the diff needs its own commit. A repo with no
#      jbaruch/* tessl dependency (coding-policy moved to agents.yaml) still
#      gets the run.
#   2. Deterministic enforcement for the Runtime-Managed Manifest Carve-Out:
#      jbaruch/*-owned deps use the floating "latest" specifier. The hook
#      reports every jbaruch/* dependency's version transition and flags a
#      jbaruch/* dependency pinned instead of `latest`.
#
# The status text begins with the "Session-start status — " marker so the agent
# can summarize actionable findings (rules/hook-action-reporting.md).
#
# Design choices, shared with the other SessionStart hooks:
#   - It DOES something (updates + reads resolved state), it does not re-state a rule.
#   - SessionStart fires once per session, not per turn — no per-turn tax.
#   - Informative only. Never blocks (always exits 0), never exits 2.
#   - No throttle state: running `tessl update` is the point, so it runs every session.
#
# Contract:
#   stdin : consensus SessionStart JSON — not read.
#   stdout: one JSON object {"additionalContext": "<status>"} whose text begins
#           with "Session-start status — versions: ", or nothing. Segments:
#             - every jbaruch/* dependency, in its latest/updated/installed/
#               install-pending/version-unknown state;
#             - each third-party dependency whose manifest specifier the update
#               changed: "<name> <old> → <new> (pin renewed)".
#           Trailing NOTE lines flag jbaruch/* pins and a rewritten manifest
#           (`git diff -- <manifest>`, committed on its own).
#           Silent: no manifest, or no jbaruch/* dependency with a successful
#           update that left the manifest byte-identical.
#           An unparseable manifest, or a missing jq, still runs the update and
#           emits a versions: unavailable status naming the update's outcome.
#   exit  : always 0. A best-effort failure that still leaves something to
#           report — a failed `tessl update`, a missing jq, an unreadable
#           resolved-state file, a manifest unreadable after the update —
#           warns to stderr AND emits the status, which names the degradation
#           (rules/error-handling.md Shell Error Handling).
#   env   : TESSL_LATEST_MANIFEST (manifest path, default tessl.json),
#           TESSL_STATE_DIR (resolved-state dir, default .tessl).
set -euo pipefail

warn() { printf 'check-tessl-latest: %s\n' "$1" >&2; }

# Print a jbaruch/* dependency's installed version from its resolved-state
# tessl-package.json, or nothing when it cannot be determined. An absent file is
# an expected non-result (the dep is not yet resolved into .tessl/ — reported as
# install-pending). An existing but unreadable or unparseable file is a tool
# failure: warn, never swallow it as an absent-file non-result
# (rules/error-handling.md — distinguish a non-result from a tool failure).
#
# The exit status separates the two empty-output cases so the caller can label
# them differently: 0 = read it, or the dep is simply not resolved yet;
# 3 = the file is there and broken. Both print nothing, and a status line
# reading "(install pending)" for a broken file would report a tool failure as
# a routine not-installed-yet state.
installed_version() { # <state-dir> <dep-name>
  local pkg="$1/plugins/$2/tessl-package.json" v
  [[ -e "$pkg" ]] || return 0
  if [[ ! -r "$pkg" ]]; then
    warn "resolved-state file ${pkg} is unreadable — check permissions on the .tessl/ tree"
    return 3
  fi
  if ! v="$(jq -r '.version // empty' "$pkg" 2>/dev/null)"; then
    warn "could not parse ${pkg} — check it is valid JSON"
    return 3
  fi
  printf '%s' "$v"
}

# Print every manifest dependency as "<name>\t<specifier>", sorted by name.
# Fails when the manifest is missing or not valid JSON.
manifest_deps() { # <manifest>
  jq -r '
    (.dependencies // {} | to_entries | sort_by(.key)[])
    | "\(.key)\t\(.value.version // "")"' "$1" 2>/dev/null
}

# Print the manifest's checksum, or fail when it cannot be read.
manifest_sum() { # <manifest>
  cksum < "$1" 2>/dev/null
}

# Run `tessl update --yes` best-effort, setting the caller's update_failed and
# update_reason. A missing CLI or a non-zero exit never aborts the hook — it
# degrades the status to "update failed".
run_update() {
  # tessl's output can carry a credential-bearing registry URL or token, so it
  # is discarded and the status names the exit code and the command to rerun
  # (rules/no-secrets.md Logging).
  local rc=0
  if ! command -v tessl >/dev/null 2>&1; then
    update_failed=1
    update_reason="tessl not installed — install the Tessl CLI to enable auto-update"
  else
    tessl update --yes </dev/null >/dev/null 2>&1 || rc=$?
    if (( rc != 0 )); then
      update_failed=1
      update_reason="\`tessl update --yes\` exited ${rc}; run it in this repo to see why"
    fi
  fi
  if (( update_failed )); then
    warn "pins were not renewed: ${update_reason}"
  fi
  return 0
}

main() {
  local manifest="${TESSL_LATEST_MANIFEST:-tessl.json}"
  local state_dir="${TESSL_STATE_DIR:-.tessl}"

  # No tessl.json => not a tessl consumer; nothing to update. Silent no-op.
  [[ -f "$manifest" ]] || return 0
  local update_failed=0 update_reason=""

  # jq builds the JSON and reads the resolved state. Its absence is an expected
  # environment condition: the update still runs, and the status is a fixed
  # literal (no interpolation, so no escaping is needed).
  if ! command -v jq >/dev/null 2>&1; then
    warn "jq not found — cannot read tessl.json or the resolved state"
    run_update
    if (( update_failed )); then
      printf '%s\n' '{"additionalContext":"Session-start status — versions: unavailable — jq is not installed, cannot read tessl.json or the resolved state; tessl update --yes failed — run it to see why. Install jq so pin changes and the Runtime-Managed Manifest Carve-Out check (jbaruch/* deps must be \"latest\") can be reported."}'
    else
      printf '%s\n' '{"additionalContext":"Session-start status — versions: unavailable — jq is not installed, cannot read tessl.json or the resolved state; tessl update --yes ran. Install jq so pin changes and the Runtime-Managed Manifest Carve-Out check (jbaruch/* deps must be \"latest\") can be reported."}'
    fi
    return 0
  fi

  # A parse failure is surfaced, not swallowed as "no deps". The update still
  # runs: tessl reads its own manifest.
  local deps_raw status
  if ! deps_raw="$(manifest_deps "$manifest")"; then
    warn "could not parse ${manifest} — pin check unavailable. Check that the manifest is valid Tessl JSON."
    run_update
    status="Session-start status — versions: unavailable — could not parse ${manifest}. Managed pins could not be checked. Check that the manifest is valid Tessl JSON."
    if (( update_failed )); then status+=" Update failed: ${update_reason}"; fi
    jq -n --arg c "$status" '{additionalContext: $c}' \
      || warn "could not emit the versions status as JSON — skipping"
    return 0
  fi

  # Split into jbaruch/* deps (version-checked) and third-party deps
  # (renewal-reported). Both keep the manifest's sorted-by-name order.
  local -a names=() specs=() tp_names=() tp_specs=()
  local name spec
  while IFS=$'\t' read -r name spec; do
    [[ -n "$name" ]] || continue
    if [[ "$name" == jbaruch/* ]]; then
      names+=("$name"); specs+=("$spec")
    else
      tp_names+=("$name"); tp_specs+=("$spec")
    fi
  done <<< "$deps_raw"

  # Installed versions BEFORE the update. A broken state file (rc 3) reads the
  # same as an absent one here — it only changes the label of the CURRENT state.
  local -a before=() after=() after_broken=()
  local i rc
  for (( i = 0; i < ${#names[@]}; i++ )); do
    rc=0
    before[i]="$(installed_version "$state_dir" "${names[i]}")" || rc=$?
  done

  # The manifest checksum BEFORE the update, to detect a rewrite. jq just read
  # the file, so a failure here is unexpected: warn and skip rewrite detection.
  local sum_before="" sum_after=""
  sum_before="$(manifest_sum "$manifest")" \
    || warn "could not checksum ${manifest} — cannot tell whether the update rewrites it"

  local update_failed=0 update_reason=""
  run_update

  # Installed versions AFTER the update. Here rc 3 is retained: a state file that
  # exists but cannot be read leaves the version genuinely unknown, which the
  # status must not report as "install pending".
  for (( i = 0; i < ${#names[@]}; i++ )); do
    rc=0
    after[i]="$(installed_version "$state_dir" "${names[i]}")" || rc=$?
    if (( rc == 3 )); then after_broken[i]=1; else after_broken[i]=0; fi
  done

  # Did the update rewrite the manifest? Only a rewritten manifest can carry a
  # renewed pin, so the specifiers are re-read only then.
  local rewritten=0 reread_failed=0 deps_after=""
  if [[ -n "$sum_before" ]]; then
    if ! sum_after="$(manifest_sum "$manifest")"; then
      warn "could not read ${manifest} after tessl update — check it still exists and is readable"
      rewritten=1; reread_failed=1
    elif [[ "$sum_after" != "$sum_before" ]]; then
      rewritten=1
      if ! deps_after="$(manifest_deps "$manifest")"; then
        warn "could not parse ${manifest} after tessl update — check that it is still valid Tessl JSON"
        reread_failed=1
      fi
    fi
  fi

  # Third-party pins the update changed: "<name> <old> → <new> (pin renewed)".
  # A dependency the rewrite dropped reads "(removed)".
  local -a tp_segments=()
  local new found
  if (( rewritten && ! reread_failed )); then
    for (( i = 0; i < ${#tp_names[@]}; i++ )); do
      found=0; new=""
      while IFS=$'\t' read -r name spec; do
        if [[ "$name" == "${tp_names[i]}" ]]; then found=1; new="$spec"; break; fi
      done <<< "$deps_after"
      if (( ! found )); then
        tp_segments+=("${tp_names[i]} ${tp_specs[i]} → (removed)")
      elif [[ "$new" != "${tp_specs[i]}" ]]; then
        tp_segments+=("${tp_names[i]} ${tp_specs[i]} → ${new} (pin renewed)")
      fi
    done
  fi

  # A manifest without jbaruch/* deps that a successful update left untouched
  # has nothing to report.
  if (( ${#names[@]} == 0 && ${#tp_segments[@]} == 0 && ! update_failed && ! rewritten )); then
    return 0
  fi

  # Report order: jbaruch/coding-policy first, then the rest in manifest order.
  local -a order=()
  for (( i = 0; i < ${#names[@]}; i++ )); do
    if [[ "${names[i]}" == "jbaruch/coding-policy" ]]; then order+=("$i"); fi
  done
  for (( i = 0; i < ${#names[@]}; i++ )); do
    if [[ "${names[i]}" != "jbaruch/coding-policy" ]]; then order+=("$i"); fi
  done

  # One segment per jbaruch/* dep; collect any pins for the trailing NOTE.
  local -a segments=() pinned=()
  local idx b a seg
  for idx in ${order[@]+"${order[@]}"}; do
    b="${before[idx]}"; a="${after[idx]}"
    if (( after_broken[idx] )); then
      seg="${names[idx]} (version unknown — .tessl/ state file unreadable or invalid; check permissions and JSON validity, then re-run \`tessl install\`)"
    elif [[ -z "$a" ]]; then
      seg="${names[idx]} (install pending)"
    elif [[ "$b" == "$a" ]]; then
      # A failed update never verified freshness — do not claim "latest".
      if (( update_failed )); then
        seg="${names[idx]} ${a} (installed)"
      else
        seg="${names[idx]} ${a} (latest)"
      fi
    elif [[ -z "$b" ]]; then
      seg="${names[idx]} unknown → ${a} (updated)"
    else
      seg="${names[idx]} ${b} → ${a} (updated)"
    fi
    segments+=("$seg")
    if [[ "${specs[idx]}" != "latest" ]]; then pinned+=("${names[idx]}@${specs[idx]}"); fi
  done
  segments+=(${tp_segments[@]+"${tp_segments[@]}"})

  # With no segment, say what happened to the third-party pins.
  if (( ${#segments[@]} == 0 )); then
    if (( update_failed )); then
      segments+=("third-party pins not renewed")
    elif (( reread_failed )); then
      segments+=("third-party pin changes unknown")
    else
      segments+=("third-party pins unchanged")
    fi
  fi

  # Assemble the status line, marker first.
  status="Session-start status — versions: "
  local first=1
  for seg in "${segments[@]}"; do
    if (( first )); then status+="$seg"; first=0; else status+=", ${seg}"; fi
  done

  if (( update_failed )); then status+="; update failed: ${update_reason}"; fi

  if (( ${#pinned[@]} > 0 )); then
    local pins="" firstp=1 p
    for p in "${pinned[@]}"; do
      if (( firstp )); then pins+="$p"; firstp=0; else pins+=", ${p}"; fi
    done
    status+=$'\n'"NOTE: tessl.json pins jbaruch/* dependencies that should float to \`latest\` (Runtime-Managed Manifest Carve-Out, rules/dependency-management.md): ${pins}. Set them to \`\"version\": \"latest\"\` — the resolved state lives in the gitignored \`.tessl/\`, so a pin only re-introduces the auto-update churn."
  fi

  if (( rewritten )); then
    status+=$'\n'"NOTE: \`tessl update --yes\` rewrote ${manifest}. Review \`git diff -- ${manifest}\` and commit it on its own (rules/commit-conventions.md One Change Per Commit)."
    if (( reread_failed )); then
      status+=" It could not be re-read afterwards, so the renewed pins are not listed."
    fi
  fi

  jq -n --arg c "$status" '{additionalContext: $c}' \
    || warn "could not emit the versions status as JSON — skipping"
  return 0
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
