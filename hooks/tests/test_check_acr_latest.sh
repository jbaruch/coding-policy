#!/usr/bin/env bash
# Outcome-based tests for skills/release/hooks/check-acr-latest.sh.
#
# Every case points ACR_BIN at a fake acr this harness writes, which records its
# arguments and replays a scripted output and exit code, and every project
# clones a local bare origin (rules/testing-standards.md Fixtures — no live
# registry, no network).
#
# The harness drops `set -e` to aggregate results, so every fixture-setup
# command is checked explicitly and aborts with a fatal diagnostic on failure
# (rules/error-handling.md aggregate-reporting carve-out).
#
# Covers:
#   1. No agents.yaml                 -> silent, acr never called.
#   2. Synced, clean                  -> `update --project <root>`, then `realize`,
#                                        output as one "acr:" status.
#   3. Throttled / no change          -> silent.
#   4. acr fails, path with a space   -> a status with a copyable, quoted command.
#   5. acr missing                    -> a status naming the install command.
#   7. Behind origin                  -> a "not updated" status, acr never called.
#   8. Uncommitted changes            -> a "not updated" status, acr never called.
#   9. Fetch fails (origin gone)      -> a "not updated" status, acr never called.
#  10. Outside git, agents.yaml       -> installs (no checkout to sync).
#  11. acr older than ACR_MIN_VERSION -> an upgrade status, acr never run.
#  12. install policy, committed lock -> refused, untrack + `acr init` guidance.
#  13. Pinned jbaruch dependency      -> carve-out NOTE, update still runs.
#  14. Portable mode (under tessl)    -> updates as natively.
#  15. Fetch fails with a secret URL  -> exit code only, no URL in the status.
#  16. Unreadable acr version         -> reinstall guidance.
#  17. jq only, no timeout utility    -> check and update run (bounded-fetch fallback).
#  18. Neither python3 nor jq         -> no update, warning on stderr.
#  19. origin's default renamed       -> checked against origin's live HEAD.
#  20. install policy, lock unignored -> refused, `acr init` guidance.
#  21. Zero fetch timeout             -> default bound, update runs.
#  22. python3 present but failing    -> jq runs the pin check.
#  23. Fetched ref behind origin's tip -> not updated.
#  24. reference-transaction hook     -> never runs during the safety fetch.
#  25. Secret in ACR's output         -> masked in the status.
#  26. Only unchanged rows, converged -> realize runs, silent.
#  27. realize fails                  -> moved rows + a copyable realize command.
#  28. realize failed last session    -> unchanged rows, realize retried and reported.
#  29. outdated policy, lock moved     -> updates, commit-on-its-own note.
#  30. none policy, lock unchanged     -> updates silently.
#  31. no policy, lock unignored       -> install default, refused.
#  32. quoted freshness key            -> read as install, refused.
#  33. grep cannot read agents.yaml    -> no update, diagnostic status.
#  34. outdated, lock moved, realize fails -> failure status keeps the commit note.
#  35. outdated, lock moved, update fails  -> failure status keeps the commit note.
#  36. no policy, committed lock       -> install default, refused.
#  37. empty or null freshness value  -> install default, refused.
#  38. track_realized, committed lock -> updates under install, commit note.
#  39. track_realized: false          -> install refusal unchanged.
#  40. unreadable track_realized      -> not updated, diagnostic status.
#  41. spaced-colon track_realized    -> read as true.
#  42. track_realized read fails      -> read-failure diagnostic.
#
# Run: bash hooks/tests/test_check_acr_latest.sh
set -uo pipefail

die() { echo "fatal: $*" >&2; exit 2; }

cleanup() { [[ -n "${TMP:-}" ]] && ! rm -rf "$TMP" && echo "warn: could not remove $TMP" >&2; return 0; }

pass() { PASS=$((PASS+1)); }
fail() { FAIL=$((FAIL+1)); echo "  ✗ FAIL: $1" >&2; }

# A fake acr: appends its argv to $FAKE_CALLS, prints FAKE_OUT, exits FAKE_RC.
# `update` with FAKE_TOUCH set appends a line to that file (a moved lock).
# `realize` prints FAKE_REALIZE_OUT and exits FAKE_REALIZE_RC instead.
mk_fake_acr() {
  cat > "$TMP/acr" <<'FAKE' || die "cannot write the fake acr"
#!/usr/bin/env bash
set -euo pipefail
if [[ "${1:-}" == --version ]]; then printf '%s (abc123)\n' "${FAKE_VERSION:-0.15.0}"; exit 0; fi
if [[ "${1:-}" == list ]]; then
  default='{"ok":true,"result":{"dependencies":[{"declaration":{"source":"github:jbaruch/coding-policy","requested":"latest"}}]}}'
  printf '%s\n' "${FAKE_LIST:-$default}"
  exit 0
fi
printf '%s\n' "$*" >> "$FAKE_CALLS"
if [[ "${1:-}" == realize ]]; then
  if [[ -n "${FAKE_REALIZE_OUT:-}" ]]; then printf '%s\n' "$FAKE_REALIZE_OUT"; fi
  exit "${FAKE_REALIZE_RC:-0}"
fi
if [[ -n "${FAKE_TOUCH:-}" ]]; then printf 'moved\n' >> "$FAKE_TOUCH"; fi
if [[ -n "${FAKE_OUT:-}" ]]; then printf '%s\n' "$FAKE_OUT"; fi
exit "${FAKE_RC:-0}"
FAKE
  chmod +x "$TMP/acr" || die "cannot make the fake acr executable"
}

# A project cloned from a fresh bare origin, carrying a committed agents.yaml.
# Sets PROJECT (resolved path) and ORIGIN.
mk_project() { # <name>
  ORIGIN="$TMP/$1.git"
  local seed="$TMP/$1-seed"
  git init -q --bare -b main "$ORIGIN" || die "git init --bare failed for $ORIGIN"
  git clone -q "$ORIGIN" "$seed" 2>"$TMP/clone.err" || die "clone failed: $(cat "$TMP/clone.err")"
  git -C "$seed" symbolic-ref HEAD refs/heads/main || die "symbolic-ref failed in $seed"
  printf 'agents: [claude-code]\n' > "$seed/agents.yaml" || die "cannot write agents.yaml"
  printf '.agents/\n' > "$seed/.gitignore" || die "cannot write .gitignore"
  git -C "$seed" add agents.yaml .gitignore || die "git add failed"
  git -C "$seed" commit -q -m init || die "git commit failed"
  git -C "$seed" push -q origin main || die "git push failed"
  git clone -q "$ORIGIN" "$TMP/$1" 2>"$TMP/clone.err" || die "clone failed: $(cat "$TMP/clone.err")"
  PROJECT="$(cd "$TMP/$1" && pwd -P)" || die "cannot resolve $TMP/$1"
  SEED="$seed"
}

# Set agents.yaml's freshness policy and commit and push it.
set_freshness() { # <policy>
  printf 'freshness: %s\n' "$1" >> "$PROJECT/agents.yaml" || die "cannot write freshness"
  git -C "$PROJECT" commit -q -am "freshness $1" || die "commit freshness failed"
  git -C "$PROJECT" push -q origin main || die "push freshness failed"
}

# Commit and push a registry lock in PROJECT.
commit_lock() {
  mkdir -p "$PROJECT/.agents" || die "cannot create .agents"
  printf 'lock\n' > "$PROJECT/.agents/registry.lock" || die "cannot write lock"
  git -C "$PROJECT" add -f .agents/registry.lock || die "git add lock failed"
  git -C "$PROJECT" commit -q -m lock || die "commit lock failed"
  git -C "$PROJECT" push -q origin main || die "push lock failed"
}

# Drop the .gitignore so nothing ignores the lock, and push.
drop_ignore() {
  git -C "$PROJECT" rm -q --cached .gitignore || die "untrack .gitignore failed"
  rm "$PROJECT/.gitignore" || die "rm .gitignore failed"
  git -C "$PROJECT" commit -q -m "drop ignore" || die "commit failed"
  git -C "$PROJECT" push -q origin main || die "push failed"
}

# run <dir> [env...] -> OUT, RC
run() {
  local dir="$1"; shift
  rm -f "$TMP/calls" || die "cannot reset calls"
  OUT="$(cd "$dir" && env ACR_BIN="$TMP/acr" FAKE_CALLS="$TMP/calls" "$@" bash "$SCRIPT" </dev/null 2>"$TMP/err")"
  RC=$?
  read_calls
}

context() { python3 -c 'import json,sys; print(json.loads(sys.stdin.read())["additionalContext"])' <<<"$OUT"; }

# Read the fake acr's call log into CALLS; an unreadable log stops the harness
# rather than reading as "no calls".
read_calls() {
  CALLS=""
  if [[ -e "$TMP/calls" ]]; then
    CALLS="$(cat "$TMP/calls")" || die "cannot read $TMP/calls"
  fi
}

main() {
  SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../skills/release/hooks" && pwd)/check-acr-latest.sh"
  [[ -f "$SCRIPT" ]] || die "hook not found at $SCRIPT"
  command -v python3 >/dev/null || die "python3 required for these tests"
  command -v git >/dev/null || die "git required for these tests"
  TMP="$(mktemp -d -t acr-latest-test.XXXXXX)" || die "mktemp failed"
  trap cleanup EXIT
  export HOME="$TMP/home" GIT_CONFIG_NOSYSTEM=1
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
  mkdir -p "$HOME" || die "cannot create $HOME"
  mk_fake_acr
  FAIL=0; PASS=0

  local plain="$TMP/plain"
  mkdir -p "$plain" || die "cannot create $plain"
  git -C "$plain" init -q || die "git init failed in $plain"

  # 1. no agents.yaml -> silent, no acr call.
  run "$plain"
  if [[ $RC -eq 0 && -z "$OUT" && -z "$CALLS" ]]; then pass; else fail "no agents.yaml: expected silence, got OUT=$OUT calls=$CALLS"; fi

  # 2. synced and clean -> install policy on the project root, output as the status.
  mk_project p2
  run "$PROJECT" FAKE_OUT=$'Dependency state updated in agents.yaml and .agents/registry.lock; run \'acr realize\' to materialize locked artifacts.\ngithub:jbaruch/coding-policy v0.3.274 -> v0.3.275\ngithub:other/pkg v1.0.0 unchanged' \
    FAKE_REALIZE_OUT="Applied 3 realization change(s) for claude-code."
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && [[ "$(context)" == $'Session-start status — acr:\ngithub:jbaruch/coding-policy v0.3.274 -> v0.3.275\nApplied 3 realization change(s) for claude-code.' ]]; then
    pass; else fail "synced: expected an install run and its status, got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi

  # 3. throttled or nothing to do -> nothing.
  mk_project p3
  run "$PROJECT"
  if [[ $RC -eq 0 && -z "$OUT" ]]; then pass; else fail "no change: expected silence, got OUT=$OUT"; fi

  # 4. acr fails in a path holding a space -> the diagnose command stays copyable.
  mk_project "p 4"
  run "$PROJECT" FAKE_OUT="network unreachable" FAKE_RC=1
  local quoted
  quoted="$(printf '%q' "$PROJECT")"
  if [[ $RC -eq 0 ]] && context | grep "failed (exit 1)" >/dev/null && context | grep "network unreachable" >/dev/null \
    && context | grep -F -- "update --project ${quoted}\` to diagnose" >/dev/null \
    && grep -F "acr update failed (exit 1)" "$TMP/err" >/dev/null; then
    pass; else fail "acr failure: expected a quoted diagnose command, got OUT=$OUT"; fi

  # 5. acr missing -> the install command.
  mk_project p5
  OUT="$(cd "$PROJECT" && env ACR_BIN="$TMP/no-such-acr" bash "$SCRIPT" </dev/null 2>"$TMP/err")"; RC=$?; read_calls
  if [[ $RC -eq 0 ]] && context | grep "brew install jbaruch/agentic-context-registry/acr" >/dev/null; then
    pass; else fail "acr missing: expected the install command, got OUT=$OUT"; fi

  # 7. behind origin -> not updated, acr never called.
  mk_project p7
  printf 'more\n' >> "$SEED/agents.yaml" || die "cannot edit seed"
  git -C "$SEED" commit -q -am next || die "seed commit failed"
  git -C "$SEED" push -q origin main || die "seed push failed"
  run "$PROJECT" FAKE_OUT="Updated something"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "not updated" >/dev/null && context | grep "does not contain \`origin/main\`" >/dev/null; then
    pass; else fail "behind: expected a skip naming origin/main, got OUT=$OUT calls=$CALLS"; fi

  # 8. uncommitted changes -> not updated, acr never called.
  mk_project p8
  printf 'scratch\n' > "$PROJECT/notes.txt" || die "cannot write notes.txt"
  run "$PROJECT" FAKE_OUT="Updated something"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "uncommitted changes" >/dev/null; then
    pass; else fail "dirty: expected a skip naming uncommitted changes, got OUT=$OUT calls=$CALLS"; fi

  # 9. fetch fails -> not updated, acr never called.
  mk_project p9
  rm -rf "$ORIGIN" || die "cannot remove $ORIGIN"
  run "$PROJECT" FAKE_OUT="Updated something"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "fetching origin failed" >/dev/null; then
    pass; else fail "fetch failure: expected a skip, got OUT=$OUT calls=$CALLS"; fi

  # 10. outside git with agents.yaml -> installs; there is no checkout to sync.
  local nogit="$TMP/nogit"
  mkdir -p "$nogit" || die "cannot create $nogit"
  printf 'agents: [claude-code]\n' > "$nogit/agents.yaml" || die "cannot write agents.yaml"
  nogit="$(cd "$nogit" && pwd -P)" || die "cannot resolve $nogit"
  run "$nogit" GIT_CEILING_DIRECTORIES="$TMP" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${nogit}"$'\n'"realize --project ${nogit}" ]]; then
    pass; else fail "outside git: expected an install run, got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi

  # 11. acr older than the hook's floor -> an upgrade status, never run.
  mk_project p11
  run "$PROJECT" FAKE_VERSION=0.14.9 FAKE_OUT="Updated something"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "acr 0.14.9 is older than" >/dev/null && context | grep "brew upgrade" >/dev/null; then
    pass; else fail "old acr: expected an upgrade status and no run, got OUT=$OUT calls=$CALLS"; fi

  # 12. freshness: install with a committed lock -> not updated, untrack
  #     guidance naming `acr init`, which writes ACR's ignore rule.
  mk_project p12
  set_freshness install
  commit_lock
  run "$PROJECT" FAKE_OUT="Updated something"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "registry.lock\` is committed" >/dev/null && context | grep "git rm --cached" >/dev/null \
    && context | grep "acr init" >/dev/null && context | grep ".agents/.gitignore" >/dev/null; then
    pass; else fail "install, tracked lock: expected a refusal naming acr init, got OUT=$OUT calls=$CALLS"; fi

  # 13. a pinned jbaruch dependency -> the carve-out NOTE, and the update still runs.
  mk_project p13
  run "$PROJECT" FAKE_OUT="Updated x" FAKE_LIST='{"ok":true,"result":{"dependencies":[{"declaration":{"source":"github:jbaruch/coding-policy","requested":"v0.3.1"}},{"declaration":{"source":"github:other/pkg","requested":"v1"}}]}}'
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && context | grep "github:jbaruch/coding-policy@v0.3.1" >/dev/null && ! context | grep "other/pkg" >/dev/null; then
    pass; else fail "pinned dep: expected a NOTE naming only the jbaruch pin, got OUT=$OUT calls=$CALLS"; fi

  # 14. portable mode (under tessl) -> the update runs as natively.
  mk_project p14
  run "$PROJECT" SESSION_START_MODE=portable FAKE_OUT="Updated x"
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && context | grep "Updated x" >/dev/null; then
    pass; else fail "portable: expected the update to run, got OUT=$OUT calls=$CALLS"; fi

  # 15. a failed fetch reports its exit code, never git's message (it can carry a URL).
  mk_project p15
  git -C "$PROJECT" remote set-url origin "https://user:s3cr3t-token@example.invalid/repo.git" || die "set-url failed"
  run "$PROJECT" GIT_TERMINAL_PROMPT=0 FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "fetching origin failed (exit" >/dev/null && ! context | grep "s3cr3t" >/dev/null; then
    pass; else fail "fetch redaction: expected a URL-free failure, got OUT=$OUT"; fi

  # 16. an unreadable version -> reinstall guidance, not "upgrade".
  mk_project p16
  run "$PROJECT" FAKE_VERSION=dev FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "not a release version" >/dev/null && ! context | grep "brew upgrade" >/dev/null; then
    pass; else fail "bad version: expected reinstall guidance, got OUT=$OUT"; fi

  # 17. jq only (no python3): the carve-out check still runs, and the update.
  mk_project p17
  local tools="$TMP/jq-tools" t real
  mkdir -p "$tools" || die "cannot create $tools"
  for t in bash git grep jq env mktemp cat rm; do
    real="$(command -v "$t")" || die "$t required for these tests"
    ln -sf "$real" "$tools/$t" || die "cannot link $t"
  done
  OUT="$(cd "$PROJECT" && env PATH="$tools" ACR_BIN="$TMP/acr" FAKE_CALLS="$TMP/calls" FAKE_OUT="Updated x" \
    FAKE_LIST='{"ok":true,"result":{"dependencies":[{"declaration":{"source":"github:jbaruch/y","requested":"v2"}}]}}' \
    "$tools/bash" "$SCRIPT" </dev/null 2>"$TMP/err")"; RC=$?; read_calls
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && jq -r .additionalContext <<<"$OUT" | grep "github:jbaruch/y@v2" >/dev/null; then
    pass; else fail "jq only: expected the check and the update (and the no-timeout fetch fallback), got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi
  rm -f "$TMP/calls" || die "cannot reset calls"

  # 18. neither python3 nor jq: the check cannot run, so no update.
  mk_project p18
  local bare="$TMP/bare-tools"
  mkdir -p "$bare" || die "cannot create $bare"
  for t in bash git grep env mktemp cat rm; do
    real="$(command -v "$t")" || die "$t required for these tests"
    ln -sf "$real" "$bare/$t" || die "cannot link $t"
  done
  OUT="$(cd "$PROJECT" && env PATH="$bare" ACR_BIN="$TMP/acr" FAKE_CALLS="$TMP/calls" FAKE_OUT="Updated x" \
    "$bare/bash" "$SCRIPT" </dev/null 2>"$TMP/err")"; RC=$?; read_calls
  if [[ $RC -eq 0 && -z "$CALLS" ]] && grep -q "neither python3 nor jq" "$TMP/err"; then
    pass; else fail "no JSON tool: expected no update and a warning, got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi

  # 19. origin renamed its default branch after the clone: the check follows
  #     origin's live HEAD, not the stale local origin/HEAD.
  mk_project p19
  git -C "$SEED" checkout -q -b develop || die "seed branch failed"
  printf 'develop\n' >> "$SEED/agents.yaml" || die "seed edit failed"
  git -C "$SEED" commit -q -am develop || die "seed commit failed"
  git -C "$SEED" push -q origin develop || die "seed push failed"
  git -C "$ORIGIN" symbolic-ref HEAD refs/heads/develop || die "origin HEAD switch failed"
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "does not contain \`origin/develop\`" >/dev/null; then
    pass; else fail "renamed default: expected a skip naming origin/develop, got OUT=$OUT calls=$CALLS"; fi

  # 20. freshness: install with no ignore rule for the lock -> not updated,
  #     guidance naming `acr init`, which writes ACR's ignore rule.
  mk_project p20
  set_freshness install
  drop_ignore
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "nothing ignores it" >/dev/null && context | grep "acr init" >/dev/null \
    && context | grep ".agents/.gitignore" >/dev/null; then
    pass; else fail "install, unignored lock: expected a refusal naming acr init, got OUT=$OUT calls=$CALLS"; fi

  # 21. a zero fetch timeout never switches the bound off (the default applies).
  mk_project p21
  run "$PROJECT" ACR_LATEST_FETCH_TIMEOUT=0 FAKE_OUT="Updated x"
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]]; then
    pass; else fail "zero timeout: expected the default bound and an update, got OUT=$OUT err=$(cat "$TMP/err")"; fi

  # 22. python3 present but failing: the pin check falls back to jq.
  mk_project p22
  local broken="$TMP/broken-py"
  mkdir -p "$broken" || die "cannot create $broken"
  printf '#!/usr/bin/env bash\nexit 2\n' > "$broken/python3" || die "cannot write the broken python3"
  chmod +x "$broken/python3" || die "cannot make the broken python3 executable"
  run "$PROJECT" PATH="$broken:$PATH" FAKE_OUT="Updated x" \
    FAKE_LIST='{"ok":true,"result":{"dependencies":[{"declaration":{"source":"github:jbaruch/z","requested":"v3"}}]}}'
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && jq -r .additionalContext <<<"$OUT" | grep "github:jbaruch/z@v3" >/dev/null; then
    pass; else fail "broken python3: expected the jq fallback to run the check, got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi

  # 23. the fetched ref is not origin's live tip (here the fetch refspec skips
  #     main while origin advances it) -> not updated.
  mk_project p23
  git -C "$SEED" push -q origin main:side || die "side branch push failed"
  git -C "$PROJECT" config remote.origin.fetch "+refs/heads/side:refs/remotes/origin/side" || die "refspec config failed"
  printf 'moved\n' >> "$SEED/agents.yaml" || die "seed edit failed"
  git -C "$SEED" commit -q -am moved || die "seed commit failed"
  git -C "$SEED" push -q origin main || die "seed push failed"
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "moved during the check" >/dev/null; then
    pass; else fail "stale fetched ref: expected a skip, got OUT=$OUT calls=$CALLS"; fi

  # 24. the safety fetch never runs repo code: a reference-transaction hook
  #     (which a ref-updating fetch triggers) leaves no marker.
  mk_project p24
  printf 'moved\n' >> "$SEED/agents.yaml" || die "seed edit failed"
  git -C "$SEED" commit -q -am moved || die "seed commit failed"
  git -C "$SEED" push -q origin main || die "seed push failed"
  printf '#!/bin/sh\ntouch "%s"\n' "$TMP/ref-hook-ran" > "$PROJECT/.git/hooks/reference-transaction" || die "cannot write the hook"
  chmod +x "$PROJECT/.git/hooks/reference-transaction" || die "cannot make the hook executable"
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && ! -e "$TMP/ref-hook-ran" ]]; then
    pass; else fail "repo hooks: the reference-transaction hook ran during the safety fetch (OUT=$OUT)"; fi

  # 25. ACR's output is masked before it reaches the session.
  mk_project p25
  run "$PROJECT" FAKE_RC=1 FAKE_OUT="fatal: https://jb:s3cret@github.com/x.git token ghp_abcDEF123 BEARER upTok3n.x bEaReR mixTok3n Basic YmFzaWNzZWNyZXQ= basic YTpi key sk-shortK"
  if [[ $RC -eq 0 ]] && context | grep "github.com/x.git" >/dev/null && ! context | grep "s3cret" >/dev/null && ! context | grep "abcDEF123" >/dev/null \
    && ! context | grep "upTok3n" >/dev/null && ! context | grep "mixTok3n" >/dev/null && ! context | grep "YmFzaWNzZWNyZXQ" >/dev/null \
    && ! context | grep "YTpi" >/dev/null && ! context | grep "shortK" >/dev/null; then
    pass; else fail "redaction: expected masked credentials, got OUT=$OUT"; fi

  # 26. every row unchanged, files converged -> realize still runs, nothing to report.
  mk_project p26
  run "$PROJECT" FAKE_OUT=$'Dependency state is already current.\ngithub:jbaruch/coding-policy v0.10.80 unchanged' \
    FAKE_REALIZE_OUT="Realization is already current for claude-code."
  if [[ $RC -eq 0 && -z "$OUT" ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]]; then
    pass; else fail "unchanged: expected a silent converged realize, got OUT=$OUT calls=$CALLS"; fi

  # 27. realize fails after a moved row -> the row, the failure and a copyable command.
  mk_project "p 27"
  run "$PROJECT" FAKE_OUT="github:jbaruch/coding-policy v0.10.79 -> v0.10.80" FAKE_REALIZE_OUT="realize: disk full" FAKE_REALIZE_RC=1
  quoted="$(printf '%q' "$PROJECT")"
  if [[ $RC -eq 0 ]] && context | grep -F "v0.10.79 -> v0.10.80" >/dev/null && context | grep "failed (exit 1)" >/dev/null \
    && context | grep "disk full" >/dev/null && context | grep -F -- "realize --project ${quoted}\` to diagnose" >/dev/null \
    && grep -F "acr realize failed (exit 1)" "$TMP/err" >/dev/null; then
    pass; else fail "realize failure: expected rows + realize diagnose, got OUT=$OUT calls=$CALLS"; fi

  # 28. the previous session's realize failed after the lock moved: this
  #     session's update rows are all unchanged, and realize is retried anyway.
  mk_project p28
  run "$PROJECT" FAKE_OUT="github:jbaruch/coding-policy v0.10.79 -> v0.10.80" FAKE_REALIZE_OUT="realize: interrupted" FAKE_REALIZE_RC=1
  context | grep "Writing the agent files failed" >/dev/null || fail "retry setup: first session should report the realize failure, got OUT=$OUT"
  run "$PROJECT" FAKE_OUT="github:jbaruch/coding-policy v0.10.80 unchanged" FAKE_REALIZE_OUT="Applied 3 realization change(s) for claude-code."
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && [[ "$(context)" == $'Session-start status — acr:\nApplied 3 realization change(s) for claude-code.' ]]; then
    pass; else fail "realize retry: expected realize rerun and reported, got OUT=$OUT calls=$CALLS"; fi

  # 29. freshness: outdated with a committed lock the update moves -> the
  #     update runs, no untrack guidance, and the change is flagged for its
  #     own commit.
  mk_project p29
  set_freshness outdated
  commit_lock
  run "$PROJECT" FAKE_TOUCH="$PROJECT/.agents/registry.lock" FAKE_OUT="github:jbaruch/coding-policy v1 -> v2"
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && context | grep "v1 -> v2" >/dev/null && context | grep "commit the change on its own" >/dev/null \
    && ! context | grep "git rm --cached" >/dev/null; then
    pass; else fail "outdated, tracked lock: expected the update and a commit note, got OUT=$OUT calls=$CALLS"; fi

  # 30. freshness: none with the lock committed and unchanged -> silent.
  mk_project p30
  set_freshness none
  commit_lock
  run "$PROJECT"
  if [[ $RC -eq 0 && -z "$OUT" ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]]; then
    pass; else fail "none, unchanged lock: expected a silent update, got OUT=$OUT calls=$CALLS"; fi

  # 31. no freshness value (ACR's default is install) and nothing ignoring
  #     the lock -> refused, ACR ignore guidance.
  mk_project p31
  drop_ignore
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "nothing ignores it" >/dev/null; then
    pass; else fail "no policy, unignored lock: expected the install refusal, got OUT=$OUT calls=$CALLS"; fi

  # 36. no freshness value with a committed lock -> refused, untrack guidance.
  mk_project p36
  commit_lock
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "registry.lock\` is committed" >/dev/null && context | grep "git rm --cached" >/dev/null; then
    pass; else fail "no policy, tracked lock: expected the install refusal, got OUT=$OUT calls=$CALLS"; fi

  # 37. an empty or null freshness value is ACR's default too -> refused.
  local empty n=0
  for empty in 'freshness:' 'freshness: ""' "freshness: ''" 'freshness: null' 'freshness: ~'; do
    n=$((n + 1))
    mk_project "p37_$n"
    printf '%s\n' "$empty" >> "$PROJECT/agents.yaml" || die "cannot write freshness"
    git -C "$PROJECT" commit -q -am "empty freshness" || die "commit failed"
    git -C "$PROJECT" push -q origin main || die "push failed"
    commit_lock
    run "$PROJECT" FAKE_OUT="Updated x"
    if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "registry.lock\` is committed" >/dev/null; then
      pass; else fail "empty freshness ($empty): expected the install refusal, got OUT=$OUT calls=$CALLS"; fi
  done

  # 38. track_realized: true commits the lock under install -> the update
  #     runs, no untrack guidance, and a moved lock gets the commit note.
  local tr n38=0
  for tr in 'track_realized: true' 'freshness: install'$'\n''track_realized: true # verify'; do
    n38=$((n38 + 1))
    mk_project "p38_$n38"
    printf '%s\n' "$tr" >> "$PROJECT/agents.yaml" || die "cannot write track_realized"
    git -C "$PROJECT" commit -q -am "track realized" || die "commit failed"
    git -C "$PROJECT" push -q origin main || die "push failed"
    commit_lock
    run "$PROJECT" FAKE_TOUCH="$PROJECT/.agents/registry.lock" FAKE_OUT="github:jbaruch/coding-policy v1 -> v2"
    if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
      && context | grep "commit the change on its own" >/dev/null && ! context | grep "git rm --cached" >/dev/null; then
      pass; else fail "track_realized ($tr): expected the update and a commit note, got OUT=$OUT calls=$CALLS"; fi
  done

  # 39. track_realized: false keeps the install refusal.
  mk_project p39
  printf 'track_realized: false\n' >> "$PROJECT/agents.yaml" || die "cannot write track_realized"
  git -C "$PROJECT" commit -q -am "track realized off" || die "commit failed"
  git -C "$PROJECT" push -q origin main || die "push failed"
  commit_lock
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "registry.lock\` is committed" >/dev/null; then
    pass; else fail "track_realized false: expected the install refusal, got OUT=$OUT calls=$CALLS"; fi

  # 40. a track_realized value that is neither true nor false -> reported.
  local bad n40=0
  for bad in 'track_realized: yes' 'track_realized: "true"' 'track_realized:' 'track_realized : yes' 'track_realized: true'$'\n''track_realized: false' 'track_realized: true # verify'$'\n''track_realized: false'; do
    n40=$((n40 + 1))
    mk_project "p40_$n40"
    printf '%s\n' "$bad" >> "$PROJECT/agents.yaml" || die "cannot write track_realized"
    git -C "$PROJECT" commit -q -am "odd track realized" || die "commit failed"
    git -C "$PROJECT" push -q origin main || die "push failed"
    commit_lock
    run "$PROJECT" FAKE_OUT="Updated x"
    if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "cannot read as true or false" >/dev/null; then
      pass; else fail "track_realized ($bad): expected the unreadable-value status, got OUT=$OUT calls=$CALLS"; fi
  done

  # 41. a space before the colon is still the key -> true commits the lock.
  mk_project p41
  printf '"track_realized" : true\n' >> "$PROJECT/agents.yaml" || die "cannot write track_realized"
  git -C "$PROJECT" commit -q -am "spaced track realized" || die "commit failed"
  git -C "$PROJECT" push -q origin main || die "push failed"
  commit_lock
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 ]] && [[ "$CALLS" == "update --project ${PROJECT}"$'\n'"realize --project ${PROJECT}" ]] \
    && ! context | grep "git rm --cached" >/dev/null; then
    pass; else fail "spaced track_realized: expected the update, got OUT=$OUT calls=$CALLS"; fi

  # 42. the track_realized read fails after freshness was read -> the
  #     read-failure diagnostic, never an unreadable-value guess.
  mk_project p42
  commit_lock
  local badgrep="$TMP/badgrep-tools"
  mkdir -p "$badgrep" || die "cannot create $badgrep"
  for t in bash git python3 env mktemp cat rm; do
    real="$(command -v "$t")" || die "$t required for these tests"
    ln -sf "$real" "$badgrep/$t" || die "cannot link $t"
  done
  printf '#!%s\ncase "$*" in *track_realized*) exit 2 ;; esac\nexec %q "$@"\n' "$(command -v bash)" "$(command -v grep)" > "$badgrep/grep" || die "cannot write grep"
  chmod +x "$badgrep/grep" || die "cannot chmod grep"
  rm -f "$TMP/calls" || die "cannot reset calls"
  OUT="$(cd "$PROJECT" && env PATH="$badgrep" ACR_BIN="$TMP/acr" FAKE_CALLS="$TMP/calls" FAKE_OUT="Updated x" \
    "$badgrep/bash" "$SCRIPT" </dev/null 2>"$TMP/err")"; RC=$?; read_calls
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "agents.yaml failed (grep exit 2)" >/dev/null; then
    pass; else fail "track_realized read failure: expected the read-failure status, got OUT=$OUT calls=$CALLS"; fi

  # 32. a quoted freshness key still reads as install -> refused.
  mk_project p32
  printf '"freshness": "install"\n' >> "$PROJECT/agents.yaml" || die "cannot write freshness"
  git -C "$PROJECT" commit -q -am "quoted freshness" || die "commit failed"
  git -C "$PROJECT" push -q origin main || die "push failed"
  commit_lock
  run "$PROJECT" FAKE_OUT="Updated x"
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "registry.lock\` is committed" >/dev/null; then
    pass; else fail "quoted key: expected the install refusal, got OUT=$OUT calls=$CALLS"; fi

  # 33. agents.yaml unreadable by grep -> no update, a diagnostic status.
  mk_project p33
  local nogrep="$TMP/nogrep-tools"
  mkdir -p "$nogrep" || die "cannot create $nogrep"
  for t in bash git python3 env mktemp cat rm; do
    real="$(command -v "$t")" || die "$t required for these tests"
    ln -sf "$real" "$nogrep/$t" || die "cannot link $t"
  done
  OUT="$(cd "$PROJECT" && env PATH="$nogrep" ACR_BIN="$TMP/acr" FAKE_CALLS="$TMP/calls" FAKE_OUT="Updated x" \
    "$nogrep/bash" "$SCRIPT" </dev/null 2>"$TMP/err")"; RC=$?; read_calls
  if [[ $RC -eq 0 && -z "$CALLS" ]] && context | grep "reading the lock policy (\`freshness\`, \`track_realized\`) from agents.yaml failed" >/dev/null; then
    pass; else fail "grep failure: expected no update and a diagnostic, got OUT=$OUT calls=$CALLS err=$(cat "$TMP/err")"; fi
  rm -f "$TMP/calls" || die "cannot reset calls"

  # 34. outdated, the update moves the committed lock, then realize fails ->
  #     the failure status still carries the commit-on-its-own note.
  mk_project p34
  set_freshness outdated
  commit_lock
  run "$PROJECT" FAKE_TOUCH="$PROJECT/.agents/registry.lock" FAKE_OUT="github:jbaruch/coding-policy v1 -> v2" FAKE_REALIZE_OUT="realize: interrupted" FAKE_REALIZE_RC=1
  if [[ $RC -eq 0 ]] && context | grep "Writing the agent files failed" >/dev/null && context | grep "commit the change on its own" >/dev/null; then
    pass; else fail "outdated, realize fails: expected the commit note with the failure, got OUT=$OUT calls=$CALLS"; fi

  # 35. outdated, the update moves the committed lock, then itself fails ->
  #     the failure status still carries the commit-on-its-own note.
  mk_project p35
  set_freshness outdated
  commit_lock
  run "$PROJECT" FAKE_TOUCH="$PROJECT/.agents/registry.lock" FAKE_OUT="partial" FAKE_RC=1
  if [[ $RC -eq 0 ]] && context | grep "updating ACR dependencies failed" >/dev/null && context | grep "commit the change on its own" >/dev/null; then
    pass; else fail "outdated, update fails: expected the commit note with the failure, got OUT=$OUT calls=$CALLS"; fi

  echo "─────────────────────────────────────────────"
  if (( FAIL > 0 )); then echo "FAILED: ${FAIL} failed, ${PASS} passed"; exit 1; fi
  echo "PASSED: all ${PASS} checks"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
