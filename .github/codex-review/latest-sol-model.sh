#!/usr/bin/env bash
# Print the newest Sol model Codex offers this account.
#
# Usage: latest-sol-model.sh   (reads CODEX_HOME's login; run it without GH tokens)
# Out:   the model slug as a JSON string on stdout, such as "gpt-6.2-sol".
# Exit:  0; 1 when the catalog is unreadable or lists no Sol model.
# If Codex cannot refresh its catalog it answers from the one built into the
# CLI, which still lists retired models; the highest version is the safe pick.

set -euo pipefail

main() {
  local catalog model
  # Codex's own stderr is withheld: it may quote the credential in public logs.
  if ! catalog=$(codex debug models 2>/dev/null); then
    echo "error: 'codex debug models' failed; check the Codex CLI install and the CODEX_AUTH_JSON login, then rerun" >&2
    exit 1
  fi
  if ! model=$(jq -c '[.models[] | select(.visibility == "list") | .slug
      | select(test("^gpt-[0-9]+(\\.[0-9]+)*-sol$"))]
      | max_by(ltrimstr("gpt-") | rtrimstr("-sol") | split(".") | map(tonumber))' <<<"$catalog" 2>/dev/null) || [[ -z "$model" ]]; then
    echo "error: could not read the Codex catalog as JSON; check that jq is installed and that 'codex debug models' still prints a models list" >&2
    exit 1
  fi
  if [[ "$model" == null ]]; then
    echo "error: the Codex catalog lists no gpt-<version>-sol model; run 'codex debug models' to see the current lines and update this selection" >&2
    exit 1
  fi
  printf '%s\n' "$model"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
