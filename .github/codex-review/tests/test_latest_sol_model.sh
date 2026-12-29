#!/usr/bin/env bash
# Tests for latest-sol-model.sh with codex faked on PATH: the highest listed Sol
# version wins, and no usable catalog fails without printing a model.
#
# Run: bash .github/codex-review/tests/test_latest_sol_model.sh
# Exit 0 on all-pass; 1 on a failure; 2 when setup fails.

set -euo pipefail

SCRIPT="$(cd "$(dirname "$0")/.." && pwd)/latest-sol-model.sh"
WORK=$(mktemp -d) || { echo "fatal: mktemp -d failed; check TMPDIR" >&2; exit 2; }
cleanup() {
  rm -rf "$WORK" || echo "warning: could not remove $WORK; delete it by hand" >&2
  return 0
}
trap cleanup EXIT

cat > "$WORK/codex" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
[[ "$*" == "debug models" ]]
echo "secret-token" >&2
[[ "$CATALOG" != fail ]]
printf '%s\n' "$CATALOG"
EOF
chmod +x "$WORK/codex"

pass=0; fail=0
# check <name> <catalog> <expected exit> <expected stdout> <expected diagnostic>
check() {
  local out rc=0
  out=$(CATALOG="$2" PATH="$WORK:$PATH" bash "$SCRIPT" 2>"$WORK/err") || rc=$?
  if [[ "$rc" == "$3" && "$out" == "$4" ]] && ! grep -q secret-token "$WORK/err" \
    && [[ "$(cat "$WORK/err")" == *"$5"* ]]; then
    echo "ok   - $1" >&2; pass=$((pass + 1))
  else
    echo "FAIL - $1: rc=$rc out=$out err=$(cat "$WORK/err")" >&2; fail=$((fail + 1))
  fi
}

check "highest listed Sol wins, by number not text" \
  '{"models":[{"slug":"gpt-6.10-sol","visibility":"list"},{"slug":"gpt-6.9-sol","visibility":"list"},{"slug":"gpt-7-astra","visibility":"list"},{"slug":"gpt-8-sol","visibility":"hide"}]}' \
  0 '"gpt-6.10-sol"' ""
check "no Sol fails" '{"models":[{"slug":"gpt-7-astra","visibility":"list"}]}' 1 "" "lists no gpt-<version>-sol"
check "unreadable catalog fails" 'not json' 1 "" "could not read the Codex catalog"
check "empty catalog fails" '' 1 "" "could not read the Codex catalog"
check "failed codex fails without its output" fail 1 "" "codex debug models' failed"

printf '{"suite":"test_latest_sol_model.sh","passed":%d,"failed":%d}\n' "$pass" "$fail"
[[ "$fail" -eq 0 ]]
