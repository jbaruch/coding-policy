# Agent Worktree Isolation

## When to Isolate

- Any task that writes to the repo AND may run concurrently with another agent — branch work, file edits, scripted refactors, dependency upgrades, releases
- Read-only inspection on the shared checkout is permitted: `Grep`, `Read`, `Glob`, non-mutating `Bash` like `git status`
- Isolation becomes mandatory the moment the task crosses into mutating tools: `Edit`, `Write`, side-effecting `Bash`, branch creation
- Single-machine single-agent workflows may use worktrees but are not required to

## Main Checkout

- The session whose working directory is the main checkout owns it, with or without an orchestrator such as a Factory foreman
- At session start and after each merge it lands, the owner fast-forwards the local default branch to the fetched origin default when the checkout is clean and on that branch
- Otherwise, except for the owner's own clean task branch below, the owner reports the checkout's branch and its uncommitted or unpushed state and leaves them in place. It never resets, stashes, switches or discards them on its own authority
- The owner does not poll for merges by others. Session start and its own merges are enough
- Upkeep does not wait for workers to finish. An orchestrator never assigns a worker the main checkout as its working directory
- Other agents change the main checkout only through the safe fast-forward in `rules/sync-before-work.md` and the post-merge order under Cleanup
- The owner's own task work follows When to Isolate
- If the main checkout is on the owner's own task branch, the owner moves that work to a worktree and, when the checkout is clean, returns it to the default branch. Otherwise it reports the state and asks

## How to Isolate

- "Worktree" here means an additional working tree created via `git worktree add` — distinct from the base checkout, on its own branch, sharing the same `.git` object store
- Create worktrees under the worktree root, `~/.worktrees` unless `WORKTREE_ROOT` names another
- For an independent session, use `git worktree add -b <task-branch> ~/.worktrees/<repo>-<task>` to create an isolated checkout on a new branch (or `git worktree add ~/.worktrees/<repo>-<task> <existing-branch>` to attach to one that already exists), then `cd` in before any mutating operation

## Cleanup

- A worktree's lifecycle ends when its branch merges or the worktree is abandoned
- A review or scratch worktree — detached, or on a branch that never merges — ends with the session it serves
- Whoever launches that session removes its worktree with `git worktree remove <path>` when the session ends
- Session inputs, a review's `REVIEW_INPUT.txt` included, live outside the worktree
- An input that must live inside it is listed in `info/exclude` before it is written; `git rev-parse --git-path info/exclude` names that file
- An idle clean worktree whose HEAD origin holds counts as abandoned
- The agent removes its own worktree after the merge
- When the worktree's branch lands via `skills/release/SKILL.md` Step 7, the post-merge order is mandatory: `cd` back to the base checkout → fast-forward base `main` → check the worktree for a lock → `git worktree remove <worktree-path>` → `git branch -d <branch>`. Teardown precedes branch delete
- The lock check runs `skills/release/worktree-lock.py <worktree-path>` from the base checkout
- It prints `{"path", "locked", "reason", "holder"}`, with `reason` `null` for a lock that supplies none
- On exit 1, fix the cause its stderr names and re-run it before teardown
- Narrow exception for a locked worktree in that post-merge order. Preconditions:
  1. The worktree's branch landed via `skills/release/SKILL.md` Step 7.
  2. The lock check reports `"locked": true`.
- The locked worktree belongs to its lock holder
- Skip `git worktree remove` and `git branch -d` for it
- Never force its removal or unlock it
- Report the worktree path, its branch and the lock reason as left to its lock holder
- Report a `null` reason as `no reason supplied`
- The merge counts as delivered
- Every unlocked worktree follows the post-merge order
- Use `git worktree remove <path>`; never `rm -rf` the directory
- A process that locks a worktree for its own lifetime locks it with `skills/release/worktree-lock.py --lock <path> --pid <its pid> --run-id <run-id>`
- That script's docstring owns the holder lock format and its liveness test
- Only its holder releases any other lock
- The session-start hook `skills/release/hooks/check-leftover-worktrees.sh` cleans the session's own repository, natively and under tessl
- When a session ends inside a linked worktree, `skills/release/hooks/worktree-closeout.py` (docstring) retires that worktree once the session lets go of it, under the same removal predicates with the idle window waived; Antigravity has no session-end event, so there the session-start hook is the only cleanup
- A worktree holding `.factory-input` belongs to the software-factory foreman, which owns its closeout; the session-end closeout leaves it alone
- It removes an idle clean worktree whose HEAD an origin branch or pull-request head holds, or whose HEAD landed on origin's default branch by squash or rebase, inside the worktree root or outside it
- It never judges the main worktree or the session's own checkout
- It releases a holder lock whose holder is dead once the worktree is idle, then judges the worktree as unlocked
- It deletes a local branch whose tip origin holds, whose tip origin's default branch contains, or whose tip landed there by squash or rebase
- GitHub's delete-branch-on-merge setting handles merged PR branches on origin
- The removal and deletion predicates live in `skills/release/lib/prune-worktrees.sh` (top-of-file docstring)
- Whether work landed is `skills/release/landed-proof.py` (docstring); an orchestrator deciding that a task is done calls it instead of its own check
- An idle worktree with uncommitted work, or with commits that landed only by squash or rebase, whose commits origin holds or whose HEAD landed, is backed up first by `skills/release/worktree-backup.py` (docstring), then removed; one whose untracked files exceed the backup limits is kept and reported
- Narrow exception to Preserve unrelated work for that backup-then-remove, by operator decision on 2026-12-16 (#972). Preconditions:
  1. The worktree was idle, verified unchanged since its backup, and no process worked inside it immediately before the removal.
  2. The removal is a plain `git worktree remove`, which refuses tracked and untracked changes made after the backup.
- Under those preconditions, a change git's removal cannot see, made between that final verification and the removal, may be lost: an ignored file, an empty directory or a permission-only change; that window is accepted
- Every change made after the backup and before that final verification keeps the worktree and puts its work back, and so does a tracked or untracked change git's removal refuses
- A worktree backup nobody restored within 30 days is deleted by the same cleanup, with its refs, and each deletion is reported (operator decision, 2026-12-16)
- Its tagged stash entry is deleted with it only when it is the sole entry in the shared stash, by compare-and-swap; git cannot drop one entry among others atomically, so a shared one stays and the report names it
- An idle worktree holding commits origin lacks is reported, never removed automatically
- An idle worktree eligible for cleanup judgment (not locked, in use or holding a nested repository) is kept and reported for review when a bisect, rebase, merge, cherry-pick or revert is in progress in it, when it holds untracked or ignored credential-named files, or when it holds a socket, FIFO or device file, which git ignores, no backup can hold and removal would delete; only file names are read
- Cleanup never walks, backs up from or removes anything that resolves into cloud-synced storage (`~/Library/CloudStorage`, iCloud's `~/Library/Mobile Documents`), including through symlinks
- `skills/release/worktree-explain.py <root>` says what each entry of the worktree root is and who owns it (docstring), including entries no repository's cleanup sees
- A local branch holding work origin's default branch lacks is never deleted automatically
- It is reported once idle
- A protected branch on origin is never touched or reported
- Leave no orphans in `git worktree list`

## Exception — Single-Reader Inspection

- Read-only inspection on the main checkout is permitted even with other agents active
- The exception evaporates the moment the inspection turns into "let me fix this one thing" — isolate first, mutate inside the worktree
