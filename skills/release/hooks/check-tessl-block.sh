#!/usr/bin/env bash
# Report a stale coding-policy Tessl block in this repository's .gitignore.
#
# `skills/onboard-repo/tessl-hygiene.sh` writes the block once, at onboarding,
# and nothing re-runs it, so repositories onboarded earlier never get its
# updates. This SessionStart hook asks that script's `--check` mode, which
# changes nothing, and reports a stale or malformed block with the command
# that refreshes it. It never edits .gitignore itself: that is a tracked file,
# and the main checkout's owner applies the refresh through a pull request.
#
# The status text begins with the "Session-start status — " marker so the agent
# can summarize actionable findings (rules/hook-action-reporting.md).
# Informative only: never blocks, always exits 0.
#
# Contract:
#   stdin : consensus SessionStart JSON — not read.
#   stdout: one JSON object {"additionalContext": "<status>"} when the block is
#           stale or malformed, or when the check could not run; nothing when
#           the block is current, absent (a repository never onboarded) or the
#           cwd is in no git repository.
#   exit  : 0 always.
set -euo pipefail

# The onboarding skill's script, beside this skill in either layout: a Tessl
# plugin (skills/onboard-repo) or an ACR native copy
# (acr__jbaruch__coding-policy__onboard-repo).
hygiene_script() {
  local src="${BASH_SOURCE[0]}" dir here skill
  case "$src" in */*) dir="${src%/*}" ;; *) dir=. ;; esac
  here="$(CDPATH='' cd -- "$dir/.." && pwd -P)" || return 1
  case "${here##*/}" in
    acr__jbaruch__coding-policy__release) skill="${here%/*}/acr__jbaruch__coding-policy__onboard-repo" ;;
    *) skill="${here%/*}/onboard-repo" ;;
  esac
  [[ -f "$skill/tessl-hygiene.sh" ]] || return 1
  printf '%s' "$skill/tessl-hygiene.sh"
}

# Print {"additionalContext": <text>} with python3, else jq; with neither,
# say it on stderr, the hook's only other channel.
emit() { # <status text>
  if command -v python3 >/dev/null 2>&1 \
    && python3 -c 'import json, sys; print(json.dumps({"additionalContext": sys.argv[1]}))' "$1"; then
    return 0
  fi
  if command -v jq >/dev/null 2>&1 && jq -n --arg c "$1" '{additionalContext: $c}'; then
    return 0
  fi
  printf 'check-tessl-block: %s (install python3 or jq to report this as session status)\n' "$1" >&2
}

main() {
  git rev-parse --show-toplevel >/dev/null 2>&1 || return 0
  local script out rc=0 err
  if ! script="$(hygiene_script)"; then
    emit "Session-start status — could not check the Tessl .gitignore block: tessl-hygiene.sh is not installed beside the release skill; reinstall coding-policy."
    return 0
  fi
  if ! err="$(mktemp "${TMPDIR:-/tmp}/check-tessl-block.XXXXXX" 2>/dev/null)"; then
    emit "Session-start status — could not check the Tessl .gitignore block: no temporary file under ${TMPDIR:-/tmp}; free space or fix its permissions."
    return 0
  fi
  out="$(bash "$script" --check 2>"$err")" || rc=$?
  local why quoted; why="$(tr '\n' ' ' < "$err")"
  quoted="$(printf '%q' "$script")"
  rm -f "$err" || printf 'check-tessl-block: could not remove %s\n' "$err" >&2
  if (( rc != 0 )); then
    emit "Session-start status — could not check the Tessl .gitignore block (exit ${rc}): ${why}"
    return 0
  fi
  case "$out" in
    *'"stale"'*)
      emit "Session-start status — this repository's Tessl .gitignore block is older than coding-policy's. Refresh it with \`bash ${quoted}\` in a branch and commit .gitignore through a pull request." ;;
    *'"malformed"'*)
      emit "Session-start status — this repository's Tessl .gitignore block is malformed: ${why}Fix it, then refresh with \`bash ${quoted}\` through a pull request." ;;
  esac
  return 0
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
