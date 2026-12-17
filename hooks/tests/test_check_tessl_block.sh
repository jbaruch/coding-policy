#!/usr/bin/env bash
# Outcome tests for check-tessl-block.sh: it reports a stale or malformed
# coding-policy Tessl block in .gitignore, stays silent for a current or absent
# block and outside a repository, and never writes .gitignore.
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOOK="${HERE}/../../skills/release/hooks/check-tessl-block.sh"
HYGIENE="${HERE}/../../skills/onboard-repo/tessl-hygiene.sh"
PASS=0; FAIL=0
pass() { PASS=$((PASS+1)); }
fail() { FAIL=$((FAIL+1)); echo "  ✗ FAIL: $1" >&2; }
die() { echo "fatal: $*" >&2; exit 2; }

TMP="$(mktemp -d)" || die "mktemp failed"
trap 'rm -rf "$TMP" || echo "warn: could not remove $TMP" >&2' EXIT

repo() { git init -q "$1" || die "git init $1 failed"; }

repo "$TMP/current"
(cd "$TMP/current" && bash "$HYGIENE" >/dev/null 2>&1) || die "onboard current failed"
echo "1. a current block is silent"
out="$(cd "$TMP/current" && bash "$HOOK")"; rc=$?
if (( rc == 0 )) && [[ -z "$out" ]]; then pass; else fail "current: rc=$rc out=$out"; fi

repo "$TMP/stale"
cp "$TMP/current/.gitignore" "$TMP/stale/.gitignore" || die "copy failed"
grep -vx '.mcp.json' "$TMP/current/.gitignore" > "$TMP/stale/.gitignore" || die "stale edit failed"
before="$(cat "$TMP/stale/.gitignore")"
echo "2. a stale block is reported with the refresh command, and .gitignore is untouched"
out="$(cd "$TMP/stale" && bash "$HOOK")"; rc=$?
if (( rc == 0 )) && [[ "$out" == *"Tessl .gitignore block is older"* && "$out" == *"tessl-hygiene.sh"* ]] \
  && [[ "$(cat "$TMP/stale/.gitignore")" == "$before" ]]; then pass; else fail "stale: rc=$rc out=$out"; fi

repo "$TMP/absent"
printf 'node_modules/\n' > "$TMP/absent/.gitignore" || die "absent write failed"
echo "3. a repository never onboarded is silent"
out="$(cd "$TMP/absent" && bash "$HOOK")"; rc=$?
if (( rc == 0 )) && [[ -z "$out" ]]; then pass; else fail "absent: rc=$rc out=$out"; fi

repo "$TMP/malformed"
printf '# === Tessl-generated artifacts (managed by jbaruch/coding-policy) ===\n.tessl/\n' > "$TMP/malformed/.gitignore" || die "malformed write failed"
echo "4. a malformed block is reported"
out="$(cd "$TMP/malformed" && bash "$HOOK")"; rc=$?
if (( rc == 0 )) && [[ "$out" == *"malformed"* ]]; then pass; else fail "malformed: rc=$rc out=$out"; fi

mkdir -p "$TMP/norepo" || die "mkdir failed"
echo "5. outside a repository the hook is silent"
out="$(cd "$TMP/norepo" && GIT_CEILING_DIRECTORIES="$TMP" bash "$HOOK")"; rc=$?
if (( rc == 0 )) && [[ -z "$out" ]]; then pass; else fail "norepo: rc=$rc out=$out"; fi

echo "passed=$PASS failed=$FAIL"
(( FAIL == 0 ))
