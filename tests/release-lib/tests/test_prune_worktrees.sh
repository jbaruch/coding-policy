#!/usr/bin/env bash
# Outcome-based tests for lib/prune-worktrees.sh.
#
# Real local git repos, driven offline: a bare "origin" plus a shared checkout
# cloned from it, per scenario, so the cases share no state and run in any
# order (rules/testing-standards.md Independence). WORKTREE_ROOT points at the
# temp dir so nothing lands in the operator's real ~/.worktrees.
#
# The harness drops `set -e` to aggregate results, so every fixture-setup
# command is checked explicitly and aborts with a fatal diagnostic on failure
# (rules/error-handling.md aggregate-reporting carve-out).
#
# Covers:
#   1. Merged + clean      -> worktree removed, branch deleted.
#   2. Merged via origin   -> a branch whose commit landed on origin's default
#                             branch is removed after the fetch.
#  2b-2d. Squash-merged    -> a worktree and a worktree-less branch whose
#                             never-pushed commit landed by squash are removed
#                             and deleted; one commit beyond it keeps the
#                             worktree as unpushed.
#  2e-2i. Review guards   -> an operation in progress, credential-named
#                             files (untracked or ignored; not templates) and
#                             cloud-synced storage, directly or by symlink,
#                             keep a worktree origin fully holds.
#  2j-2l. Backups          -> a dry run plans without writing; untracked files
#                             past the helper's limits keep the worktree; a
#                             backup restores the worktree and its files.
#     2m. Late write        -> git refuses the plain removal; the work goes back.
#     2n. Late ignored write -> verify catches it; the work goes back.
#     2o. Special file      -> a FIFO keeps a dirty or a clean worktree (special-files).
#     2p. TERM after removal -> the exit trap names restore, which works.
#     2r. --only            -> one worktree judged; others, branch-only branches
#                             and stray paths are left alone.
#     2q. Expiry            -> a backup past 30 days goes with its refs and
#                             stash entry, and is reported; younger ones stay.
#   3. Unpushed, idle      -> kept, reason unpushed; branch survives.
#   4. Dirty (untracked)   -> merged: backed up, then removed.
#   5. Dirty (modified)    -> merged: stashed into the backup, then removed.
#   6. Detached, unpushed  -> kept, reason unpushed.
#   7. Locked              -> kept, reason locked.
#   8. Outside the root    -> judged by the same predicate: a merged clean one
#                             is removed, a dirty one after its backup.
#   9. Shared checkout     -> never listed, never removed; default branch kept.
#  10. Branch, no worktree -> merged one deleted, unpushed one kept.
#  11. Dry run             -> same decisions reported, nothing changes.
#  12. Stale metadata      -> a hand-deleted worktree dir is pruned.
#  13. Foreign worktree    -> a directory of ANOTHER repo under the root is
#                             untouched.
#  14. Usage / not a repo  -> exit 1, no JSON.
#  15. Fetch failure       -> exit 1, no JSON; nothing judged from stale refs.
#  16. Tool failure        -> a merge-base error is a failed row on stdout and
#                             stderr, exit 2, never a kept 'unmerged'.
#  17. Dry-run metadata    -> stale metadata and origin/HEAD survive a dry run;
#                             the remote default is still resolved.
#  18. Unenterable         -> a worktree the run cannot cd into is a failed
#                             row, exit 2 (skipped as root, who can enter anything).
#  19. Shadowing           -> a tag named like a branch, or a local branch
#                             named origin/main, cannot stand in for either operand.
#  20. Untraversable parent-> absence is not confirmed; failed row, metadata
#                             kept, exit 2 (skipped as root).
#  21. Raced branch        -> a tip that moved after its ancestry check is kept.
#  22. Half-done removal   -> a removal is reported even when its branch
#                             deletion then fails.
#  23. Deferred prunable   -> a prunable branch survives a skipped metadata removal.
#  24. Newline path        -> a record is not split by a newline in the path
#                             (kept idle-unknown: the probe cannot match it).
#  25. Branch config       -> a deleted branch's branch.<name> config goes too.
#  26. Locked and gone     -> git keeps its metadata, so its branch is kept too.
#  27. No -z               -> a git without `-z` decides nothing at all.
#  28. Dry-run deferral    -> a preview defers what the live run would defer.
#  29. Config sibling      -> branch.<name>.<key> of a LONGER branch name is
#                             not read as this branch's config.
#  30. Claimed branch      -> a branch a worktree holds is kept, not deleted.
#  31. Claimed mid-delete  -> a worktree claiming it inside the deletion's own
#                             window gets the branch back.
#  32. Newline parent      -> absence is confirmed through a parent whose own
#                             name ends in a newline.
#  33. Unreadable recheck   -> a failed post-deletion occupancy read is a
#                             failure, never an unoccupied answer.
#  87. Root replaced      -> a root swapped after the first removal stops
#                             every later removal, branch deletion and the
#                             metadata removal; exit 2.
#  88. Caller's root id    -> a root other than PRUNE_ROOT_ID names decides
#                             nothing; exit 1.
#  89. Root unlistable     -> a root that loses its permissions mid-run is a
#                             changed root (skipped as root, who lists
#                             anything).
#  90. Root moved at the   -> a root renamed between its last identity check
#      metadata step          and the metadata prune keeps the registrations
#                             of the worktrees it still holds.
#  91. Lock fails          -> a live entry that cannot be locked stops the
#                             prune: the stale entry and its branch stay;
#                             exit 2 (skipped as root).
#  92. Path reappears      -> a worktree moved back between the absence check
#                             and the prune keeps its files, commits and
#                             registration.
#  93. Stale outside root  -> a vanished registration outside the root is
#                             dropped too.
#  94. Relative link       -> a vanished registration git recorded with a
#                             relative gitdir is dropped (skipped on a git
#                             without --relative-paths).
#  95. Operator's lock     -> an entry someone else locked stays locked with
#                             its reason; this run's own locks are all gone.
#  96. Killed run's lock   -> a prune lock whose pid is dead is released at
#                             the next run; one held by a live pid is not.
#  97. Pull-request head  -> a worktree or branch whose commit only an origin
#                             refs/pull/*/head holds is removed or deleted;
#                             an unpushed one is still kept.
#  98. Dead holder         -> a holder lock whose process is gone is released
#                             and the worktree judged unlocked; a live
#                             holder's lock and a free-text lock stay.
#  99. Dry run, not idle   -> a dry run previews the release and unlocks
#                             nothing; a dead holder's lock on a worktree
#                             written to within IDLE_HOURS stays.
# 100. No lock helper      -> without worktree-lock.py beside it no lock is
#                             judged stale.
# 101. Replaced directory  -> a worktree directory swapped for a copy after
#                             it was judged is kept as changed, outside the
#                             root.
# 102. Dead holder outside -> its lock is released and the worktree removed.
# 103. Main worktree       -> run from a linked checkout, the main worktree is
#                             never judged, listed or removed.
# 104. Husk               -> a directory left without its .git file, which git
#                             annotates prunable, is a prunable row: a live
#                             run drops its registration and keeps the
#                             directory and its files; a locked husk and a
#                             dry run keep the registration.
# 105. Stale HEAD lock     -> a refs/remotes/origin/HEAD.lock a killed git
#                             left blocks nothing while origin's default is
#                             unchanged; once the default moves, the run is
#                             exit 1 naming the lock, origin/HEAD unchanged.
#  34. Recreated config   -> a branch.<name> section recreated after the
#                             deletion is left untouched.
#  35. Reachable, idle      -> a clean worktree whose HEAD an origin branch
#                             holds is removed, detached or on a pushed branch.
#  36. In use               -> a process with its cwd inside keeps it.
#  37. Dirty, idle          -> kept and reported with its changed-file count and
#                             command; nothing touched.
#  38. Locked, idle         -> kept, reported with its lock reason.
#  39. Not idle             -> fresh activity keeps a reachable worktree.
#  40. Unpushed, idle       -> kept and reported with its commit count and push
#                             command.
#  41. No process probe     -> lsof missing keeps it as idle-unknown.
#  43. Dry run              -> the removal is previewed, nothing changes.
#  44-45. Merged path       -> fresh activity or a process inside keeps a clean
#                             merged worktree.
#  46. Fresh edit           -> a tracked file edited now keeps an old worktree.
#  47. Changed at removal   -> a process arriving before the removal keeps it,
#                             in a dry run's preview too (47b).
#  51. Dirty submodule      -> kept.
#  59. Newline path         -> lsof cannot report it faithfully: never idle.
#  60. Other remote         -> a ref of a remote other than origin proves nothing.
#  61. Proof gone           -> reachability re-derived just before removal.
#  62. Gitlink, embedded    -> a dirty gitlink without .gitmodules, and an
#                             embedded repository (untracked, ignored, or below
#                             an untracked directory), keep the worktree.
#  69. Dry/live agreement   -> both judge origin as it is now.
#  71. Force-push           -> a merge dropped before the removal keeps it.
#  72. Credential URL       -> a failed remote command never relays the URL.
#  80. Origin-held branch   -> a branch with no worktree whose tip origin holds
#                             is deleted.
#  81. Unpushed branch      -> idle: reported with count, age and command;
#                             fresh: not-idle; neither is deleted.
#  82. Branch proof         -> a merge dropped before the deletion keeps it.
#  83. Partial lsof         -> an unreadable cwd of a live process: idle-unknown;
#                             a mount lsof could not stat, or an exited
#                             process, is no gap.
#  85. Default changed      -> origin's HEAD naming another branch before the
#                             removal keeps a merged worktree and branch.
#  84. Unreadable subdir    -> the nested-repository walk keeps the worktree.
#
# Run: bash lib/tests/test_prune_worktrees.sh
set -uo pipefail

die() { echo "fatal: $*" >&2; exit 2; }
cleanup() {
  # `ps -p` exits 1 for a pid that is gone and prints nothing on stderr.
  if [[ -n "${SLEEPER:-}" ]] && ps -p "$SLEEPER" >/dev/null; then kill "$SLEEPER" || echo "warn: could not stop sleeper $SLEEPER" >&2; fi
  [[ -n "${TMP:-}" ]] && ! rm -rf "$TMP" && echo "warn: could not remove $TMP" >&2
  return 0
}
pass() { PASS=$((PASS+1)); }
fail() { FAIL=$((FAIL+1)); echo "  ✗ FAIL: $1" >&2; }

# Run a fixture command, stderr captured: on failure the harness stops with
# the command's own words and the command to rerun, never a silent exit.
quiet() { # <what> <command...>
  local what="$1" rc=0; shift
  "$@" 2>"$TMP/quiet.err" || rc=$?
  if (( rc != 0 )); then
    die "${what} (exit ${rc}): $(tr '\n' ' ' < "$TMP/quiet.err") — rerun \`$*\` by hand to see the whole failure"
  fi
}

mk_repo() { # <prefix> -> sets SHARED, SEED, BARE
  local prefix="$1"
  BARE="$TMP/${prefix}.git"
  SEED="$TMP/${prefix}-seed"
  git init -q --bare -b main "$BARE"            || die "git init --bare failed"
  quiet "git clone failed" git clone -q "$BARE" "$SEED"
  printf 'x\n' > "$SEED/f"                      || die "seed write failed"
  git -C "$SEED" -c user.name=t -c user.email=t@t add f  || die "git add failed"
  git -C "$SEED" -c user.name=t -c user.email=t@t commit -q -m c1 || die "git commit failed"
  git -C "$SEED" push -q origin main            || die "git push failed"
  SHARED="$TMP/${prefix}-shared"
  quiet "git clone (shared) failed" git clone -q "$BARE" "$SHARED"
  quiet "git remote set-head failed" git -C "$SHARED" remote set-head origin --auto >/dev/null
  # Every case gets its own worktree root: no case sees another's worktrees.
  ROOT="$TMP/root-${prefix}"
  mkdir -p "$ROOT" || die "cannot create the worktree root $ROOT"
}

add_wt() { # <shared> <branch> <path>  (cut at main)
  quiet "worktree add $2 failed" git -C "$1" worktree add -q -b "$2" "$3" origin/main
}

commit_in() { # <worktree> <file>
  printf 'y\n' > "$1/$2" || die "write $2 failed"
  git -C "$1" -c user.name=t -c user.email=t@t add "$2" || die "git add in $1 failed"
  git -C "$1" -c user.name=t -c user.email=t@t commit -q -m "c-$2" || die "git commit in $1 failed"
}

run() { # <args...>
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 bash "$SCRIPT" "$@" 2>"$TMP/err.$RUN_SEQ")"
  RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
}

# jq-free field readers over $OUT.
removed_paths() { python3 -c 'import json,sys; print("\n".join(r["path"] for r in json.load(sys.stdin)["worktrees_removed"]))' <<<"$OUT"; }
kept_reason() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r["reason"] for r in d["worktrees_kept"] if r["path"]==sys.argv[1]), ""))' "$1" <<<"$OUT"; }
branches_deleted() { python3 -c 'import json,sys; print("\n".join(json.load(sys.stdin)["branches_deleted"]))' <<<"$OUT"; }
branch_kept_reason() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r["reason"] for r in d["branches_kept"] if r["branch"]==sys.argv[1]), ""))' "$1" <<<"$OUT"; }
field() { python3 -c 'import json,sys; print(json.load(sys.stdin)[sys.argv[1]])' "$1" <<<"$OUT"; }
mentions_path() { python3 -c 'import json,sys; d=json.load(sys.stdin); sys.exit(0 if any(r["path"]==sys.argv[1] for r in d["worktrees_kept"]+d["worktrees_removed"]) else 1)' "$1" <<<"$OUT"; }
has_branch() { # <shared> <branch> -> 0 present, 1 absent; a git error aborts the harness
  local rc=0
  git -C "$1" show-ref --verify --quiet "refs/heads/$2" || rc=$?
  case "$rc" in 0) return 0 ;; 1) return 1 ;; *) die "git show-ref failed (exit $rc) for $2 in $1" ;; esac
}
# Echo `unlocked`, or `locked:<reason>`, for the registered <path>; a missing
# registration or a failed read aborts the harness.
lock_of() { # <shared> <path>
  local snap="$TMP/lock-of.snap"
  git -C "$1" worktree list --porcelain -z >"$snap" || die "git worktree list failed in $1"
  python3 - "$snap" "$2" <<'PY' || die "lock_of: $2 is not registered"
import sys
raw = open(sys.argv[1], "rb").read().decode("utf-8", "surrogateescape")
state, found = None, False
for field in raw.split("\0"):
    if field.startswith("worktree "):
        found = field[len("worktree "):] == sys.argv[2]
        if found:
            state = "unlocked"
    elif found and field == "locked":
        state = "locked:"
    elif found and field.startswith("locked "):
        state = "locked:" + field[len("locked "):]
if state is None:
    sys.exit(1)
print(state)
PY
}

listed() { # <shared> <path>  -> 0 listed, 1 not listed; a tool failure aborts the harness
  local inventory rc=0
  inventory="$(git -C "$1" worktree list --porcelain)" || die "git worktree list failed in $1"
  grep -qxF "worktree $2" <<<"$inventory" || rc=$?
  case "$rc" in 0) return 0 ;; 1) return 1 ;; *) die "grep failed (exit $rc) reading the worktree inventory" ;; esac
}


# Age a worktree: its directory and its gitdir's HEAD, index and logs/HEAD all
# last written on 2020-01-01. IDLE_NOW is nine days later, fixed.
IDLE_NOW=1578614400
age_wt() { # <worktree>
  local gitdir f
  gitdir="$(git -C "$1" rev-parse --absolute-git-dir)" || die "rev-parse --absolute-git-dir failed in $1"
  for f in "$gitdir/HEAD" "$gitdir/index" "$gitdir/logs/HEAD"; do
    if [[ -e "$f" ]]; then TZ=UTC touch -t 202001010000 "$f" || die "touch $f failed"; fi
  done
  TZ=UTC find "$1" -path "$1/.git" -prune -o -exec touch -h -t 202001010000 {} + || die "touch the files of $1 failed"
}
idle_run() { # <extra env...> -- runs the script on $SHARED with the fixed clock
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_NOW="$IDLE_NOW" "$@" bash "$SCRIPT" "$SHARED" "${IDLE_ARGS[@]+"${IDLE_ARGS[@]}"}" 2>"$TMP/err.$RUN_SEQ")"
  RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
}



# Start a background process whose cwd is <dir>, and return only once it is
# there: the child writes its physical cwd into a FIFO after the cd, then
# execs sleep; the harness's read of that FIFO returns exactly then, with no
# polling and no deadline. The process is registered with the fake lsof.
start_sleeper() { # <dir>
  local want ready="$TMP/sleeper.ready" got
  want="$(cd "$1" && pwd -P && printf x)" || die "cannot resolve the sleeper's directory $1"
  want="${want%x}"; want="${want%$'\n'}"
  rm -f "$ready" || die "cannot clear the sleeper's FIFO $ready"
  mkfifo "$ready" || die "mkfifo $ready failed"
  (
    if cd "$1"; then
      { pwd -P; printf x; } > "$ready"
      exec sleep 3600
    fi
    printf 'cd-failed' > "$ready"
  ) &
  SLEEPER=$!
  got="$(cat "$ready")" || die "cannot read the sleeper's FIFO $ready"
  [[ "$got" == *x ]] || die "the sleeper could not enter $1: $got"
  got="${got%x}"; got="${got%$'\n'}"
  [[ "$got" == "$want" ]] || die "the sleeper reported cwd '$got', not '$want'"
  # Registered with the fake probe; a path it cannot hold on one line is one
  # the script refuses to match before probing at all.
  if [[ "$want" != *$'\n'* ]]; then
    printf '%s %s\n' "$SLEEPER" "$want" >> "$FAKE_LSOF_CWDS" || die "cannot register the sleeper with the fake lsof"
  fi
}

kept_field() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r.get(sys.argv[2], "") for r in d["worktrees_kept"] if r["path"]==sys.argv[1]), ""))' "$1" "$2" <<<"$OUT"; }
# 0 when the backup at <dir> holds untracked <file> in its stash commit.
backup_has_untracked() { # <shared> <dir> <file>
  local ref
  ref="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["stash_ref"] or "")' "$2/manifest.json" 2>/dev/null)" || return 1
  [[ -n "$ref" ]] && git -C "$1" cat-file -e "${ref}^3:$3" 2>/dev/null
}
dir_mode() { python3 -c 'import os,stat,sys; print(oct(stat.S_IMODE(os.stat(sys.argv[1]).st_mode))[2:])' "$1"; }
removed_backup() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r.get("backup") or "" for r in d["worktrees_removed"] if r["path"]==sys.argv[1]), ""))' "$1" <<<"$OUT"; }
removed_head() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r["head"] for r in d["worktrees_removed"] if r["path"]==sys.argv[1]), ""))' "$1" <<<"$OUT"; }
released_paths() { python3 -c 'import json,sys; print("\n".join(r["path"] for r in json.load(sys.stdin)["locks_released"]))' <<<"$OUT"; }
# Echo the pid of a process that has already exited.
dead_pid() {
  local pid
  bash -c 'exit 0' &
  pid=$!
  wait "$pid" || die "the short-lived process $pid failed"
  printf '%s' "$pid"
}
lock_reason_of() { python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r.get("lock_reason") or "" for r in d["worktrees_kept"] if r["path"]==sys.argv[1]), ""))' "$1" <<<"$OUT"; }
# An lsof stand-in: silent until its <n>th call, then reporting a process
# working inside <path>.
lsof_turns_busy() { # <dir> <n> <path>
  mkdir -p "$1" || die "mkdir $1 failed"
  # shellcheck disable=SC2016  # The stand-in's $(...) must run in the stand-in, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nprintf x >> %q\nif (( $(wc -c < %q) >= %s )); then printf "p1\\0\\nfcwd\\0n%%s\\0\\n" %q; fi\n' \
    "$1/calls" "$1/calls" "$2" "$3" > "$1/lsof" || die "write lsof stand-in failed"
  chmod +x "$1/lsof" || die "chmod lsof stand-in failed"
}

# Stop the background sleeper: SIGTERM, then its exit status must be 143
# (128 + SIGTERM); anything else means the fixture did not behave as assumed.
stop_sleeper() {
  local st=0
  kill "$SLEEPER" || die "could not stop the sleeper $SLEEPER"
  wait "$SLEEPER" || st=$?
  case "$st" in
    143) SLEEPER=""; : > "$FAKE_LSOF_CWDS" || die "cannot clear the fake lsof's records" ;;
    *) die "the sleeper $SLEEPER ended with status $st, not 143 (SIGTERM)" ;;
  esac
}
# The process probe every run uses: a stand-in for lsof that prints one
# NUL-framed cwd record per "<pid> <cwd>" line of $FAKE_LSOF_CWDS and nothing
# else, so the host's own process table never reaches a test. A case that
# needs a process inside a worktree registers it there; a case exercising the
# probe's failure modes names its own stand-in through PRUNE_LSOF.
write_fake_lsof() { # <path>
  mkdir -p "$(dirname "$1")" || die "mkdir for the fake lsof failed"
  cat > "$1" <<'SH' || die "write the fake lsof failed"
#!/usr/bin/env bash
set -euo pipefail
list="${FAKE_LSOF_CWDS:-}"
if [[ -z "$list" || ! -s "$list" ]]; then exit 0; fi
while IFS=' ' read -r pid cwd; do
  printf 'p%s\0\nfcwd\0n%s\0\n' "$pid" "$cwd"
done < "$list"
SH
  chmod +x "$1" || die "chmod the fake lsof failed"
}

main() {
  PASS=0; FAIL=0; RUN_SEQ=0
  SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../skills/release/lib" && pwd)/prune-worktrees.sh"
  [[ -f "$SCRIPT" ]] || die "script not found: $SCRIPT"
  TMP="$(mktemp -d)" || die "mktemp failed"
  # The script reports physical paths; macOS mktemp hands out a symlinked /var.
  TMP="$(cd "$TMP" && pwd -P)" || die "resolve TMP failed"
  trap cleanup EXIT
  # The operator's git config never reaches the script under test: no global
  # identity, as on a CI runner, so every commit the script writes must carry
  # its own. Fixtures pass theirs with -c.
  : > "$TMP/gitconfig" || die "cannot create an empty global git config"
  export GIT_CONFIG_GLOBAL="$TMP/gitconfig" GIT_CONFIG_NOSYSTEM=1
  write_fake_lsof "$TMP/fake-lsof/lsof"
  export PRUNE_LSOF="$TMP/fake-lsof/lsof" FAKE_LSOF_CWDS="$TMP/fake-lsof/cwds"
  # Backups go to the case's temp tree, never the operator's real backup root.
  export PRUNE_BACKUP_ROOT="$TMP/backups"
  ROOT="$TMP/worktrees"
  mkdir -p "$ROOT" || die "mkdir root failed"
  real_git="$(command -v git)" || die "git not found on PATH — install git to run these tests"

  # --- 1, 3, 4, 5, 6, 7, 9, 10 share one repo: one run decides them all.
  mk_repo one
  add_wt "$SHARED" review/merged "$ROOT/one-merged"
  add_wt "$SHARED" test/unmerged "$ROOT/one-unmerged"; commit_in "$ROOT/one-unmerged" u
  add_wt "$SHARED" test/untracked "$ROOT/one-untracked"; printf 'z\n' > "$ROOT/one-untracked/scratch" || die "write failed"
  git -C "$SHARED" config status.showUntrackedFiles no || die "config failed"
  add_wt "$SHARED" test/modified "$ROOT/one-modified"; printf 'changed\n' > "$ROOT/one-modified/f" || die "write failed"
  local detached="$ROOT/One ..DETACHED_lock"
  quiet "detached add failed" git -C "$SHARED" worktree add -q --detach "$detached" origin/main
  commit_in "$detached" d
  add_wt "$SHARED" test/locked "$ROOT/one-locked"; git -C "$SHARED" worktree lock "$ROOT/one-locked" || die "lock failed"
  git -C "$SHARED" branch --no-track merged-no-wt origin/main || die "branch failed"
  git -C "$SHARED" branch --no-track unmerged-no-wt origin/main || die "branch failed"
  quiet "scratch add failed" git -C "$SHARED" worktree add -q "$TMP/one-scratch" unmerged-no-wt
  commit_in "$TMP/one-scratch" w
  git -C "$SHARED" worktree remove "$TMP/one-scratch" || die "scratch remove failed"

  run "$SHARED"
  echo "1. merged + clean worktree is removed and its branch deleted"
  if (( RC == 0 )) && [[ "$(removed_paths)" == *"$ROOT/one-merged"* ]] && [[ ! -e "$ROOT/one-merged" ]] && ! has_branch "$SHARED" review/merged; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  echo "3. an idle worktree with unpushed commits is kept with reason unpushed"
  if [[ "$(kept_reason "$ROOT/one-unmerged")" == unpushed ]] && [[ -d "$ROOT/one-unmerged" ]] && has_branch "$SHARED" test/unmerged; then pass; else fail "out=$OUT"; fi
  local bk4 bk5
  bk4="$(removed_backup "$ROOT/one-untracked")"; bk5="$(removed_backup "$ROOT/one-modified")"
  echo "4. an untracked file in a merged worktree is backed up, then the worktree removed, even with status.showUntrackedFiles=no"
  if [[ -n "$bk4" && -f "$bk4/manifest.json" ]] && backup_has_untracked "$SHARED" "$bk4" scratch && ! listed "$SHARED" "$ROOT/one-untracked" \
    && [[ "$(dir_mode "$bk4")" == 700 ]]; then pass; else fail "untracked backup: out=$OUT err=$ERRTEXT"; fi
  echo "5. a modified file in a merged worktree is stashed into the backup, then the worktree removed"
  if [[ -n "$bk5" ]] && ! listed "$SHARED" "$ROOT/one-modified" \
    && [[ "$(git -C "$SHARED" show "$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["stash_ref"])' "$bk5/manifest.json"):f")" == changed ]] \
    && [[ -z "$(git -C "$SHARED" stash list)" ]]; then pass; else fail "modified backup: out=$OUT err=$ERRTEXT"; fi
  echo "5b. a merged clean worktree needs no backup"
  if [[ -z "$(removed_backup "$ROOT/one-merged")" ]]; then pass; else fail "clean backup: out=$OUT"; fi
  echo "6. a detached worktree holding an unpushed commit is kept"
  if [[ "$(kept_reason "$detached")" == unpushed ]] && [[ -d "$detached" ]]; then pass; else fail "out=$OUT"; fi
  echo "7. locked worktree is kept"
  if [[ "$(kept_reason "$ROOT/one-locked")" == locked ]] && [[ -d "$ROOT/one-locked" ]]; then pass; else fail "out=$OUT"; fi
  echo "9. the shared checkout is never listed and the default branch survives"
  if ! mentions_path "$SHARED" && has_branch "$SHARED" main && [[ "$(field default_branch)" == main ]]; then pass; else fail "out=$OUT"; fi
  echo "10. merged branch without a worktree is deleted; unmerged one is kept"
  if [[ "$(branches_deleted)" == *merged-no-wt* ]] && ! has_branch "$SHARED" merged-no-wt && [[ "$(branch_kept_reason unmerged-no-wt)" == unpushed ]] && has_branch "$SHARED" unmerged-no-wt; then pass; else fail "out=$OUT"; fi

  echo "6b. the detached rescue command suggests a valid branch from the directory name"
  local rescue=chore/rescue-one-detached-lock tip command
  tip="$(git -C "$detached" rev-parse HEAD)" || die "cannot read detached HEAD"
  command="$(kept_field "$detached" command)" || die "cannot read rescue command"
  if [[ "$command" == *"switch -c $rescue &&"* ]]; then pass; else fail "command=$command"; fi
  echo "6c. a branch named chore leaves the rescue command runnable in another namespace"
  git -C "$SHARED" branch chore main || die "cannot reserve chore"
  run "$SHARED" --only "$detached"
  command="$(kept_field "$detached" command)" || die "cannot read rescue command"
  rescue=chore-2/rescue-one-detached-lock
  if (( RC == 0 )) && [[ "$command" == *"switch -c $rescue &&"* ]]; then pass; else fail "command=$command"; fi
  echo "6d. the command pushes the detached commit under a fresh name on collision"
  git -C "$SHARED" branch "$rescue" main || die "cannot reserve rescue branch"
  run "$SHARED" --only "$detached"
  command="$(kept_field "$detached" command)" || die "cannot read rescue command"
  if (( RC == 0 )) && [[ -n "$command" ]] && bash -c "$command" \
    && [[ "$(git -C "$BARE" rev-parse "refs/heads/$rescue-${tip:0:8}")" == "$tip" ]]; then
    pass; else fail "command=$command out=$OUT err=$ERRTEXT"; fi

  # --- 2. merged via origin: commit on a branch, land it on origin main, prune.
  mk_repo two
  add_wt "$SHARED" feat/landed "$ROOT/two-landed"; commit_in "$ROOT/two-landed" landed
  git -C "$ROOT/two-landed" push -q origin feat/landed || die "push failed"
  git -C "$SEED" fetch -q origin || die "seed fetch failed"
  git -C "$SEED" -c user.name=t -c user.email=t@t merge -q --no-ff origin/feat/landed -m merge || die "seed merge failed"
  git -C "$SEED" push -q origin main || die "seed push failed"
  run "$SHARED"
  echo "2. a branch landed on origin's default branch is removed after the fetch"
  if (( RC == 0 )) && [[ "$(removed_paths)" == *"$ROOT/two-landed"* ]] && ! has_branch "$SHARED" feat/landed; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 2b. squash-merged, never pushed: landed-proof's tree-equal step proves it.
  mk_repo squash
  add_wt "$SHARED" feat/squashed "$ROOT/squash-wt"; commit_in "$ROOT/squash-wt" sq
  add_wt "$SHARED" feat/partial "$ROOT/squash-partial"; commit_in "$ROOT/squash-partial" sq; commit_in "$ROOT/squash-partial" extra
  quiet "branch-only add failed" git -C "$SHARED" branch --no-track feat/branchonly origin/main
  quiet "branch-only worktree failed" git -C "$SHARED" worktree add -q "$TMP/squash-bo" feat/branchonly
  commit_in "$TMP/squash-bo" sq
  quiet "branch-only worktree remove failed" git -C "$SHARED" worktree remove "$TMP/squash-bo"
  # The squash commit carries its own message, so it can never be the same
  # commit object as the worktrees' (same tree, parent and second otherwise).
  printf 'y\n' > "$SEED/sq" || die "write seed sq failed"
  git -C "$SEED" -c user.name=t -c user.email=t@t add sq || die "seed add failed"
  git -C "$SEED" -c user.name=t -c user.email=t@t commit -q -m "squash of feat/squashed" || die "seed commit failed"
  git -C "$SEED" push -q origin main || die "seed push failed"
  run "$SHARED"
  echo "2b. a squash-merged worktree that origin never held is backed up (HEAD kept), removed, and its branch deleted"
  local bk2b; bk2b="$(removed_backup "$ROOT/squash-wt")"
  if (( RC == 0 )) && [[ "$(removed_paths)" == *"$ROOT/squash-wt"* ]] && ! has_branch "$SHARED" feat/squashed \
    && [[ -n "$bk2b" ]] && ! git -C "$SHARED" merge-base --is-ancestor "$(git -C "$SHARED" for-each-ref --format='%(objectname)' 'refs/worktree-backups/*/head')" origin/main; then pass; else fail "squash worktree: rc=$RC out=$OUT err=$ERRTEXT"; fi
  echo "2c. a squash-merged branch with no worktree is deleted"
  if [[ "$(branches_deleted)" == *feat/branchonly* ]] && ! has_branch "$SHARED" feat/branchonly; then pass; else fail "squash branch: out=$OUT"; fi
  echo "2d. a worktree with one commit beyond the squash is kept as unpushed"
  if [[ "$(kept_reason "$ROOT/squash-partial")" == unpushed ]] && has_branch "$SHARED" feat/partial; then pass; else fail "partial squash: out=$OUT"; fi

  # --- 2e-2i. review guards: kept even though origin holds every commit.
  mk_repo guards
  add_wt "$SHARED" review/picking "$ROOT/guards-op"
  git -C "$ROOT/guards-op" rev-parse HEAD > "$(git -C "$ROOT/guards-op" rev-parse --git-path CHERRY_PICK_HEAD)" || die "write CHERRY_PICK_HEAD failed"
  add_wt "$SHARED" review/key "$ROOT/guards-key"
  printf 'k\n' > "$ROOT/guards-key/id_ed25519" || die "write key failed"
  add_wt "$SHARED" review/env "$ROOT/guards-env"
  printf '.env\n.env.example\n' >> "$(git -C "$SHARED" rev-parse --path-format=absolute --git-common-dir)/info/exclude" || die "write exclude failed"
  printf 'S=1\n' > "$ROOT/guards-env/.env" || die "write .env failed"
  add_wt "$SHARED" review/template "$ROOT/guards-template"
  printf 'S=\n' > "$ROOT/guards-template/.env.example" || die "write .env.example failed"
  local fakehome="$TMP/guards-home"
  mkdir -p "$fakehome/Library/Mobile Documents" || die "mkdir fake iCloud failed"
  quiet "cloud worktree add failed" git -C "$SHARED" worktree add -q -b review/cloud "$fakehome/Library/Mobile Documents/wt" origin/main
  quiet "locked cloud worktree add failed" git -C "$SHARED" worktree add -q -b review/cloud-locked "$fakehome/Library/Mobile Documents/locked" origin/main
  quiet "lock cloud worktree failed" git -C "$SHARED" worktree lock --reason "held elsewhere" "$fakehome/Library/Mobile Documents/locked"
  # A registered path that became a symlink into iCloud after it was added;
  # git lists it by its resolved path.
  quiet "linked worktree add failed" git -C "$SHARED" worktree add -q -b review/linked "$ROOT/guards-link" origin/main
  mv "$ROOT/guards-link" "$fakehome/Library/Mobile Documents/moved" || die "move into fake iCloud failed"
  ln -s "$fakehome/Library/Mobile Documents/moved" "$ROOT/guards-link" || die "symlink failed"
  HOME="$fakehome" run "$SHARED"
  echo "2e. a worktree with a cherry-pick in progress is kept as operation-in-progress"
  if [[ "$(kept_reason "$ROOT/guards-op")" == operation-in-progress && "$(kept_field "$ROOT/guards-op" operation)" == cherry-pick ]] && [[ -d "$ROOT/guards-op" ]]; then pass; else fail "operation: out=$OUT err=$ERRTEXT"; fi
  echo "2f. an untracked SSH private key keeps the worktree for review, named not read"
  if [[ "$(kept_reason "$ROOT/guards-key")" == credential-files && "$(kept_field "$ROOT/guards-key" credential_files)" == *id_ed25519* ]] && [[ -f "$ROOT/guards-key/id_ed25519" ]]; then pass; else fail "key: out=$OUT"; fi
  echo "2g. an ignored .env keeps an otherwise clean worktree for review"
  if [[ "$(kept_reason "$ROOT/guards-env")" == credential-files ]] && [[ -f "$ROOT/guards-env/.env" ]]; then pass; else fail "env: out=$OUT"; fi
  echo "2h. an ignored .env.example alone does not keep the worktree"
  if [[ "$(removed_paths)" == *"$ROOT/guards-template"* ]]; then pass; else fail "template: out=$OUT"; fi
  echo "2i. worktrees inside iCloud, directly, through a symlink or locked, are classified cloud-storage first and untouched"
  if [[ "$(kept_reason "$fakehome/Library/Mobile Documents/wt")" == cloud-storage && "$(kept_reason "$fakehome/Library/Mobile Documents/moved")" == cloud-storage ]] \
    && [[ -d "$fakehome/Library/Mobile Documents/wt" && -d "$fakehome/Library/Mobile Documents/moved" ]] && has_branch "$SHARED" review/cloud \
    && has_branch "$SHARED" review/linked && [[ "$(kept_reason "$fakehome/Library/Mobile Documents/locked")" == cloud-storage ]]; then pass; else fail "cloud: out=$OUT err=$ERRTEXT"; fi

  # --- 2j-2l. backups: a dry run plans without writing; too large keeps the worktree.
  mk_repo backups
  add_wt "$SHARED" review/drydirty "$ROOT/backups-dry"; printf 'note\n' > "$ROOT/backups-dry/note" || die "write note failed"
  local before_backups; before_backups="$(find "$PRUNE_BACKUP_ROOT" -name manifest.json 2>/dev/null | wc -l | tr -d ' ')"
  run "$SHARED" --dry-run
  echo "2j. a dry run marks the backup as planned and writes none"
  if (( RC == 0 )) && [[ "$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((r.get("backup_planned") for r in d["worktrees_removed"] if r["path"]==sys.argv[1]), ""))' "$ROOT/backups-dry" <<<"$OUT")" == True ]] \
    && [[ "$(find "$PRUNE_BACKUP_ROOT" -name manifest.json 2>/dev/null | wc -l | tr -d ' ')" == "$before_backups" ]] && listed "$SHARED" "$ROOT/backups-dry"; then pass; else fail "dry backup: out=$OUT err=$ERRTEXT"; fi
  add_wt "$SHARED" review/huge "$ROOT/backups-huge"
  dd if=/dev/zero of="$ROOT/backups-huge/huge.bin" bs=1048576 count=51 2>/dev/null || die "write huge.bin failed"
  run "$SHARED"
  echo "2k. a merged worktree whose untracked files exceed the backup limits is kept as backup-too-large"
  if [[ "$(kept_reason "$ROOT/backups-huge")" == backup-too-large && "$(kept_field "$ROOT/backups-huge" untracked_files)" == 1 ]] \
    && [[ -f "$ROOT/backups-huge/huge.bin" ]]; then pass; else fail "too large: out=$OUT err=$ERRTEXT"; fi
  echo "2l. the backup of a dirty worktree restores it with its files"
  local bk2l; bk2l="$(removed_backup "$ROOT/backups-dry")"
  if [[ -n "$bk2l" ]] && quiet "restore failed" python3 "$(dirname "$SCRIPT")/../worktree-backup.py" restore "$bk2l" \
    && [[ "$(cat "$ROOT/backups-dry/note")" == note ]] && listed "$SHARED" "$ROOT/backups-dry"; then pass; else fail "restore: bk=$bk2l out=$OUT err=$ERRTEXT"; fi

  # --- 2m. a write between the backup and the removal: git refuses, the work goes back.
  mk_repo latewrite
  local lw="$ROOT/late-wt"
  add_wt "$SHARED" review/late "$lw"; printf 'mine\n' > "$lw/mine" || die "write mine failed"
  mkdir -p "$TMP/shim2m" || die "mkdir shim2m failed"
  # shellcheck disable=SC2016  # "$*" must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nif [[ "$*" == *"worktree remove"* ]]; then printf "late\\n" > %q; fi\nexec %q "$@"\n' \
    "$lw/late" "$real_git" > "$TMP/shim2m/git" || die "shim2m write failed"
  chmod +x "$TMP/shim2m/git" || die "chmod shim2m failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim2m:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "2m. a file written after the backup makes git refuse the removal; the backed-up work is put back and the worktree kept"
  if [[ "$(kept_reason "$lw")" == changed ]] && listed "$SHARED" "$lw" && [[ "$(cat "$lw/mine")" == mine && "$(cat "$lw/late")" == late ]] \
    && [[ "$ERRTEXT" == *"its work is back in place"* ]]; then pass; else fail "late write: out=$OUT err=$ERRTEXT"; fi

  # --- 2n. an ignored file written after the backup: verify keeps the worktree.
  mk_repo lateignored
  local li="$ROOT/late-ignored"
  add_wt "$SHARED" review/lateignored "$li"; printf 'mine\n' > "$li/mine" || die "write mine failed"
  printf '*.log\n' >> "$(git -C "$SHARED" rev-parse --path-format=absolute --git-common-dir)/info/exclude" || die "exclude failed"
  # The process probe after the backup (its manifest exists) writes an
  # ignored file: after verify's snapshot, before verify runs.
  mkdir -p "$TMP/lsof2n" || die "mkdir lsof2n failed"
  # shellcheck disable=SC2016  # "$@" must expand in the wrapper, not here.
  printf '#!/usr/bin/env bash\nif [[ ! -e %q ]] && compgen -G %q >/dev/null; then printf "late\\n" > %q; fi\nexec %q "$@"\n' \
    "$li/late.log" "$PRUNE_BACKUP_ROOT/lateignored-shared/*/manifest.json" "$li/late.log" "$PRUNE_LSOF" > "$TMP/lsof2n/lsof" || die "lsof2n write failed"
  chmod +x "$TMP/lsof2n/lsof" || die "chmod lsof2n failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PRUNE_LSOF="$TMP/lsof2n/lsof" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "2n. an ignored file written after the backup keeps the worktree, its work put back"
  if [[ "$(kept_reason "$li")" == changed ]] && [[ "$(cat "$li/mine")" == mine && "$(cat "$li/late.log")" == late ]] \
    && [[ "$ERRTEXT" == *"ignored files included"* ]]; then pass; else fail "late ignored: out=$OUT err=$ERRTEXT"; fi

  # --- 2o. a FIFO in a dirty merged worktree: no backup can hold it, so it is kept untouched.
  mk_repo special
  local sp="$ROOT/special-wt"
  add_wt "$SHARED" review/special "$sp"; printf 'mine\n' > "$sp/mine" || die "write mine failed"
  mkfifo "$sp/pipe" || die "mkfifo failed"
  local spc="$ROOT/special-clean"
  add_wt "$SHARED" review/special-clean "$spc"; mkfifo "$spc/sock" || die "mkfifo clean failed"
  run "$SHARED"
  echo "2o. a dirty worktree holding a FIFO is kept as special-files, its work untouched"
  if [[ "$(kept_reason "$sp")" == special-files && "$(kept_field "$sp" special_entries)" == *pipe* ]] \
    && [[ -p "$sp/pipe" && "$(cat "$sp/mine")" == mine ]]; then pass; else fail "special: out=$OUT err=$ERRTEXT"; fi
  echo "2o2. a clean merged worktree whose only extra entry is a FIFO is kept as special-files"
  if [[ "$(kept_reason "$spc")" == special-files ]] && [[ -p "$spc/sock" ]] && listed "$SHARED" "$spc"; then pass; else fail "special only: out=$OUT err=$ERRTEXT"; fi

  # --- 2p. TERM right after the removal: the exit trap points to restore, which brings it back.
  mk_repo termafter
  local ta="$ROOT/term-wt"
  add_wt "$SHARED" review/term "$ta"; printf 'mine\n' > "$ta/mine" || die "write mine failed"
  mkdir -p "$TMP/shim2p" || die "mkdir shim2p failed"
  # shellcheck disable=SC2016  # "$*", $PPID and $rc must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nrc=0\n%q "$@" || rc=$?\nif [[ "$*" == *"worktree remove"* ]]; then kill -TERM "$PPID"; fi\nexit "$rc"\n' \
    "$real_git" > "$TMP/shim2p/git" || die "shim2p write failed"
  chmod +x "$TMP/shim2p/git" || die "chmod shim2p failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim2p:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  local bk2p
  bk2p="$(sed -n 's/.*its work is in \(.*\) — `python3 .* restore .*/\1/p' <<<"$ERRTEXT" | head -n 1)"
  echo "2p. TERM right after the removal names restore, and restore brings the work back"
  if (( RC == 143 )) && [[ ! -e "$ta" && -n "$bk2p" ]] && [[ "$ERRTEXT" == *"restore $bk2p"* ]] \
    && quiet "restore 2p failed" python3 "$(dirname "$SCRIPT")/../worktree-backup.py" restore "$bk2p" \
    && [[ "$(cat "$ta/mine")" == mine ]]; then pass; else fail "term after: rc=$RC bk=$bk2p err=$ERRTEXT"; fi

  # --- 2q. a backup past 30 days is deleted by the run and reported.
  mk_repo expiry
  local ex="$ROOT/expiry-wt" exroot="$TMP/expiry-backups" exdir
  add_wt "$SHARED" review/expiry "$ex"; printf 'old\n' > "$ex/old" || die "write old failed"
  exdir="$(PRUNE_BACKUP_ROOT="$exroot" python3 "$(dirname "$SCRIPT")/../worktree-backup.py" create "$SHARED" "$ex" --branch review/expiry --head "$(git -C "$ex" rev-parse HEAD)" \
    | python3 -c 'import json,sys; print(json.load(sys.stdin)["dir"])')" || die "backup for 2q failed"
  git -C "$ex" stash apply -q --index "$(git -C "$SHARED" rev-parse "refs/worktree-backups/$(basename "$exdir")/stash")" || die "reapply for 2q failed"
  # A fixed clock: the backup is stamped 2026-01-01 and judged from there.
  python3 -c 'import json,sys; p=sys.argv[1]; m=json.load(open(p)); m["created"]="2026-01-01T00:00:00Z"; json.dump(m, open(p, "w"))' "$exdir/manifest.json" || die "stamp 2q failed"
  local fixed=1767225600
  PRUNE_BACKUP_ROOT="$exroot" PRUNE_NOW="$(( fixed + 30 * 86400 - 1 ))" run "$SHARED" --dry-run
  local dry_expired; dry_expired="$(field backups_expired)"
  PRUNE_BACKUP_ROOT="$exroot" PRUNE_NOW="$(( fixed + 30 * 86400 ))" run "$SHARED"
  echo "2q. a backup 30 days old is deleted with its refs and stash entry, and reported; a second younger stays"
  if [[ "$dry_expired" == "[]" && "$(field backups_expired)" == *"$exdir"* && ! -e "$exdir" ]] \
    && [[ -z "$(git -C "$SHARED" for-each-ref "refs/worktree-backups/$(basename "$exdir")")" ]] \
    && ! grep -q "worktree-backup $(basename "$exdir")" <<<"$(git -C "$SHARED" stash list --format=%gs)"; then pass; else fail "expiry: out=$OUT err=$ERRTEXT"; fi

  # --- 2r. --only judges one worktree and leaves every other decision alone.
  mk_repo only
  add_wt "$SHARED" review/only-a "$ROOT/only-a"; add_wt "$SHARED" review/only-b "$ROOT/only-b"
  quiet "only branch failed" git -C "$SHARED" branch --no-track merged-only origin/main
  run "$SHARED" --only "$ROOT/only-a"
  echo "2r. --only removes just that worktree; other worktrees and branch-only branches stay unjudged"
  if (( RC == 0 )) && ! listed "$SHARED" "$ROOT/only-a" && listed "$SHARED" "$ROOT/only-b" && has_branch "$SHARED" merged-only \
    && ! mentions_path "$ROOT/only-b" && ! has_branch "$SHARED" review/only-a && has_branch "$SHARED" review/only-b; then pass; else fail "only: rc=$RC out=$OUT err=$ERRTEXT"; fi
  run "$SHARED" --only "$TMP"
  echo "2r2. --only on a path that is no linked worktree is a failed row, nothing judged"
  if (( RC == 2 )) && listed "$SHARED" "$ROOT/only-b" && [[ "$OUT" == *"not a linked worktree"* ]]; then pass; else fail "only stray: rc=$RC out=$OUT err=$ERRTEXT"; fi
  run "$SHARED" --only
  echo "2r3. --only without a path is usage, exit 1"
  if (( RC == 1 )) && [[ -z "$OUT" && "$ERRTEXT" == *usage* ]]; then pass; else fail "only usage: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 8. outside the root: the same predicate as inside it.
  mk_repo eight
  quiet "outside add failed" git -C "$SHARED" worktree add -q -b review/outside "$TMP/eight-outside" origin/main
  quiet "outside dirty add failed" git -C "$SHARED" worktree add -q -b review/outside-dirty "$TMP/eight-dirty" origin/main
  printf 'scratch\n' > "$TMP/eight-dirty/scratch" || die "write eight-dirty scratch failed"
  run "$SHARED"
  echo "8. merged worktrees outside the root are removed, a dirty one after its backup"
  if (( RC == 0 )) && grep -qxF "$TMP/eight-outside" <<<"$(removed_paths)" && ! listed "$SHARED" "$TMP/eight-outside" \
    && ! has_branch "$SHARED" review/outside \
    && backup_has_untracked "$SHARED" "$(removed_backup "$TMP/eight-dirty")" scratch && ! listed "$SHARED" "$TMP/eight-dirty"; then
    pass; else fail "outside root: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 11. dry run.
  mk_repo eleven
  add_wt "$SHARED" review/dry "$ROOT/eleven-dry"
  git -C "$SHARED" branch --no-track dry-no-wt origin/main || die "branch failed"
  run "$SHARED" --dry-run
  echo "11. dry run reports the decisions and changes nothing"
  if (( RC == 0 )) && [[ "$(field dry_run)" == True ]] && [[ "$(removed_paths)" == *"$ROOT/eleven-dry"* ]] && [[ "$(branches_deleted)" == *dry-no-wt* ]] && [[ -d "$ROOT/eleven-dry" ]] && has_branch "$SHARED" review/dry && has_branch "$SHARED" dry-no-wt; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 12. stale metadata.
  mk_repo twelve
  add_wt "$SHARED" review/gone "$ROOT/twelve-gone"
  rm -rf "$ROOT/twelve-gone" || die "rm failed"
  run "$SHARED"
  echo "12. a hand-deleted worktree's metadata is pruned and its merged branch deleted in the same run"
  if (( RC == 0 )) && ! listed "$SHARED" "$ROOT/twelve-gone" && [[ "$(kept_reason "$ROOT/twelve-gone")" == prunable ]] && [[ "$(branches_deleted)" == *review/gone* ]] && ! has_branch "$SHARED" review/gone; then pass; else fail "rc=$RC out=$OUT"; fi

  # --- 13. foreign worktree under the root.
  mk_repo thirteen
  local foreign_shared="$SHARED"
  mk_repo other
  add_wt "$SHARED" review/other "$ROOT/thirteen-other"
  run "$foreign_shared"
  echo "13. another repository's worktree under the root is untouched"
  if (( RC == 0 )) && [[ -d "$ROOT/thirteen-other" ]] && [[ "$OUT" != *thirteen-other* ]]; then pass; else fail "rc=$RC out=$OUT"; fi

  # --- 15. an unreachable origin is a precondition failure: nothing is judged from stale refs.
  mk_repo fifteen
  add_wt "$SHARED" review/stale "$ROOT/fifteen-stale"
  git -C "$SHARED" remote set-url origin "$TMP/nowhere.git" || die "set-url failed"
  run "$SHARED"
  echo "15. a failed fetch is exit 1 with no JSON and the merged worktree untouched"
  if (( RC == 1 )) && [[ -z "$OUT" ]] && [[ "$ERRTEXT" == *"stale refs"* ]] && [[ -d "$ROOT/fifteen-stale" ]] && has_branch "$SHARED" review/stale; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 16. a merge-base tool failure is a failed row on stderr and stdout, exit 2, never "unmerged".
  mk_repo sixteen
  add_wt "$SHARED" review/broken "$ROOT/sixteen-broken"
  git -C "$SHARED" symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/vanished || die "symbolic-ref failed"
  git -C "$SEED" push -q origin main:refs/heads/vanished || die "push vanished failed"
  git -C "$SEED" symbolic-ref HEAD refs/heads/vanished || die "seed symbolic-ref failed"
  git -C "$BARE" symbolic-ref HEAD refs/heads/vanished || die "bare HEAD failed"
  git -C "$SHARED" fetch -q origin || die "fetch failed"
  # origin's default is now `vanished`; a git shim makes merge-base itself fail
  # (exit 128), the tool failure this case is about.
  mkdir -p "$TMP/shim" || die "mkdir shim failed"
  cat > "$TMP/shim/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in *merge-base*) echo "fatal: simulated merge-base failure" >&2; exit 128 ;; esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim/git" || die "chmod shim failed"
  run_with_shim() { RUN_SEQ=$((RUN_SEQ+1)); OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"; }
  run_with_shim
  echo "16. a merge-base tool failure lands in failed, on stderr, exit 2, worktree untouched"
  if (( RC == 2 )) && [[ "$OUT" == *'"failed": [{'*merge-base* ]] && [[ "$ERRTEXT" == *"merge-base failed"* ]] && [[ "$(kept_reason "$ROOT/sixteen-broken")" == "" ]] && [[ -d "$ROOT/sixteen-broken" ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 17. dry run leaves stale metadata and remote-tracking refs in place.
  mk_repo seventeen
  add_wt "$SHARED" review/preview "$ROOT/seventeen-preview"
  rm -rf "$ROOT/seventeen-preview" || die "rm failed"
  git -C "$SHARED" symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/elsewhere || die "symbolic-ref failed"
  head_before="$(cat "$SHARED/.git/refs/remotes/origin/HEAD")" || die "read HEAD failed"
  run "$SHARED" --dry-run
  echo "17. dry run prunes no metadata, rewrites no origin/HEAD, and still finds the remote default"
  if (( RC == 0 )) && listed "$SHARED" "$ROOT/seventeen-preview" && [[ "$(cat "$SHARED/.git/refs/remotes/origin/HEAD")" == "$head_before" ]] && [[ "$(field default_branch)" == main ]] && [[ "$(kept_reason "$ROOT/seventeen-preview")" == prunable ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 18. an unenterable worktree is a failed row, exit 2, never prunable.
  if [[ "$(id -u)" != 0 ]]; then
    mk_repo eighteen
    add_wt "$SHARED" review/sealed "$ROOT/eighteen-sealed"
    chmod 000 "$ROOT/eighteen-sealed" || die "chmod failed"
    run "$SHARED"
    chmod 755 "$ROOT/eighteen-sealed" || die "chmod restore failed"
    echo "18. a worktree that cannot be entered is a failed row on stderr, exit 2"
    if (( RC == 2 )) && [[ "$OUT" == *'"failed": [{'*"cannot enter"* ]] && [[ "$ERRTEXT" == *"cannot enter"* ]] && [[ "$ERRTEXT" == *"skipping"* ]] && has_branch "$SHARED" review/sealed && listed "$SHARED" "$ROOT/eighteen-sealed"; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 19. a merged tag named like an unmerged branch must not shadow it.
  mk_repo nineteen
  add_wt "$SHARED" review/shadow "$ROOT/nineteen-shadow"; commit_in "$ROOT/nineteen-shadow" s
  git -C "$SHARED" tag review/shadow origin/main || die "tag failed"
  quiet "shadow branch failed" git -C "$SHARED" branch --no-track origin/main origin/main
  run "$SHARED"
  echo "19. ancestry is judged on fully qualified refs: a same-name tag or an origin/main local branch cannot shadow"
  if (( RC == 0 )) && [[ "$(kept_reason "$ROOT/nineteen-shadow")" == unpushed ]] && [[ -d "$ROOT/nineteen-shadow" ]] && has_branch "$SHARED" review/shadow; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 20. an ancestor that denies traversal is not "gone".
  if [[ "$(id -u)" != 0 ]]; then
    mk_repo twenty
    mkdir -p "$ROOT/twenty-parent" || die "mkdir failed"
    add_wt "$SHARED" review/hidden "$ROOT/twenty-parent/hidden"
    chmod 000 "$ROOT/twenty-parent" || die "chmod failed"
    run "$SHARED"
    chmod 755 "$ROOT/twenty-parent" || die "chmod restore failed"
    echo "20. a worktree behind an untraversable parent is a failed row, metadata and branch kept, exit 2"
    if (( RC == 2 )) && [[ "$OUT" == *'"failed": [{'*"cannot confirm"* ]] && [[ "$ERRTEXT" == *"skipping"* ]] && has_branch "$SHARED" review/hidden && listed "$SHARED" "$ROOT/twenty-parent/hidden"; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 21. a branch that moves between its ancestry check and the deletion is kept.
  mk_repo twentyone
  add_wt "$SHARED" review/racing "$ROOT/twentyone-racing"
  # Advance origin/main so the shim has a second merged commit to move to.
  commit_in "$SEED" second
  git -C "$SEED" push -q origin main || die "push failed"
  git -C "$SHARED" fetch -q origin || die "fetch failed"
  mkdir -p "$TMP/shim21" || die "mkdir shim failed"
  cat > "$TMP/shim21/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
# Move the branch on the THIRD read of its tip — the first judges it, the
# second is the pre-removal recheck, the third comes after the worktree is gone
# (so the move is allowed) and before the compare-and-delete. The new tip is
# merged too, so only the guard can keep the branch. A move that fails breaks
# the fixture's premise: say so and stop rather than let the run pass.
case "\$*" in *"refs/heads/review/racing"*)
  printf 'x' >> "$TMP/shim21/reads"
  if [[ "\$(cat "$TMP/shim21/reads")" == xxx ]]; then
    # The move's own chatter must not reach stdout: the caller is capturing it
    # as the branch tip.
    if ! "$(command -v git)" -C "$SHARED" branch -f review/racing refs/remotes/origin/main >&2; then
      echo "shim21: fixture could not move review/racing" >&2
      exit 1
    fi
  fi ;;
esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim21/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim21:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "21. a branch that moved after its ancestry check is kept, its removal still reported, exit 2"
  if (( RC == 2 )) && [[ "$(removed_paths)" == *"$ROOT/twentyone-racing"* ]] && [[ "$OUT" == *"moved after its ancestry check"* ]] && has_branch "$SHARED" review/racing; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 22. a worktree removal whose branch deletion fails still reports the removal.
  mk_repo twentytwo
  add_wt "$SHARED" review/halfway "$ROOT/twentytwo-halfway"
  mkdir -p "$TMP/shim22" || die "mkdir shim failed"
  cat > "$TMP/shim22/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in *"update-ref -d"*) echo "fatal: fixture refuses the deletion" >&2; exit 1 ;; esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim22/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim22:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "22. the JSON reports the removal that happened even when the branch deletion fails"
  if (( RC == 2 )) && [[ "$(removed_paths)" == *"$ROOT/twentytwo-halfway"* ]] && [[ ! -e "$ROOT/twentytwo-halfway" ]] && [[ "$OUT" == *'"failed": [{'*"deleting"* ]] && [[ "$OUT" == *"fixture refuses the deletion"* ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 23. a prunable branch is deferred when the metadata removal is skipped.
  if [[ "$(id -u)" != 0 ]]; then
    mk_repo twentythree
    add_wt "$SHARED" review/vanished "$ROOT/twentythree-vanished"
    rm -rf "$ROOT/twentythree-vanished" || die "rm failed"
    add_wt "$SHARED" review/sealed23 "$ROOT/twentythree-sealed"
    chmod 000 "$ROOT/twentythree-sealed" || die "chmod failed"
    run "$SHARED"
    chmod 755 "$ROOT/twentythree-sealed" || die "chmod restore failed"
    echo "23. a prunable branch is not deleted while its metadata survives a skipped metadata removal"
    if (( RC == 2 )) && [[ "$(kept_reason "$ROOT/twentythree-vanished")" == prunable ]] && [[ "$(branches_deleted)" != *review/vanished* ]] && has_branch "$SHARED" review/vanished; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 24. a worktree path holding a newline is one field, not two.
  mk_repo twentyfour
  newline_path="$ROOT/twentyfour-$(printf 'a\nb')"
  git -C "$SHARED" worktree add -q -b review/newline "$newline_path" origin/main \
    || die "fixture could not create a worktree at a newline-bearing path"
  run "$SHARED"
  # The process probe cannot report such a path faithfully, so it is kept;
  # the point here is that it is reported whole, as one record.
  echo "24. a newline in a worktree path does not split its record"
  if (( RC == 0 )) && [[ "$OUT" != *'"path": "'"$ROOT"'/twentyfour-a"'* ]] && [[ "$(kept_reason "$newline_path")" == idle-unknown ]] \
    && has_branch "$SHARED" review/newline; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 25. a tracked branch's config goes with it.
  mk_repo twentyfive
  quiet "fixture could not create a tracking worktree" \
    git -C "$SHARED" worktree add -q --track -b review/tracked "$ROOT/twentyfive-tracked" origin/main
  git -C "$SHARED" config --get-regexp '^branch\.review/tracked\.' >/dev/null || die "fixture branch has no tracking config"
  run "$SHARED"
  echo "25. a deleted branch leaves no stale branch.<name> config behind"
  cfg_rc=0
  git -C "$SHARED" config --get-regexp '^branch\.review/tracked\.' >/dev/null 2>"$TMP/cfg.err" || cfg_rc=$?
  (( cfg_rc == 0 || cfg_rc == 1 )) || die "git config failed (exit $cfg_rc): $(cat "$TMP/cfg.err")"
  if (( RC == 0 )) && [[ "$(removed_paths)" == *"$ROOT/twentyfive-tracked"* ]] && (( cfg_rc == 1 )); then pass; else fail "rc=$RC cfg_rc=$cfg_rc out=$OUT err=$ERRTEXT"; fi

  # --- 26. a locked entry whose directory is gone keeps its branch.
  mk_repo twentysix
  add_wt "$SHARED" review/lockedgone "$ROOT/twentysix-lockedgone"
  git -C "$SHARED" worktree lock "$ROOT/twentysix-lockedgone" || die "lock failed"
  rm -rf "$ROOT/twentysix-lockedgone" || die "rm failed"
  run "$SHARED"
  echo "26. a locked entry whose metadata stays does not release its branch"
  if (( RC == 0 )) && [[ "$(kept_reason "$ROOT/twentysix-lockedgone")" == locked ]] && [[ "$(branches_deleted)" != *review/lockedgone* ]] && has_branch "$SHARED" review/lockedgone; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 27. without -z there is no unambiguous inventory, so nothing is decided.
  # No newline path is needed: the line-oriented form cannot be trusted at all,
  # since a path whose tail reads as an attribute passes any scan (#410).
  mk_repo twentyseven
  add_wt "$SHARED" review/plain "$ROOT/twentyseven-plain"
  mkdir -p "$TMP/shim27" || die "mkdir shim failed"
  cat > "$TMP/shim27/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
# Stand in for a git older than 2.36, which has no -z on this subcommand.
case "\$*" in *"worktree list"*-z*) echo "error: unknown option z" >&2; exit 129 ;; esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim27/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim27:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "27. a git without -z refuses the inventory, deciding nothing"
  plain_dir=0; [[ -d "$ROOT/twentyseven-plain" ]] && plain_dir=1
  plain_branch=0; has_branch "$SHARED" review/plain && plain_branch=1
  if (( RC == 1 )) && [[ -z "$OUT" ]] && [[ "$ERRTEXT" == *"cannot be listed unambiguously"* ]] && (( plain_dir )) && (( plain_branch )); then pass; else fail "rc=$RC dir=$plain_dir branch=$plain_branch out=$OUT err=$ERRTEXT"; fi

  # --- 28. a dry run previews the deferral a live run would make.
  if [[ "$(id -u)" != 0 ]]; then
    mk_repo twentyeight
    add_wt "$SHARED" review/previewgone "$ROOT/twentyeight-gone"
    rm -rf "$ROOT/twentyeight-gone" || die "rm failed"
    add_wt "$SHARED" review/sealed28 "$ROOT/twentyeight-sealed"
    chmod 000 "$ROOT/twentyeight-sealed" || die "chmod failed"
    run "$SHARED" --dry-run
    chmod 755 "$ROOT/twentyeight-sealed" || die "chmod restore failed"
    echo "28. a dry run does not promise a deletion the live run would defer"
    if (( RC == 2 )) && [[ "$(branches_deleted)" != *review/previewgone* ]] && has_branch "$SHARED" review/previewgone; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 29. a longer branch's config is not this branch's config.
  mk_repo twentynine
  # --no-track: a tracking branch has its own branch.<name>.* section, and
  # removing that would succeed whether or not the probe matched the sibling.
  git -C "$SHARED" branch --no-track review/foo origin/main || die "branch failed"
  # Section `review/foo.bar`, key `remote` — `branch.review/foo.` prefixes it,
  # but it belongs to another branch entirely.
  git -C "$SHARED" config "branch.review/foo.bar.remote" origin || die "config failed"
  run "$SHARED"
  echo "29. a sibling branch's config section is not mistaken for this branch's"
  sibling_kept=0
  config_rc=0
  git -C "$SHARED" config --get "branch.review/foo.bar.remote" >/dev/null || config_rc=$?
  case "$config_rc" in 0) sibling_kept=1 ;; 1) ;; *) die "git config --get failed (exit $config_rc)" ;; esac
  if (( RC == 0 )) && [[ "$(branches_deleted)" == *review/foo* ]] && ! has_branch "$SHARED" review/foo && (( sibling_kept )); then pass; else fail "rc=$RC sibling=$sibling_kept out=$OUT err=$ERRTEXT"; fi

  # --- 30. a branch a worktree holds is kept even when the inventory missed it.
  mk_repo thirty
  add_wt "$SHARED" review/claimed "$ROOT/thirty-claimed"
  mkdir -p "$TMP/shim30" || die "mkdir shim failed"
  # The run's own inventory read comes back empty, so the branch reaches the
  # branch pass as if no worktree held it; every other read is the real thing.
  # A live run reads the registry once before the inventory, to release the
  # locks of a killed run, so the inventory is the second `-z` read.
  cat > "$TMP/shim30/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in
  *"worktree list"*-z*)
    if [[ ! -e "$TMP/shim30/first" ]]; then
      : > "$TMP/shim30/first"
    elif [[ ! -e "$TMP/shim30/seen" ]]; then
      : > "$TMP/shim30/seen"; exit 0
    fi ;;
esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim30/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim30:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "30. a branch checked out in a worktree the inventory missed is kept"
  if (( RC == 0 )) && [[ "$(branch_kept_reason review/claimed)" == checked-out ]] && has_branch "$SHARED" review/claimed && [[ -d "$ROOT/thirty-claimed" ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 31. a worktree claiming the branch inside the deletion window.
  mk_repo thirtyone
  git -C "$SHARED" branch review/raced origin/main || die "branch failed"
  mkdir -p "$TMP/shim31" || die "mkdir shim failed"
  # `update-ref -d` has no checked-out guard: the shim claims the branch just
  # before the deletion lands, exactly the race the inventory cannot see.
  cat > "$TMP/shim31/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in
  *"update-ref -d refs/heads/review/raced"*)
    if [[ ! -e "$TMP/shim31/seen" ]]; then
      : > "$TMP/shim31/seen"
      if ! "$(command -v git)" -C "$SHARED" worktree add -q "$ROOT/thirtyone-raced" review/raced >/dev/null; then
        echo "shim31: fixture could not claim review/raced" >&2
      fi
    fi ;;
esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim31/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim31:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "31. a branch claimed while it was being deleted is put back"
  if (( RC == 2 )) && has_branch "$SHARED" review/raced && [[ "$OUT" == *"was restored at"* ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 33. a post-deletion occupancy read that fails is not "nothing holds it".
  mk_repo thirtythree
  git -C "$SHARED" branch --no-track review/unreadable origin/main || die "branch failed"
  mkdir -p "$TMP/shim33" || die "mkdir shim failed"
  # The reads before the deletion answer; the one after it fails, so the run
  # must say the safety check did not run rather than report a clean deletion.
  cat > "$TMP/shim33/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in
  *"worktree list"*-z*)
    if [[ -e "$TMP/shim33/deleted" ]]; then echo "fatal: fixture inventory failure" >&2; exit 128; fi ;;
  *"update-ref -d refs/heads/review/unreadable"*) : > "$TMP/shim33/deleted" ;;
esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim33/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim33:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "33. a failed post-deletion occupancy read is reported, not read as unoccupied"
  if (( RC == 2 )) && [[ "$OUT" == *"could not be read"* ]] && [[ "$OUT" == *"fixture inventory failure"* ]] && [[ "$(branches_deleted)" != *review/unreadable* ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 32. a parent whose own name ends in a newline still confirms absence.
  mk_repo thirtytwo
  nl_parent="$ROOT/thirtytwo-p"$'\n'
  mkdir -p "$nl_parent" || die "mkdir newline parent failed"
  quiet "fixture could not create a worktree under a newline-bearing parent" \
    git -C "$SHARED" worktree add -q -b review/nlparent "$nl_parent/wt" origin/main
  rm -rf "$nl_parent/wt" || die "rm failed"
  run "$SHARED"
  echo "32. absence is confirmed through a parent whose name ends in a newline"
  if (( RC == 0 )) && [[ "$ERRTEXT" != *"cannot confirm the worktree is gone"* ]] && ! has_branch "$SHARED" review/nlparent; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 34. the config cleanup will not delete a recreated branch's section.
  # The window is narrow: after the post-deletion occupancy re-check says the
  # branch is free, and before `--remove-section` runs. The shim recreates the
  # branch during the config READ, which sits exactly in it.
  mk_repo thirtyfour
  git -C "$SHARED" branch --no-track review/recreated origin/main || die "branch failed"
  git -C "$SHARED" config "branch.review/recreated.description" "original" || die "config failed"
  mkdir -p "$TMP/shim34" || die "mkdir shim failed"
  cat > "$TMP/shim34/git" <<SHIM || die "shim write failed"
#!/usr/bin/env bash
set -euo pipefail
case "\$*" in
  *"config --get-regexp"*)
    if [[ ! -e "$TMP/shim34/seen" ]]; then
      : > "$TMP/shim34/seen"
      if ! "$(command -v git)" -C "$SHARED" worktree add -q --track -b review/recreated "$ROOT/thirtyfour-live" origin/main >/dev/null 2>"$TMP/shim34/add.err"; then
        echo "shim34: fixture could not recreate review/recreated: \$(cat "$TMP/shim34/add.err")" >&2
      fi
    fi ;;
esac
exec "$(command -v git)" "\$@"
SHIM
  chmod +x "$TMP/shim34/git" || die "chmod shim failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim34:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?; ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "34. a branch.<name> section recreated after the deletion is left untouched"
  kept_config=0
  config_rc=0
  git -C "$SHARED" config --get "branch.review/recreated.remote" >/dev/null || config_rc=$?
  case "$config_rc" in 0) kept_config=1 ;; 1) ;; *) die "git config --get failed (exit $config_rc)" ;; esac
  if (( kept_config )) && [[ "$OUT" == *"remove nothing by hand"* ]] && [[ "$OUT" == *'"branches_deleted": ['*'review/recreated'* ]]; then
    pass; else fail "the recreated branch's config must survive and be reported: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 35-38: one live run over idle worktrees of every kind.
  mk_repo idle
  local det="$ROOT/idle-detached" pushed="$ROOT/idle-pushed" busy="$ROOT/idle-busy" stale="$ROOT/idle-stale" held="$ROOT/idle-held"
  quiet "detached worktree add failed" git -C "$SHARED" worktree add -q --detach "$det" origin/main
  add_wt "$SHARED" review/pushed "$pushed"; commit_in "$pushed" p.txt
  quiet "push review/pushed failed" git -C "$pushed" push -q origin review/pushed
  git -C "$SHARED" fetch -q origin || die "fetch after push failed"
  quiet "busy worktree add failed" git -C "$SHARED" worktree add -q --detach "$busy" origin/main
  add_wt "$SHARED" feat/stale "$stale"; commit_in "$stale" s.txt
  printf 'untracked work\n' > "$stale/notes.txt" || die "untracked write failed"
  quiet "held worktree add failed" git -C "$SHARED" worktree add -q --detach "$held" origin/main
  git -C "$SHARED" worktree lock --reason "Active reviewer" "$held" || die "worktree lock failed"
  local stale_tip
  stale_tip="$(git -C "$stale" rev-parse HEAD)" || die "rev-parse stale HEAD failed"
  start_sleeper "$busy"
  local wt; for wt in "$det" "$pushed" "$busy" "$stale" "$held"; do age_wt "$wt"; done
  idle_run
  stop_sleeper
  echo "35. an idle clean worktree on a pushed commit is removed, detached or on a pushed branch"
  if (( RC == 0 )) && ! listed "$SHARED" "$det" && ! listed "$SHARED" "$pushed" \
    && [[ -n "$(removed_head "$det")" ]] && ! has_branch "$SHARED" review/pushed; then
    pass; else fail "reachable removal: rc=$RC out=$OUT err=$ERRTEXT"; fi
  echo "36. a process with its cwd inside keeps an idle worktree"
  if [[ "$(kept_reason "$busy")" == in-use ]] && listed "$SHARED" "$busy"; then
    pass; else fail "in-use: out=$OUT"; fi
  echo "37. an idle worktree with unpushed commits and untracked work is kept and reported, never touched"
  if [[ "$(kept_reason "$stale")" == dirty ]] && listed "$SHARED" "$stale" && [[ -e "$stale/notes.txt" ]] \
    && [[ "$(kept_field "$stale" dirty_files)" == 1 ]] && (( $(kept_field "$stale" age_hours) >= 24 )) && [[ "$(kept_field "$stale" command)" == "git -C $stale status" ]] \
    && has_branch "$SHARED" feat/stale && [[ "$(git -C "$SHARED" rev-parse feat/stale)" == "$stale_tip" ]]; then
    pass; else fail "dirty kept: out=$OUT err=$ERRTEXT"; fi
  echo "38. a locked idle worktree is kept with its lock reason"
  if [[ "$(kept_reason "$held")" == locked && "$(lock_reason_of "$held")" == "Active reviewer" ]] && listed "$SHARED" "$held"; then
    pass; else fail "locked: out=$OUT"; fi
  git -C "$SHARED" worktree unlock "$held" || die "worktree unlock failed"

  # --- 39-40: fresh activity keeps a worktree; an idle clean unpushed one is reported.
  mk_repo fresh
  local fresh_det="$ROOT/fresh-detached" mid="$ROOT/fresh-mid"
  quiet "fresh worktree add failed" git -C "$SHARED" worktree add -q --detach "$fresh_det" origin/main
  add_wt "$SHARED" feat/mid "$mid"; commit_in "$mid" m.txt
  age_wt "$mid"
  idle_run
  echo "39. a reachable worktree with fresh activity is kept"
  if [[ "$(kept_reason "$fresh_det")" == not-idle ]] && listed "$SHARED" "$fresh_det"; then
    pass; else fail "not idle: out=$OUT"; fi
  echo "40. an idle clean worktree with unpushed commits is kept with its count and push command"
  if [[ "$(kept_reason "$mid")" == unpushed ]] && listed "$SHARED" "$mid" \
    && [[ "$(kept_field "$mid" unpushed_commits)" == 1 ]] && (( $(kept_field "$mid" age_hours) >= 24 )) && [[ "$(kept_field "$mid" command)" == "git -C $mid push -u origin HEAD" ]]; then
    pass; else fail "unpushed kept: out=$OUT"; fi

  # --- 41. no process probe: nothing is judged idle.
  mk_repo noprobe
  local np="$ROOT/noprobe-detached"
  quiet "noprobe worktree add failed" git -C "$SHARED" worktree add -q --detach "$np" origin/main
  age_wt "$np"
  idle_run PRUNE_LSOF="$TMP/no-such-lsof"
  echo "41. a missing process probe keeps an idle worktree as idle-unknown"
  if (( RC == 0 )) && [[ "$(kept_reason "$np")" == idle-unknown ]] && listed "$SHARED" "$np" && [[ "$ERRTEXT" == *"install lsof"* ]]; then
    pass; else fail "no probe: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 43. a dry run previews the removal and changes nothing.
  mk_repo dryidle
  local dd="$ROOT/dryidle-detached" ds="$ROOT/dryidle-stale"
  quiet "dryidle worktree add failed" git -C "$SHARED" worktree add -q --detach "$dd" origin/main
  add_wt "$SHARED" feat/drystale "$ds"; commit_in "$ds" d.txt
  age_wt "$dd"; age_wt "$ds"
  IDLE_ARGS=(--dry-run)
  idle_run
  IDLE_ARGS=()
  echo "43. a dry run previews the removal and changes nothing"
  if (( RC == 0 )) && [[ -n "$(removed_head "$dd")" && "$(kept_reason "$ds")" == unpushed ]] \
    && listed "$SHARED" "$dd" && listed "$SHARED" "$ds" && has_branch "$SHARED" feat/drystale; then
    pass; else fail "dry run: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 44-45: the merged path waits for idleness and an empty worktree too.
  mk_repo mergedidle
  local mfresh="$ROOT/mergedidle-fresh" mbusy="$ROOT/mergedidle-busy"
  add_wt "$SHARED" review/mfresh "$mfresh"
  add_wt "$SHARED" review/mbusy "$mbusy"
  age_wt "$mbusy"
  start_sleeper "$mbusy"
  idle_run
  stop_sleeper
  echo "44. a clean merged worktree with fresh activity is kept"
  if [[ "$(kept_reason "$mfresh")" == not-idle ]] && listed "$SHARED" "$mfresh" && has_branch "$SHARED" review/mfresh; then
    pass; else fail "merged not idle: out=$OUT"; fi
  echo "45. a process inside keeps a clean merged worktree"
  if [[ "$(kept_reason "$mbusy")" == in-use ]] && listed "$SHARED" "$mbusy"; then
    pass; else fail "merged in use: out=$OUT"; fi

  # --- 46. a tracked file edited now keeps an otherwise old worktree.
  mk_repo freshedit
  local fe="$ROOT/freshedit-wt"
  add_wt "$SHARED" feat/freshedit "$fe"; commit_in "$fe" e.txt
  age_wt "$fe"
  printf 'edited now\n' >> "$fe/e.txt" || die "edit failed"
  TZ=UTC touch -t 202001091200 "$fe/e.txt" || die "touch edit failed"
  idle_run
  echo "46. a fresh edit to a tracked file keeps an otherwise old worktree as not yet idle"
  if [[ "$(kept_reason "$fe")" == not-idle ]] && listed "$SHARED" "$fe"; then
    pass; else fail "fresh edit: out=$OUT err=$ERRTEXT"; fi

  # --- 47. a process arriving between the judgment and the removal keeps it.
  mk_repo race
  local rw="$ROOT/race-detached"
  quiet "race worktree add failed" git -C "$SHARED" worktree add -q --detach "$rw" origin/main
  age_wt "$rw"
  lsof_turns_busy "$TMP/lsof47" 2 "$rw"
  idle_run PRUNE_LSOF="$TMP/lsof47/lsof"
  echo "47. a worktree that turns busy before its removal is kept"
  if (( RC == 0 )) && [[ "$(kept_reason "$rw")" == changed ]] && listed "$SHARED" "$rw" && [[ "$ERRTEXT" == *"process is now working inside"* ]]; then
    pass; else fail "changed at removal: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 47b. the dry run takes the same recheck before previewing a removal.
  mk_repo racedry
  local rdw="$ROOT/racedry-detached"
  quiet "racedry worktree add failed" git -C "$SHARED" worktree add -q --detach "$rdw" origin/main
  age_wt "$rdw"
  lsof_turns_busy "$TMP/lsof47b" 2 "$rdw"
  IDLE_ARGS=(--dry-run)
  idle_run PRUNE_LSOF="$TMP/lsof47b/lsof"
  IDLE_ARGS=()
  echo "47b. a dry run keeps a worktree that turns busy before the preview, as the live run would"
  if (( RC == 0 )) && [[ "$(kept_reason "$rdw")" == changed ]] && [[ -z "$(removed_head "$rdw")" ]] && listed "$SHARED" "$rdw"; then
    pass; else fail "dry-run recheck: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 59. a path lsof cannot report faithfully is never judged idle.
  mk_repo newline
  local nlwt="$ROOT/nl"$'\n'"wt" nlbusy="$ROOT/nlb"$'\n'"busy"
  quiet "newline worktree add failed" git -C "$SHARED" worktree add -q --detach "$nlwt" origin/main
  quiet "newline busy worktree add failed" git -C "$SHARED" worktree add -q --detach "$nlbusy" origin/main
  age_wt "$nlwt"; age_wt "$nlbusy"
  start_sleeper "$nlbusy"
  idle_run
  stop_sleeper
  echo "59. worktrees whose path holds a newline are kept as idle-unknown, a process inside or not"
  if (( RC == 0 )) && [[ "$(kept_reason "$nlwt")" == idle-unknown && "$(kept_reason "$nlbusy")" == idle-unknown ]] \
    && listed "$SHARED" "$nlwt" && listed "$SHARED" "$nlbusy"; then
    pass; else fail "newline: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 51. a dirty submodule keeps an idle worktree.
  mk_repo submod
  local sub_origin="$TMP/sublib.git" sw="$ROOT/submod-wt"
  git init -q --bare -b main "$sub_origin" || die "sub origin init failed"
  quiet "sub seed clone failed" git clone -q "$sub_origin" "$TMP/sublib-seed"
  printf 's\n' > "$TMP/sublib-seed/s" || die "sub seed write failed"
  git -C "$TMP/sublib-seed" -c user.name=t -c user.email=t@t add s || die "sub add failed"
  git -C "$TMP/sublib-seed" -c user.name=t -c user.email=t@t commit -q -m s1 || die "sub commit failed"
  quiet "sub push failed" git -C "$TMP/sublib-seed" push -q origin main
  add_wt "$SHARED" feat/submod "$sw"
  quiet "submodule add failed" git -C "$sw" -c protocol.file.allow=always submodule --quiet add "$sub_origin" lib
  git -C "$sw" -c user.name=t -c user.email=t@t commit -q -m "add lib" || die "submodule commit failed"
  printf 'nested edit\n' >> "$sw/lib/s" || die "nested edit failed"
  age_wt "$sw"
  idle_run
  echo "51. a worktree whose submodule holds changes is kept"
  if [[ "$(kept_reason "$sw")" == submodule-dirty ]] && listed "$SHARED" "$sw"; then
    pass; else fail "submodule: out=$OUT err=$ERRTEXT"; fi

  # --- 60. only origin's refs prove reachability.
  mk_repo otherremote
  local orw="$ROOT/otherremote-wt"
  git init -q --bare -b main "$TMP/upstream.git" || die "upstream init failed"
  git -C "$SHARED" remote add upstream "$TMP/upstream.git" || die "remote add failed"
  quiet "otherremote worktree add failed" git -C "$SHARED" worktree add -q --detach "$orw" origin/main
  commit_in "$orw" u.txt
  quiet "push upstream failed" git -C "$orw" push -q upstream HEAD:refs/heads/side
  git -C "$SHARED" fetch -q upstream || die "fetch upstream failed"
  age_wt "$orw"
  idle_run
  echo "60. a HEAD held only by another remote's ref is not reachable"
  if [[ "$(kept_reason "$orw")" == unpushed ]] && listed "$SHARED" "$orw"; then
    pass; else fail "other remote: out=$OUT err=$ERRTEXT"; fi

  # --- 61. the reachability proof is re-derived just before the removal.
  mk_repo proofgone
  local pg="$ROOT/proofgone-wt"
  quiet "proofgone worktree add failed" git -C "$SHARED" worktree add -q --detach "$pg" origin/main
  age_wt "$pg"
  mkdir -p "$TMP/shim61" || die "mkdir shim61 failed"
  # The second read of origin's tips (the `ls-remote` naming refs/pull/*/head,
  # the one just before the removal) answers that origin holds no ref at all.
  # shellcheck disable=SC2016  # The shim's "$@" and $a must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nfor a in "$@"; do if [[ "$a" == "refs/pull/*/head" ]]; then printf x >> %q; if [[ "$(cat %q)" == xx ]]; then exit 0; fi; fi; done\nexec %q "$@"\n' \
    "$TMP/shim61/n" "$TMP/shim61/n" "$real_git" > "$TMP/shim61/git" || die "shim61 write failed"
  chmod +x "$TMP/shim61/git" || die "chmod shim61 failed"
  idle_run PATH="$TMP/shim61:$PATH"
  echo "61. a worktree whose origin ref vanished before its removal is kept"
  if [[ "$(kept_reason "$pg")" == changed ]] && listed "$SHARED" "$pg" && [[ "$ERRTEXT" == *"origin no longer holds"* ]]; then
    pass; else fail "proof gone: out=$OUT err=$ERRTEXT"; fi

  # --- 62. a dirty gitlink is found without .gitmodules; an embedded repository keeps a worktree.
  mk_repo gitlink
  local gl="$ROOT/gitlink-wt" nr="$ROOT/gitlink-nested" sub62="$TMP/sublib62.git"
  git init -q --bare -b main "$sub62" || die "sub62 origin init failed"
  quiet "sub62 seed clone failed" git clone -q "$sub62" "$TMP/sublib62-seed"
  printf 's\n' > "$TMP/sublib62-seed/s" || die "sub62 seed write failed"
  git -C "$TMP/sublib62-seed" -c user.name=t -c user.email=t@t add s || die "sub62 add failed"
  git -C "$TMP/sublib62-seed" -c user.name=t -c user.email=t@t commit -q -m s1 || die "sub62 commit failed"
  quiet "sub62 push failed" git -C "$TMP/sublib62-seed" push -q origin main
  add_wt "$SHARED" feat/gitlink "$gl"
  quiet "submodule add failed" git -C "$gl" -c protocol.file.allow=always submodule --quiet add "$sub62" lib
  git -C "$gl" -c user.name=t -c user.email=t@t commit -q -m "add lib" || die "submodule commit failed"
  rm "$gl/.gitmodules" || die "rm .gitmodules failed"
  printf 'nested edit\n' >> "$gl/lib/s" || die "nested edit failed"
  add_wt "$SHARED" feat/nested "$nr"; commit_in "$nr" base.txt
  git init -q "$nr/embedded" || die "embedded init failed"
  printf 'inner\n' > "$nr/embedded/inner.txt" || die "inner write failed"
  # An embedded repository inside an ignored directory, and one nested below an
  # untracked directory: git's own listing shows neither.
  local ig="$ROOT/gitlink-ignored" deep="$ROOT/gitlink-deep"
  add_wt "$SHARED" feat/ignored "$ig"
  printf 'vendor/\n' > "$ig/.gitignore" || die "gitignore write failed"
  git -C "$ig" -c user.name=t -c user.email=t@t add .gitignore || die "gitignore add failed"
  git -C "$ig" -c user.name=t -c user.email=t@t commit -q -m ignore || die "gitignore commit failed"
  mkdir -p "$ig/vendor" || die "mkdir vendor failed"
  git init -q "$ig/vendor/lib" || die "ignored embedded init failed"
  add_wt "$SHARED" feat/deep "$deep"; commit_in "$deep" d.txt
  mkdir -p "$deep/outer" || die "mkdir outer failed"
  printf 'o\n' > "$deep/outer/plain.txt" || die "outer write failed"
  git init -q "$deep/outer/inner" || die "deep embedded init failed"
  age_wt "$gl"; age_wt "$nr"; age_wt "$ig"; age_wt "$deep"
  idle_run
  echo "62a. a dirty submodule is kept even with .gitmodules gone"
  if [[ "$(kept_reason "$gl")" == submodule-dirty ]] && listed "$SHARED" "$gl"; then pass; else fail "gitlink: out=$OUT err=$ERRTEXT"; fi
  echo "62b. an untracked embedded repository keeps its worktree"
  if [[ "$(kept_reason "$nr")" == nested-repo ]] && listed "$SHARED" "$nr"; then
    pass; else fail "nested repo: out=$OUT err=$ERRTEXT"; fi
  echo "62c. an embedded repository in an ignored directory, or below an untracked one, keeps its worktree"
  if [[ "$(kept_reason "$ig")" == nested-repo && "$(kept_reason "$deep")" == nested-repo ]] && listed "$SHARED" "$ig" && listed "$SHARED" "$deep"; then
    pass; else fail "hidden nested repos: out=$OUT err=$ERRTEXT"; fi

  # --- 69. dry run and live run agree after origin deletes a branch.
  mk_repo agree
  local ag="$ROOT/agree-wt"
  quiet "agree worktree add failed" git -C "$SHARED" worktree add -q --detach "$ag" origin/main
  commit_in "$ag" gone.txt
  quiet "push side failed" git -C "$ag" push -q origin HEAD:refs/heads/side
  git -C "$SHARED" fetch -q origin || die "fetch side failed"
  quiet "delete side on origin failed" git -C "$SEED" push -q origin --delete side
  age_wt "$ag"
  IDLE_ARGS=(--dry-run)
  idle_run
  IDLE_ARGS=()
  local dry_reason; dry_reason="$(kept_reason "$ag")"
  idle_run
  echo "69. a HEAD held only by an origin branch deleted since the last fetch is kept by both dry and live runs"
  if [[ "$dry_reason" == unpushed && "$(kept_reason "$ag")" == unpushed ]] && listed "$SHARED" "$ag"; then
    pass; else fail "dry/live agreement: dry=$dry_reason out=$OUT err=$ERRTEXT"; fi

  # --- 71. a force-push that drops the merge between judgment and removal keeps it.
  mk_repo forcepush
  local fp="$ROOT/forcepush-wt" fp_base
  fp_base="$(git -C "$SHARED" rev-parse origin/main)" || die "rev-parse base failed"
  add_wt "$SHARED" review/fp "$fp"; commit_in "$fp" fp.txt
  quiet "push to main failed" git -C "$fp" push -q origin HEAD:main
  git -C "$SHARED" fetch -q origin || die "fetch after merge failed"
  age_wt "$fp"
  mkdir -p "$TMP/shim71" || die "mkdir shim71 failed"
  # The second read of origin's main (just before the removal) answers with the
  # pre-merge commit, as after a force-push that dropped the merge.
  # shellcheck disable=SC2016  # The shim's "$@" and $a must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nif [[ "$*" == *ls-remote*refs/heads/main* ]]; then printf x >> %q; if [[ "$(cat %q)" == xx ]]; then printf "%%s\\trefs/heads/main\\n" %q; exit 0; fi; fi\nexec %q "$@"\n' \
    "$TMP/shim71/n" "$TMP/shim71/n" "$fp_base" "$real_git" > "$TMP/shim71/git" || die "shim71 write failed"
  chmod +x "$TMP/shim71/git" || die "chmod shim71 failed"
  idle_run PATH="$TMP/shim71:$PATH"
  echo "71. a merge dropped by a force-push before the removal keeps the worktree and its branch"
  if [[ "$(kept_reason "$fp")" == changed ]] && listed "$SHARED" "$fp" && has_branch "$SHARED" review/fp \
    && [[ "$ERRTEXT" == *"origin no longer holds"* ]]; then
    pass; else fail "force-push: out=$OUT err=$ERRTEXT"; fi

  # --- 72. a failing remote command never relays the remote URL.
  mk_repo secretremote
  # git strips user:password@ from its own errors but prints the rest of the
  # URL, so the token sits in the path, where it survives into stderr.
  git -C "$SHARED" remote set-url origin "http://127.0.0.1:9/s3cr3t-token/repo.git" || die "set-url failed"
  run "$SHARED"
  echo "72. a failed fetch reports its exit code and repair, never the credential-bearing URL"
  if (( RC == 1 )) && [[ "$ERRTEXT" == *"exited"* && "$ERRTEXT" == *"to see why"* ]] && [[ "$ERRTEXT" != *s3cr3t-token* ]]; then
    pass; else fail "secret redaction: rc=$RC err=$ERRTEXT"; fi

  # --- 80. a branch with no worktree whose tip an origin branch holds is deleted.
  mk_repo pushedbranch
  local pb="$ROOT/pushedbranch-wt"
  add_wt "$SHARED" feat/pushed "$pb"; commit_in "$pb" p.txt
  quiet "push feat/pushed failed" git -C "$pb" push -q origin feat/pushed
  quiet "remove the worktree by hand failed" git -C "$SHARED" worktree remove "$pb"
  run "$SHARED"
  echo "80. a branch with no worktree whose tip origin holds is deleted"
  if (( RC == 0 )) && [[ "$(branches_deleted)" == *feat/pushed* ]] && ! has_branch "$SHARED" feat/pushed; then
    pass; else fail "origin-held branch: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 81. an idle unpushed branch is reported; a fresh one is not-idle.
  #         Every commit and reflog entry carries a fixed date (git stamps
  #         reflog entries with GIT_COMMITTER_DATE), judged at IDLE_NOW.
  mk_repo localonly
  local old_at="2020-01-01T00:00:00Z" new_at="2020-01-09T20:00:00Z"
  GIT_COMMITTER_DATE="$old_at" quiet "old branch failed" git -C "$SHARED" branch --no-track feat/old origin/main
  GIT_COMMITTER_DATE="$new_at" quiet "new branch failed" git -C "$SHARED" branch --no-track feat/new origin/main
  local c_old c_new
  c_old="$(GIT_AUTHOR_DATE="$old_at" GIT_COMMITTER_DATE="$old_at" git -C "$SHARED" -c user.name=t -c user.email=t@t commit-tree "origin/main^{tree}" -p origin/main -m old)" || die "old commit failed"
  c_new="$(GIT_AUTHOR_DATE="$new_at" GIT_COMMITTER_DATE="$new_at" git -C "$SHARED" -c user.name=t -c user.email=t@t commit-tree "origin/main^{tree}" -p origin/main -m new)" || die "new commit failed"
  GIT_COMMITTER_DATE="$old_at" quiet "move feat/old failed" git -C "$SHARED" update-ref -m old refs/heads/feat/old "$c_old"
  GIT_COMMITTER_DATE="$new_at" quiet "move feat/new failed" git -C "$SHARED" update-ref -m new refs/heads/feat/new "$c_new"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_NOW="$IDLE_NOW" PRUNE_IDLE_HOURS=24 bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  local kept_old; kept_old="$(python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((json.dumps(b, sort_keys=True) for b in d["branches_kept"] if b["branch"]=="feat/old"), ""))' <<<"$OUT")"
  echo "81. an idle unpushed branch is reported with its count, age and push command, and left in place"
  if (( RC == 0 )) && [[ "$kept_old" == *'"reason": "unpushed"'* && "$kept_old" == *'"unpushed_commits": 1'* && "$kept_old" == *'"age_hours": 216'* && "$kept_old" == *'push -u origin feat/old'* ]] \
    && has_branch "$SHARED" feat/old; then
    pass; else fail "unpushed branch: rc=$RC kept=$kept_old out=$OUT err=$ERRTEXT"; fi
  echo "81b. a branch with activity inside the window is not-idle, and left in place"
  if [[ "$(branch_kept_reason feat/new)" == not-idle ]] && has_branch "$SHARED" feat/new; then
    pass; else fail "fresh branch: out=$OUT"; fi

  # --- 82. a merge dropped from origin before a branch-pass deletion keeps the branch.
  mk_repo branchproof
  local bp="$ROOT/branchproof-wt" bp_base
  bp_base="$(git -C "$SHARED" rev-parse origin/main)" || die "rev-parse base failed"
  add_wt "$SHARED" review/bp "$bp"; commit_in "$bp" bp.txt
  quiet "push to main failed" git -C "$bp" push -q origin HEAD:main
  quiet "fetch after merge failed" git -C "$SHARED" fetch -q origin
  quiet "remove bp worktree failed" git -C "$SHARED" worktree remove "$bp"
  mkdir -p "$TMP/shim82" || die "mkdir shim82 failed"
  # shellcheck disable=SC2016  # The shim's "$@" and $(...) must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nif [[ "$*" == *ls-remote*refs/heads/main* ]]; then printf x >> %q; if [[ "$(cat %q)" == xx ]]; then printf "%%s\\trefs/heads/main\\n" %q; exit 0; fi; fi\nexec %q "$@"\n' \
    "$TMP/shim82/n" "$TMP/shim82/n" "$bp_base" "$real_git" > "$TMP/shim82/git" || die "shim82 write failed"
  chmod +x "$TMP/shim82/git" || die "chmod shim82 failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim82:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "82. a merge dropped from origin just before the branch deletion keeps the branch"
  if (( RC == 0 )) && [[ "$(branch_kept_reason review/bp)" == changed ]] && has_branch "$SHARED" review/bp; then
    pass; else fail "branch proof: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 86. origin dropping the commit while the worktree is removed keeps the branch.
  mk_repo wtproof
  local wp="$ROOT/wtproof-wt"
  add_wt "$SHARED" review/wp "$wp"; commit_in "$wp" wp.txt
  quiet "push review/wp failed" git -C "$wp" push -q origin HEAD:review/wp
  quiet "fetch after push failed" git -C "$SHARED" fetch -q origin
  mkdir -p "$TMP/shim86" || die "mkdir shim86 failed"
  # The real removal runs, then origin loses the branch: the window between
  # the first proof and the branch deletion. A failed drop breaks the premise.
  # shellcheck disable=SC2016  # The shim's "$@" and $? must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nif [[ "$*" == *"worktree remove"* ]]; then rc=0; %q "$@" || rc=$?; %q -C %q update-ref -d refs/heads/review/wp || { echo "shim86: could not drop review/wp" >&2; exit 1; }; exit "$rc"; fi\nexec %q "$@"\n' \
    "$real_git" "$real_git" "$BARE" "$real_git" > "$TMP/shim86/git" || die "shim86 write failed"
  chmod +x "$TMP/shim86/git" || die "chmod shim86 failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$TMP/shim86:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "86. origin dropping the commit while its worktree is removed keeps the branch, exit 2"
  if (( RC == 2 )) && [[ "$(removed_paths)" == *"$wp"* ]] && [[ "$OUT" == *"origin stopped holding"* ]] && has_branch "$SHARED" review/wp; then
    pass; else fail "worktree proof: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 83. a partial lsof listing (exit 0, an unreadable cwd) is not an answer.
  mk_repo lsofpartial
  local lp="$ROOT/lsofpartial-detached"
  quiet "lsofpartial worktree add failed" git -C "$SHARED" worktree add -q --detach "$lp" origin/main
  age_wt "$lp"
  mkdir -p "$TMP/lsof83" || die "mkdir lsof83 failed"
  printf '#!/usr/bin/env bash\nset -euo pipefail\nprintf "p1\\0\\nfcwd\\0n/ (readlink: Permission denied)\\0\\n"\n' > "$TMP/lsof83/lsof" || die "write lsof83 failed"
  chmod +x "$TMP/lsof83/lsof" || die "chmod lsof83 failed"
  idle_run PRUNE_LSOF="$TMP/lsof83/lsof"
  echo "83. an lsof listing with an unreadable cwd keeps the worktree as idle-unknown"
  if (( RC == 0 )) && [[ "$(kept_reason "$lp")" == idle-unknown ]] && listed "$SHARED" "$lp" && [[ "$ERRTEXT" == *"incomplete listing"* ]]; then
    pass; else fail "partial lsof: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 83b. a mount lsof could not stat is no gap in the cwd records.
  mk_repo lsofmount
  local lm="$ROOT/lsofmount-detached"
  quiet "lsofmount worktree add failed" git -C "$SHARED" worktree add -q --detach "$lm" origin/main
  age_wt "$lm"
  mkdir -p "$TMP/lsof83b" || die "mkdir lsof83b failed"
  cat > "$TMP/lsof83b/lsof" <<'SH' || die "write lsof83b failed"
#!/usr/bin/env bash
set -euo pipefail
printf 'p1\0\nfcwd\0n/\0\n'
printf '%s\n' "lsof: WARNING: can't stat() smbfs file system /Volumes/backup" \
  "      Output information may be incomplete." \
  '      assuming "dev=36000040" from mount table' >&2
SH
  chmod +x "$TMP/lsof83b/lsof" || die "chmod lsof83b failed"
  idle_run PRUNE_LSOF="$TMP/lsof83b/lsof"
  echo "83b. an lsof warning about an unstattable mount still judges the worktree idle"
  if (( RC == 0 )) && ! listed "$SHARED" "$lm" && [[ -n "$(removed_head "$lm")" ]] && [[ "$ERRTEXT" == *"could not stat"* ]]; then
    pass; else fail "mount warning: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 83c. an unreadable cwd of a process that has since exited is no gap.
  mk_repo lsofgone
  local lg="$ROOT/lsofgone-detached" gone
  quiet "lsofgone worktree add failed" git -C "$SHARED" worktree add -q --detach "$lg" origin/main
  age_wt "$lg"
  bash -c 'exit 0' &
  gone=$!
  wait "$gone" || die "the short-lived process failed"
  mkdir -p "$TMP/lsof83c" || die "mkdir lsof83c failed"
  printf '#!/usr/bin/env bash\nset -euo pipefail\nprintf "p%s\\0\\nfcwd\\0n/ (readlink: No such process)\\0\\n"\n' "$gone" > "$TMP/lsof83c/lsof" || die "write lsof83c failed"
  chmod +x "$TMP/lsof83c/lsof" || die "chmod lsof83c failed"
  idle_run PRUNE_LSOF="$TMP/lsof83c/lsof"
  echo "83c. an unreadable cwd of an exited process still judges the worktree idle"
  if (( RC == 0 )) && ! listed "$SHARED" "$lg" && [[ -n "$(removed_head "$lg")" ]]; then
    pass; else fail "exited process: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 85. origin's default branch changing mid-run voids a merged proof.
  mk_repo newdefault
  local nd="$ROOT/newdefault-wt"
  add_wt "$SHARED" review/nd "$nd"
  age_wt "$nd"
  quiet "branch without a worktree failed" git -C "$SHARED" branch --no-track review/nd-nowt origin/main
  quiet "push other failed" git -C "$SHARED" push -q origin origin/main:refs/heads/other
  mkdir -p "$TMP/lsof85" || die "mkdir lsof85 failed"
  printf '#!/usr/bin/env bash\nset -euo pipefail\ngit -C %q symbolic-ref HEAD refs/heads/other\n' "$BARE" > "$TMP/lsof85/lsof" || die "write lsof85 failed"
  chmod +x "$TMP/lsof85/lsof" || die "chmod lsof85 failed"
  idle_run PRUNE_LSOF="$TMP/lsof85/lsof"
  echo "85. a default branch that changes before the removal keeps the worktree and the branch"
  if (( RC == 0 )) && [[ "$(kept_reason "$nd")" == changed ]] && listed "$SHARED" "$nd" \
    && [[ "$(branch_kept_reason review/nd-nowt)" == changed ]] && has_branch "$SHARED" review/nd-nowt; then
    pass; else fail "default changed: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 84. a directory the nested-repository walk cannot read keeps the worktree.
  if [[ "$(id -u)" == 0 ]]; then
    echo "84. skipped: root reads every directory"
  else
    mk_repo walkerr
    local we="$ROOT/walkerr-wt"
    quiet "walkerr worktree add failed" git -C "$SHARED" worktree add -q --detach "$we" origin/main
    printf 'build/\n' > "$we/.git-info-exclude" || die "write exclude failed"
    mkdir -p "$(git -C "$we" rev-parse --git-common-dir)/info" || die "mkdir info failed"
    printf 'sealed/\n' >> "$(git -C "$we" rev-parse --git-common-dir)/info/exclude" || die "write info/exclude failed"
    rm "$we/.git-info-exclude" || die "rm scratch failed"
    mkdir -p "$we/sealed/inner" || die "mkdir sealed failed"
    age_wt "$we"
    chmod 000 "$we/sealed" || die "chmod sealed failed"
    idle_run
    chmod 755 "$we/sealed" || die "restore sealed failed"
    echo "84. an unreadable directory under the worktree keeps it, reported as a failure"
    if (( RC == 2 )) && listed "$SHARED" "$we" && [[ "$OUT" == *"cannot read its submodules or nested repositories"* ]]; then
      pass; else fail "walk error: rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 87. a root replaced during the run stops every later destructive step.
  mk_repo eightyfive
  add_wt "$SHARED" review/a85 "$ROOT/a85"
  add_wt "$SHARED" review/b85 "$ROOT/b85"
  git -C "$SHARED" branch --no-track review/c85 origin/main || die "branch c85 failed"
  local shim85="$TMP/shim85" root85="$ROOT"
  mkdir -p "$shim85" || die "mkdir shim85 failed"
  # The first `worktree remove` runs for real, then swaps the root for an
  # empty directory of the same name: the later worktree, the removed one's
  # branch, the metadata removal and the branch pass all come after the swap.
  cat > "$shim85/git" <<SHIM || die "shim85 write failed"
#!/usr/bin/env bash
set -euo pipefail
if [[ "\$*" == *"worktree remove"* && ! -e "$shim85/done" ]]; then
  "$real_git" "\$@"
  : > "$shim85/done"
  mv "$root85" "$root85.moved"
  mkdir "$root85"
  exit 0
fi
exec "$real_git" "\$@"
SHIM
  chmod +x "$shim85/git" || die "chmod shim85 failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$shim85:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "87. a root replaced during the run stops every later removal, deletion and metadata removal"
  if (( RC == 2 )) && [[ -e "$shim85/done" ]] && [[ "$OUT" == *"worktree root was replaced"* ]] \
    && listed "$SHARED" "$ROOT/b85" && [[ -d "$root85.moved/b85" ]] \
    && has_branch "$SHARED" review/a85 && has_branch "$SHARED" review/b85 && has_branch "$SHARED" review/c85; then
    pass; else fail "root replaced mid-run: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 88. a root that is not the one the caller proved decides nothing.
  mk_repo eightysix
  add_wt "$SHARED" review/a86 "$ROOT/a86"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PRUNE_ROOT_ID="0:0" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "88. a root other than the one PRUNE_ROOT_ID names is exit 1, no JSON, nothing removed"
  if (( RC == 1 )) && [[ -z "$OUT" && -d "$ROOT/a86" && "$ERRTEXT" == *PRUNE_ROOT_ID* ]] && has_branch "$SHARED" review/a86; then
    pass; else fail "caller root id: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 89. a root that becomes unlistable during the run is a changed root.
  if [[ "$(id -u)" == 0 ]]; then
    echo "89. skipped: root lists every directory"
  else
    mk_repo eightynine
    add_wt "$SHARED" review/a89 "$ROOT/a89"
    add_wt "$SHARED" review/b89 "$ROOT/b89"
    local shim89="$TMP/shim89" root89="$ROOT"
    mkdir -p "$shim89" || die "mkdir shim89 failed"
    # The first `worktree remove` runs for real, then the root loses every
    # permission: same directory, same inode, but nothing below it is readable.
    cat > "$shim89/git" <<SHIM || die "shim89 write failed"
#!/usr/bin/env bash
set -euo pipefail
if [[ "\$*" == *"worktree remove"* && ! -e "$shim89/done" ]]; then
  "$real_git" "\$@"
  : > "$shim89/done"
  chmod 000 "$root89"
  exit 0
fi
exec "$real_git" "\$@"
SHIM
    chmod +x "$shim89/git" || die "chmod shim89 failed"
    RUN_SEQ=$((RUN_SEQ+1))
    OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$shim89:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
    ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
    chmod 755 "$root89" || die "restore root89 failed"
    echo "89. a root that becomes unlistable during the run stops every later destructive step"
    if (( RC == 2 )) && [[ -e "$shim89/done" ]] && [[ "$OUT" == *"worktree root was replaced or became unreadable"* ]] \
      && listed "$SHARED" "$ROOT/b89" && [[ -d "$ROOT/b89" ]] \
      && has_branch "$SHARED" review/a89 && has_branch "$SHARED" review/b89; then
      pass; else fail "root unlistable mid-run: rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 90. a root renamed inside the metadata step keeps its live worktrees' entries.
  mk_repo ninety
  add_wt "$SHARED" review/gone90 "$ROOT/gone90"
  rm -rf "$ROOT/gone90" || die "rm gone90 failed"
  add_wt "$SHARED" review/live90 "$ROOT/live90"; commit_in "$ROOT/live90" live
  local shim90="$TMP/shim90" moved90="$ROOT.moved90"
  mkdir -p "$shim90" || die "mkdir shim90 failed"
  # The metadata step's first git call (a whole-repository `worktree prune`, a
  # per-entry `worktree remove`, or the admin-directory lookup) runs just after
  # the root's identity was re-proven; the shim renames the root first, inside
  # that window.
  cat > "$shim90/git" <<SHIM || die "shim90 write failed"
#!/usr/bin/env bash
set -euo pipefail
if [[ ( "\$*" == *"worktree prune"* || "\$*" == *"worktree remove"* || "\$*" == *"--git-common-dir"* ) && ! -e "$shim90/done" ]]; then
  : > "$shim90/done"
  mv "$ROOT" "$moved90"
fi
exec "$real_git" "\$@"
SHIM
  chmod +x "$shim90/git" || die "chmod shim90 failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$shim90:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  if [[ -e "$moved90" ]]; then mv "$moved90" "$ROOT" || die "restore root after 90 failed"; fi
  echo "90. a root renamed during the metadata step keeps the registration of every worktree it holds"
  if [[ -e "$shim90/done" ]] && listed "$SHARED" "$ROOT/live90" && [[ -d "$ROOT/live90" ]] \
    && ! listed "$SHARED" "$ROOT/gone90" && has_branch "$SHARED" review/live90; then
    pass; else fail "root moved at the metadata step: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 91. a live entry that cannot be locked stops the prune.
  if [[ "$(id -u)" == 0 ]]; then
    echo "91. skipped: root writes into any directory"
  else
    mk_repo ninetyone
    add_wt "$SHARED" review/gone91 "$ROOT/gone91"
    rm -rf "$ROOT/gone91" || die "rm gone91 failed"
    add_wt "$SHARED" review/live91 "$ROOT/live91"; commit_in "$ROOT/live91" live91
    # Its admin entry refuses the lock file; git still reads it.
    chmod 555 "$SHARED/.git/worktrees/live91" || die "chmod live91 admin failed"
    run "$SHARED"
    chmod 755 "$SHARED/.git/worktrees/live91" || die "restore live91 admin failed"
    echo "91. a lock that cannot be taken stops the prune and drops nothing"
    if (( RC == 2 )) && [[ "$OUT" == *"could not lock it"*"re-run"* ]] \
      && listed "$SHARED" "$ROOT/gone91" && has_branch "$SHARED" review/gone91 \
      && listed "$SHARED" "$ROOT/live91" && [[ "$(branches_deleted)" != *review/gone91* ]]; then
      pass; else fail "lock fails: rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 92. a worktree that reappears before the cleanup is never touched.
  mk_repo ninetytwo
  add_wt "$SHARED" review/back92 "$ROOT/back92"; commit_in "$ROOT/back92" kept92
  local tip92 aside92="$TMP/aside92" shim92="$TMP/shim92"
  tip92="$(git -C "$ROOT/back92" rev-parse HEAD)" || die "rev-parse back92 failed"
  mv "$ROOT/back92" "$aside92" || die "move back92 aside failed"
  mkdir -p "$shim92" || die "mkdir shim92 failed"
  # Gone at the inventory, back on disk when the cleanup's first git call runs.
  cat > "$shim92/git" <<SHIM || die "shim92 write failed"
#!/usr/bin/env bash
set -euo pipefail
if [[ ( "\$*" == *"worktree prune"* || "\$*" == *"worktree remove"* || "\$*" == *"--git-common-dir"* ) && ! -e "$shim92/done" ]]; then
  : > "$shim92/done"
  mv "$aside92" "$ROOT/back92"
fi
exec "$real_git" "\$@"
SHIM
  chmod +x "$shim92/git" || die "chmod shim92 failed"
  RUN_SEQ=$((RUN_SEQ+1))
  OUT="$(env WORKTREE_ROOT="$ROOT" PRUNE_IDLE_HOURS=0 PATH="$shim92:$PATH" bash "$SCRIPT" "$SHARED" 2>"$TMP/err.$RUN_SEQ")"; RC=$?
  ERRTEXT="$(cat "$TMP/err.$RUN_SEQ")"
  echo "92. a worktree moved back before the cleanup keeps its files, commits and registration"
  if [[ -e "$shim92/done" ]] && [[ -f "$ROOT/back92/kept92" ]] && listed "$SHARED" "$ROOT/back92" \
    && [[ "$(git -C "$SHARED" rev-parse refs/heads/review/back92)" == "$tip92" ]] \
    && [[ "$(git -C "$ROOT/back92" rev-parse HEAD)" == "$tip92" ]]; then
    pass; else fail "path reappears: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 93. a vanished registration outside the root is dropped as well.
  mk_repo ninetythree
  add_wt "$SHARED" review/out93 "$TMP/outside93"
  rm -rf "$TMP/outside93" || die "rm outside93 failed"
  run "$SHARED"
  echo "93. a vanished registration outside the worktree root is dropped"
  if (( RC == 0 )) && [[ "$(kept_reason "$TMP/outside93")" == prunable ]] && ! listed "$SHARED" "$TMP/outside93"; then
    pass; else fail "stale outside root: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 94. a relative-path registration is found and dropped.
  mk_repo ninetyfour
  local rel94_rc=0
  git -C "$SHARED" worktree add -q --relative-paths -b review/rel94 "$ROOT/rel94" origin/main >"$TMP/rel94.out" 2>&1 || rel94_rc=$?
  if (( rel94_rc != 0 )) && grep -q -- '--relative-paths' "$TMP/rel94.out"; then
    echo "94. skipped: this git has no --relative-paths ($(tr '\n' ' ' < "$TMP/rel94.out"))"
  elif (( rel94_rc != 0 )); then
    die "worktree add --relative-paths failed: $(cat "$TMP/rel94.out")"
  else
    grep -q '^\.\.' "$SHARED/.git/worktrees/rel94/gitdir" || die "fixture gitdir is not relative: $(cat "$SHARED/.git/worktrees/rel94/gitdir")"
    rm -rf "$ROOT/rel94" || die "rm rel94 failed"
    run "$SHARED"
    echo "94. a vanished registration with a relative gitdir is dropped"
    if (( RC == 0 )) && [[ "$(kept_reason "$ROOT/rel94")" == prunable ]] && ! listed "$SHARED" "$ROOT/rel94"; then
      pass; else fail "relative gitdir: rc=$RC out=$OUT err=$ERRTEXT"; fi
  fi

  # --- 95. an entry someone else locked keeps that lock; this run leaves none.
  mk_repo ninetyfive
  add_wt "$SHARED" review/held95 "$ROOT/held95"; commit_in "$ROOT/held95" held95
  git -C "$SHARED" worktree lock --reason "operator hold" "$ROOT/held95" || die "lock held95 failed"
  add_wt "$SHARED" review/other95 "$ROOT/other95"; commit_in "$ROOT/other95" other95
  add_wt "$SHARED" review/gone95 "$ROOT/gone95"
  rm -rf "$ROOT/gone95" || die "rm gone95 failed"
  run "$SHARED"
  echo "95. an operator's lock survives the run and the run leaves no lock of its own"
  if (( RC == 0 )) && [[ "$(lock_of "$SHARED" "$ROOT/held95")" == "locked:operator hold" ]] \
    && [[ "$(lock_of "$SHARED" "$ROOT/other95")" == unlocked ]] && ! listed "$SHARED" "$ROOT/gone95"; then
    pass; else fail "operator lock: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 96. a killed run's lock is released; a live run's is not.
  mk_repo ninetysix
  local dead96
  bash -c 'exit 0' &
  dead96=$!
  wait "$dead96" || die "the short-lived process for 96 failed"
  add_wt "$SHARED" review/left96 "$ROOT/left96"; commit_in "$ROOT/left96" left96
  git -C "$SHARED" worktree lock --reason "prune-worktrees:${dead96}:crashed" "$ROOT/left96" || die "lock left96 failed"
  add_wt "$SHARED" review/busy96 "$ROOT/busy96"; commit_in "$ROOT/busy96" busy96
  git -C "$SHARED" worktree lock --reason "prune-worktrees:$$:running" "$ROOT/busy96" || die "lock busy96 failed"
  run "$SHARED"
  echo "96. a lock left by a killed prune is released; one held by a live prune stays"
  if (( RC == 0 )) && [[ "$(lock_of "$SHARED" "$ROOT/left96")" == unlocked ]] \
    && [[ "$(kept_reason "$ROOT/left96")" == unpushed ]] \
    && [[ "$(lock_of "$SHARED" "$ROOT/busy96")" == "locked:prune-worktrees:$$:running" ]]; then
    pass; else fail "stale lock: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 97. a pull-request head holds a squash-merged worktree's commit.
  mk_repo ninetyseven
  add_wt "$SHARED" feat/squashed97 "$ROOT/sq97"; commit_in "$ROOT/sq97" sq97
  quiet "push the pull-request head failed" git -C "$ROOT/sq97" push -q origin HEAD:refs/pull/7/head
  add_wt "$SHARED" feat/lonely97 "$ROOT/lonely97"; commit_in "$ROOT/lonely97" lonely97
  local tree97 pr97
  tree97="$(git -C "$SHARED" rev-parse 'origin/main^{tree}')" || die "rev-parse tree failed"
  pr97="$(git -C "$SHARED" -c user.name=t -c user.email=t@t commit-tree -p origin/main -m pr8 "$tree97")" || die "commit-tree failed"
  git -C "$SHARED" branch --no-track pr-only97 "$pr97" || die "branch pr-only97 failed"
  quiet "push the second pull-request head failed" git -C "$SHARED" push -q origin "$pr97:refs/pull/8/head"
  run "$SHARED"
  echo "97. a commit only a pull-request head holds is removed or deleted; an unpushed one is kept"
  if (( RC == 0 )) && ! listed "$SHARED" "$ROOT/sq97" && ! has_branch "$SHARED" feat/squashed97 \
    && ! has_branch "$SHARED" pr-only97 && grep -qxF pr-only97 <<<"$(branches_deleted)" \
    && [[ "$(kept_reason "$ROOT/lonely97")" == unpushed ]] && [[ "$(kept_field "$ROOT/lonely97" unpushed_commits)" == 1 ]]; then
    pass; else fail "pull-request head: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 98. a dead holder's lock is released; a live or free-text lock stays.
  mk_repo ninetyeight
  local helper dead98 n98
  helper="$(dirname "$SCRIPT")/../worktree-lock.py"
  dead98="$(dead_pid)"
  for n98 in dead98 live98 free98 dirty98; do
    add_wt "$SHARED" "feat/$n98" "$ROOT/$n98"; commit_in "$ROOT/$n98" "$n98"
    quiet "push feat/$n98 failed" git -C "$ROOT/$n98" push -q origin "feat/$n98"
  done
  printf 'scratch\n' > "$ROOT/dirty98/scratch" || die "write dirty98 scratch failed"
  git -C "$SHARED" fetch -q origin || die "fetch for 98 failed"
  git -C "$SHARED" worktree lock --reason "coding-policy-holder/v1 pid=${dead98} start=1600000000 run=factory-98" "$ROOT/dead98" || die "lock dead98 failed"
  git -C "$SHARED" worktree lock --reason "coding-policy-holder/v1 pid=${dead98} start=1600000000 run=dirty-98" "$ROOT/dirty98" || die "lock dirty98 failed"
  git -C "$SHARED" worktree lock --reason "factory-98-writer-ab12" "$ROOT/free98" || die "lock free98 failed"
  (cd "$SHARED" && python3 "$helper" --lock "$ROOT/live98" --pid "$$" --run-id live-98 >/dev/null) || die "helper lock live98 failed"
  local live98_lock
  live98_lock="$(lock_of "$SHARED" "$ROOT/live98")"
  run "$SHARED"
  echo "98. a dead holder's lock is released and the worktree judged; a live holder's and a free-text lock stay"
  if (( RC == 0 )) && ! listed "$SHARED" "$ROOT/dead98" && ! has_branch "$SHARED" feat/dead98 \
    && [[ "$(released_paths | sort | tr '\n' ' ')" == "$ROOT/dead98 $ROOT/dirty98 " ]] \
    && backup_has_untracked "$SHARED" "$(removed_backup "$ROOT/dirty98")" scratch && ! listed "$SHARED" "$ROOT/dirty98" \
    && [[ "$live98_lock" == "locked:coding-policy-holder/v1 pid=$$ start="* ]] \
    && [[ "$(lock_of "$SHARED" "$ROOT/live98")" == "$live98_lock" ]] && [[ "$(kept_reason "$ROOT/live98")" == locked ]] \
    && [[ "$(lock_of "$SHARED" "$ROOT/free98")" == "locked:factory-98-writer-ab12" ]] && [[ "$(kept_reason "$ROOT/free98")" == locked ]]; then
    pass; else fail "dead holder: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 99. a dry run previews the release; activity within IDLE_HOURS keeps the lock.
  mk_repo ninetynine
  local dead99
  dead99="$(dead_pid)"
  add_wt "$SHARED" feat/old99 "$ROOT/old99"; commit_in "$ROOT/old99" old99
  quiet "push feat/old99 failed" git -C "$ROOT/old99" push -q origin feat/old99
  add_wt "$SHARED" feat/fresh99 "$ROOT/fresh99"; commit_in "$ROOT/fresh99" fresh99
  quiet "push feat/fresh99 failed" git -C "$ROOT/fresh99" push -q origin feat/fresh99
  git -C "$SHARED" fetch -q origin || die "fetch for 99 failed"
  for n98 in old99 fresh99; do
    git -C "$SHARED" worktree lock --reason "coding-policy-holder/v1 pid=${dead99} start=1600000000 run=${n98}" "$ROOT/$n98" || die "lock $n98 failed"
  done
  age_wt "$ROOT/old99"
  # Twelve hours before the fixed clock, in UTC like IDLE_NOW whatever the
  # host's zone.
  TZ=UTC touch -t 202001091200 "$ROOT/fresh99" || die "touch fresh99 failed"
  local fresh_gitdir; fresh_gitdir="$(git -C "$ROOT/fresh99" rev-parse --absolute-git-dir)" || die "rev-parse fresh99 failed"
  TZ=UTC touch -t 202001091200 "$fresh_gitdir/HEAD" "$fresh_gitdir/index" "$fresh_gitdir/logs/HEAD" || die "touch fresh99 gitdir failed"
  TZ=UTC find "$ROOT/fresh99" -path "$ROOT/fresh99/.git" -prune -o -exec touch -h -t 202001091200 {} + || die "touch fresh99 files failed"
  IDLE_ARGS=(--dry-run)
  idle_run
  IDLE_ARGS=()
  echo "99. a dry run previews a dead holder's release and unlocks nothing; recent activity keeps the lock"
  if (( RC == 0 )) && [[ "$(field dry_run)" == True ]] && [[ "$(released_paths)" == "$ROOT/old99" ]] \
    && grep -qxF "$ROOT/old99" <<<"$(removed_paths)" && listed "$SHARED" "$ROOT/old99" \
    && [[ "$(lock_of "$SHARED" "$ROOT/old99")" == "locked:coding-policy-holder/v1 pid=${dead99} start=1600000000 run=old99" ]] \
    && [[ "$(kept_reason "$ROOT/fresh99")" == locked ]] \
    && [[ "$(lock_of "$SHARED" "$ROOT/fresh99")" == "locked:coding-policy-holder/v1 pid=${dead99} start=1600000000 run=fresh99" ]]; then
    pass; else fail "dry-run release: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 100. without the lock helper beside it, no lock is judged stale.
  mk_repo hundred
  local lone="$TMP/lone/lib" dead100 saved_script="$SCRIPT"
  mkdir -p "$lone" || die "mkdir $lone failed"
  cp "$SCRIPT" "$lone/prune-worktrees.sh" || die "copy the script failed"
  dead100="$(dead_pid)"
  add_wt "$SHARED" feat/h100 "$ROOT/h100"; commit_in "$ROOT/h100" h100
  quiet "push feat/h100 failed" git -C "$ROOT/h100" push -q origin feat/h100
  git -C "$SHARED" worktree lock --reason "coding-policy-holder/v1 pid=${dead100} start=1600000000 run=h100" "$ROOT/h100" || die "lock h100 failed"
  SCRIPT="$lone/prune-worktrees.sh"
  run "$SHARED"
  SCRIPT="$saved_script"
  echo "100. without worktree-lock.py beside it, a dead holder's lock stays"
  if (( RC == 0 )) && [[ "$(kept_reason "$ROOT/h100")" == locked ]] && [[ -z "$(released_paths)" ]] \
    && [[ "$ERRTEXT" == *"worktree-lock.py not found"* ]]; then
    pass; else fail "no helper: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 101. a directory replaced after its judgment is not removed.
  mk_repo hundredone
  local swap="$TMP/swap101"
  quiet "swap101 add failed" git -C "$SHARED" worktree add -q --detach "$swap" origin/main
  age_wt "$swap"
  mkdir -p "$TMP/shim101" || die "mkdir shim101 failed"
  # The second read of origin's tips, the one just before the removal, first
  # swaps the worktree for a copy of itself.
  # shellcheck disable=SC2016  # The shim's "$@" and $a must expand in the shim, not here.
  printf '#!/usr/bin/env bash\nset -euo pipefail\nfor a in "$@"; do if [[ "$a" == "refs/pull/*/head" ]]; then printf x >> %q; if [[ "$(cat %q)" == xx ]]; then mv %q %q && cp -Rp %q %q; fi; fi; done\nexec %q "$@"\n' \
    "$TMP/shim101/n" "$TMP/shim101/n" "$swap" "$swap.orig" "$swap.orig" "$swap" "$real_git" > "$TMP/shim101/git" || die "shim101 write failed"
  chmod +x "$TMP/shim101/git" || die "chmod shim101 failed"
  idle_run PATH="$TMP/shim101:$PATH"
  echo "101. a worktree directory replaced after its judgment is kept as changed"
  if [[ "$(kept_reason "$swap")" == changed ]] && [[ -d "$swap" ]] && listed "$SHARED" "$swap" \
    && [[ "$ERRTEXT" == *"replaced or became unreadable"* ]]; then
    pass; else fail "replaced dir: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 102. a dead holder's lock outside the root is released.
  mk_repo hundredtwo
  local dead102 out102="$TMP/out102"
  dead102="$(dead_pid)"
  quiet "out102 add failed" git -C "$SHARED" worktree add -q -b feat/out102 "$out102" origin/main
  commit_in "$out102" out102
  quiet "push feat/out102 failed" git -C "$out102" push -q origin feat/out102
  git -C "$SHARED" fetch -q origin || die "fetch for 102 failed"
  git -C "$SHARED" worktree lock --reason "coding-policy-holder/v1 pid=${dead102} start=1600000000 run=out102" "$out102" || die "lock out102 failed"
  run "$SHARED"
  echo "102. a dead holder's lock outside the root is released and the worktree removed"
  if (( RC == 0 )) && [[ "$(released_paths)" == "$out102" ]] && ! listed "$SHARED" "$out102" && ! has_branch "$SHARED" feat/out102; then
    pass; else fail "dead holder outside: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 103. the main worktree is never judged.
  mk_repo hundredthree
  quiet "main switch failed" git -C "$SHARED" switch -q -c side103 origin/main
  local linked103="$ROOT/linked103"
  add_wt "$SHARED" feat/linked103 "$linked103"
  run "$linked103"
  echo "103. run from a linked checkout, the main worktree is never judged or removed"
  if (( RC == 0 )) && [[ -d "$SHARED/.git" ]] && ! mentions_path "$SHARED" && has_branch "$SHARED" side103; then
    pass; else fail "main worktree: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 104. a husk git calls prunable is pruned, never a failure.
  mk_repo hundredfour
  local husk_in="$ROOT/husk104" husk_out="$TMP/husk104-out" husk_lock="$TMP/husk104-locked"
  add_wt "$SHARED" feat/husk104 "$husk_in"
  quiet "husk_out add failed" git -C "$SHARED" worktree add -q --detach "$husk_out" origin/main
  quiet "husk_lock add failed" git -C "$SHARED" worktree add -q -b feat/husklock104 "$husk_lock" origin/main
  printf 'left behind\n' > "$husk_out/notes" || die "write husk_out notes failed"
  rm "$husk_in/.git" "$husk_out/.git" "$husk_lock/.git" || die "remove the husks' .git files failed"
  git -C "$SHARED" worktree lock --reason "operator hold" "$husk_lock" || die "lock husk_lock failed"
  run "$SHARED" --dry-run
  echo "104a. a dry run reports husks as prunable and keeps their registrations"
  if (( RC == 0 )) && [[ "$(kept_reason "$husk_in")" == prunable ]] && [[ "$(kept_reason "$husk_out")" == prunable ]] \
    && listed "$SHARED" "$husk_in" && listed "$SHARED" "$husk_out"; then
    pass; else fail "husk dry run: rc=$RC out=$OUT err=$ERRTEXT"; fi
  run "$SHARED"
  echo "104b. a live run drops husk registrations, keeps their directories and files, and leaves a locked husk alone"
  if (( RC == 0 )) && [[ "$(kept_reason "$husk_in")" == prunable ]] && [[ "$(kept_reason "$husk_out")" == prunable ]] \
    && ! listed "$SHARED" "$husk_in" && ! listed "$SHARED" "$husk_out" \
    && [[ -d "$husk_in" ]] && [[ "$(cat "$husk_out/notes")" == "left behind" ]] \
    && ! has_branch "$SHARED" feat/husk104 \
    && [[ "$(kept_reason "$husk_lock")" == locked ]] && listed "$SHARED" "$husk_lock" && has_branch "$SHARED" feat/husklock104; then
    pass; else fail "husk live run: rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 105. a lock a killed git left on origin/HEAD.
  mk_repo onefive
  add_wt "$SHARED" review/merged105 "$ROOT/onefive-merged"
  : > "$SHARED/.git/refs/remotes/origin/HEAD.lock" || die "lock write failed"
  run "$SHARED"
  echo "105a. a stale origin/HEAD lock blocks nothing while origin's default is unchanged"
  if (( RC == 0 )) && [[ "$(field default_branch)" == main ]] && [[ "$(removed_paths)" == "$ROOT/onefive-merged" ]] \
    && [[ -e "$SHARED/.git/refs/remotes/origin/HEAD.lock" ]]; then
    pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  git -C "$SEED" push -q origin main:refs/heads/trunk || die "push trunk failed"
  git -C "$BARE" symbolic-ref HEAD refs/heads/trunk || die "bare HEAD failed"
  head_before="$(cat "$SHARED/.git/refs/remotes/origin/HEAD")" || die "read HEAD failed"
  run "$SHARED"
  echo "105b. once origin's default moves, the stale lock is exit 1 naming the lock, origin/HEAD unchanged"
  if (( RC == 1 )) && [[ -z "$OUT" ]] && [[ "$ERRTEXT" == *"refs/remotes/origin/HEAD.lock stops rewriting origin/HEAD for origin's default 'trunk'"* ]] \
    && [[ "$(cat "$SHARED/.git/refs/remotes/origin/HEAD")" == "$head_before" ]]; then
    pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  rm "$SHARED/.git/refs/remotes/origin/HEAD.lock" || die "lock removal failed"
  run "$SHARED"
  echo "105c. without the lock the moved default is written to origin/HEAD"
  if (( RC == 0 )) && [[ "$(field default_branch)" == trunk ]] \
    && [[ "$(git -C "$SHARED" symbolic-ref refs/remotes/origin/HEAD)" == refs/remotes/origin/trunk ]]; then
    pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  # --- 14. usage / not a repo.
  run
  echo "14a. usage is exit 1 with no JSON"
  if (( RC == 1 )) && [[ -z "$OUT" ]] && [[ "$ERRTEXT" == *usage* ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  mkdir -p "$TMP/notrepo" || die "mkdir failed"
  run "$TMP/notrepo"
  echo "14b. a non-repository is exit 1"
  if (( RC == 1 )) && [[ -z "$OUT" ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi
  run "$SHARED" --bogus
  echo "14c. an unknown flag is exit 1"
  if (( RC == 1 )) && [[ -z "$OUT" ]]; then pass; else fail "rc=$RC out=$OUT err=$ERRTEXT"; fi

  echo
  echo "passed=$PASS failed=$FAIL"
  (( FAIL == 0 ))
}

# Entry-point guard (rules/file-hygiene.md).
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
