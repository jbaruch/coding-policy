# Release-Skill Publication Reference

Step 7 names the publication gates in order and leaves the mechanics here: how each channel is recognized, the command for each gate, and the exit-code contract of each helper. Pulled out of SKILL.md to keep the ordered execution plan scannable.

Each command block resolves `KS` with the same installed-plugin bootstrap. Each block runs in a fresh shell, so a value one block prints reaches the next as a placeholder you fill in (`<pre>`, `<tessl-run-id>`, `<current>`), never as a shell variable.

The confirmation a release owes is keyed on the publication, never on the package. A package that publishes through more than one channel owes the duty once per publication, each confirmed against the channel that carried it (`skills/release/references/release-contract.md` Publication Confirmation).

## Recognizing the channels

Read the repo's publish workflow and its manifest:

- **Tessl** — a Tessl plugin manifest (`.tessl-plugin/plugin.json`, legacy `tile.json`), or a publish path calling `tessl plugin publish` or `tesslio/patch-version-publish`
- **GitHub tag/asset** — a workflow that creates a published release and assets at an immutable tag, including `acr publish`; its trigger may be a tag push or a merge push
- **Both** — every gate marked Tessl AND every gate marked tag/asset, each read from its own channel. A green GitHub release confirms nothing about a pending Tessl moderation, and a cleared Tessl publish confirms nothing about an absent GitHub asset

## Before the merge — Tessl registry baseline

A publication on another channel skips this gate.

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/registry-baseline.sh" <workspace> <plugin>
```

Exit 0 prints the version or the verified `unpublished` sentinel; record it as `<pre>`. Exit 3 requires `tessl login`, then re-running the baseline capture. Any other exit also stops the release before merge. Empty or guessed baselines are invalid. The output and refusal contract belongs to `skills/release/registry-baseline.sh`.

## After the merge — GitHub tag/asset: push the tag

Push the tag below only when the inspected workflow is tag-triggered. A merge-triggered dual publisher creates its own tag from the reviewed source commit; skip this command and resolve the merge-triggered run instead. Never move a tag or create a competing tag. The version follows SKILL.md Step 3.

```bash
git tag <tag> && git push origin <tag>
```

## After the merge — every publication: resolve and watch its run

Readback of an existing central fleet publication follows
`skills/release/references/fleet-publication.md` in full for selection, watching
and confirmation. Keep the captured baseline and actual consumer merge SHA.
The commands below retain the ordinary consumer-push and tag publication modes.

For push-triggered publication, bind resolution to the workflow, the exact commit, the `push` event and the ref that fired it, never to "latest on main". The coding-policy-only deliberate manifest-only release follows the walkthrough below. The lookup polls until the run is listed, past the publish workflow's enqueue latency.

Each channel uses its actual publisher run. Separate workflows have separate ids. A merge-triggered workflow containing both publication jobs uses one id for both independent confirmation helpers; it still owes both sets of artifact evidence.

**Tessl** — the publish workflow fires on the merge commit. Read that commit and record it as `<merge-sha>`:

```bash
gh pr view <N> --json mergeCommit --jq '.mergeCommit.oid'
```

Resolve its run:

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/resolve-publish-run.sh" <owner> <repo> <merge-sha> "<tessl-publish-workflow>"
```

Record the emitted `database_id` as `<tessl-run-id>` and watch it:

```bash
gh run watch <tessl-run-id> --interval 30
```

**Tag-triggered GitHub tag/asset** — its run carries the pushed tag as `headBranch`. Read the commit the tag points at and record it as `<tag-sha>`:

```bash
git rev-list -n 1 "<tag>"
```

Resolve its run, passing the tag as the fifth argument and its commit as the third:

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/resolve-publish-run.sh" <owner> <repo> <tag-sha> "<tag-publish-workflow>" "<tag>"
```

Record the emitted `database_id` as `<tag-run-id>` and watch it:

```bash
gh run watch <tag-run-id> --interval 30
```

**Merge-triggered dual publisher** — resolve the workflow with the reviewed merge SHA, `push` event and default-branch ref, using the same command as the Tessl merge-triggered case. It creates `v<version>` itself: the explicit manifest version for an `as-is` publisher, or the published version on the bump commit for an auto-bump publisher. Record that id for both channels, watch it once, and independently verify the Tessl registry/moderation and the exact GitHub tag/assets. The ACR owner receives the triggering source SHA and refuses source outside the fetched default history. A Tessl-only run never substitutes for an ACR publisher run.

Omit `--exit-status` from the push-triggered publisher watch. Read the run conclusion through each channel's confirmation helper — `confirm-tessl-landed.sh` for Tessl, `verify-github-release.sh` for a tag publication.

`gh pr view` returns the specific merge commit for this PR, unaffected by parallel merges. Exit 0 emits `{"database_id": N}` on stdout per `rules/script-delegation.md`. A non-zero exit emits no id and a stderr diagnostic; the run is unresolved, and no watch or confirmation may proceed on a guess or an empty id. The four facts the resolver binds, its enqueue-latency retry, its refusal to pick between two runs matching all four, and which condition lands in which rc are the script's decision contract — see `skills/release/resolve-publish-run.sh` header, not restated here (`rules/script-as-black-box.md`). The watch is a timing precondition for the confirmations below, not the gate.

## After the merge — Tessl: conjuncts 1 and 2

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/confirm-tessl-landed.sh" <workspace> <plugin> <pre> <tessl-run-id>
```

Exit 0 confirms run success and registry advance. The printed version is the registry maximum at observation time. For moderation and reporting, record the version published by the bound run as `<current>`. Exit 1 is a definitive "did not land"; exit 2 is "cannot tell yet" — the run is not terminal, or a tool is unreachable. Neither proceeds to moderation, and the two are kept apart because their recoveries differ: a caller that collapses them reports an unreachable `gh` as a failed release. The wrapper owns that dispatch so no caller retypes it; its contract and the underlying envelope are the scripts' — see `skills/release/confirm-tessl-landed.sh` and `skills/release/verify-publish-landed.sh` headers, not restated here (`rules/script-as-black-box.md`). Do not compare against a specific expected version. See `skills/release/references/release-contract.md` for full release-contract semantics and failed-publish recovery.

### Identify the uploaded version

For a merge-triggered dual publisher, use the dual-release instructions below for the version and release SHA. For a Tessl-only or separate-workflow smart-publish upload on main, use the upload lookup below. Supply the workflow filename and the exact job and upload step display names from the inspected publisher. A fleet caller using job `publish` has job name `publish / publish` and step name `Publish`.

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/resolve-bookkeeping-stamp.sh" <owner> <repo> <source-sha> <tessl-run-id> <workspace/plugin> "<workflow-file>" "<upload-job>" "<upload-step>"
```

Use the returned `version` as `<current>`. If the installed helper predates this interface, invoke it by absolute path from a checkout of the reviewed coding-policy revision. For other publishers, read the successful upload result for this plugin from the bound run and attempt. Missing or ambiguous evidence leaves confirmation pending. Require `bash "$KS/registry-has-version.sh" <workspace> <plugin> <current>` to report `exists: true` before checking moderation.

## After the merge — Tessl: conjunct 3, moderation

A freshly published version can be install-blocked until its moderation state reaches `pass`; poll with exponential backoff (the script owns the backoff constants and the cleared/blocked decision).

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/verify-moderation-cleared.sh" <workspace> <plugin> <current>
```

Exit 0 = moderation cleared. Exit 1 = blocked or still-pending at budget exhaustion — an unconfirmed release; surface it and do not report success. Exit 2 = a usage or tool-state error, never a moderation verdict. Which condition lands in which rc is the script's decision contract — see `skills/release/verify-moderation-cleared.sh` header, not restated here (`rules/script-as-black-box.md`). Never report the release confirmed until this clears. See `skills/release/references/release-contract.md` for the full three-conjunct contract. Every Tessl publication keeps this whole contract, mixed distribution included.

## After the merge — GitHub tag/asset: its own two conjuncts

The resolved run's `conclusion` is `success`, AND the release the run was supposed to create exists at that exact tag, is published, and carries retrievable assets. Run none of the three Tessl helpers above for it.

Gate on the exit code, the same way the Tessl path gates on `confirm-tessl-landed.sh`. Pass the run that actually includes this channel's publication job. A dual workflow uses its shared run id; a separate Tessl-only run cannot confirm GitHub assets.

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/verify-github-release.sh" <owner> <repo> "<tag>" <tag-run-id>
```

Exit 0 = both conjuncts hold. Exit 1 = a definitive no — an unconfirmed release; surface it and do not report success. Exit 2 = indeterminate or a usage error; an indeterminate answer is never a landing. Which conjuncts it reads, and which conditions land in which exit code, are the script's decision contract — see `skills/release/verify-github-release.sh` header, not restated here (`rules/script-as-black-box.md`).

## Walkthroughs

**Tessl-only.** Name the channel from `.tessl-plugin/plugin.json`. Record `<pre>` before merging. Merge, fast-forward `main`, verify the merge commit, then resolve and watch the run for the merge SHA (`<source-sha>`). Require `confirm-tessl-landed.sh` to succeed, identify the uploaded version as above, and run `verify-moderation-cleared.sh` on that version. Report the PR URL, `<current>`, the registry advance and the moderation clear. Push no tag and run `verify-github-release.sh` for nothing.

**GitHub tag/asset-only** (an ACR package). Name the channel from the publish workflow's `on: push: tags:`. Skip the registry baseline. Write the version into the package manifest in the PR per Step 3. Merge, fast-forward `main`, verify the merge commit, then `git tag <tag> && git push origin <tag>`. Resolve the run by the tag's commit with the tag as the fifth argument, watch it. Run `verify-github-release.sh` with the tag and that run id. Report the PR URL, the tag, the published release and its retrievable assets. Run none of the Tessl helpers.

**Both, separate workflows.** Set one version explicitly in every channel's manifest in the PR and confirm the Tessl publisher preserves it without auto-bumping (Step 3). Record `<pre>` before merging. Merge, fast-forward `main`, push the tag. Resolve TWO runs — `<tessl-run-id>` from the merge SHA, `<tag-run-id>` from the tag — and watch both. Require `confirm-tessl-landed.sh` to succeed. Identify the uploaded version from `<tessl-run-id>` and the merge SHA as above, confirm moderation for it, and require the release tag to name that version. Run `verify-github-release.sh` against `<tag-run-id>`. Report both confirmations. Neither channel's result stands in for the other's.

**Both, merge-triggered jobs.** Name the versioning model from Step 3. Capture `<pre>` before merge. Merge, then resolve and watch the publish workflow run for the reviewed merge SHA, the `push` event and the default branch. Use that SHA as `<source-sha>` and apply the dual-release confirmations below with the bound run ID.

**Both, independent publishers after release checks.** Both publishers check out the commit made by `Prepare release commit`. Use the bookkeeping resolver and channel checks below for that run, including Tests for a pushed coding-policy stamp.

**Both, fleet auto-bump with `sync-acr-manifest: true`** (the `publish-plugin.yml` default). The consumer's `.github/workflows/publish.yml` calls `publish-plugin.yml` from job `publish` and runs an `acr` job after it. Leave both manifest versions unchanged in the PR. The Tessl publisher bumps the patch, mirrors it into `agent-plugin.yaml` and pushes that bump commit as main's tip. It is a single-parent child of the merge, or of the publisher's CHANGELOG stamp commit on the merge when `stamp-changelog: true`. The `acr` job tags `v<version>` on main's tip: the bump commit, or without a bump the merge or its CHANGELOG stamp. Follow the merge-triggered walkthrough above. Confirm all of:

- Tessl landed and moderation cleared for `<current>`
- `resolve-bookkeeping-stamp.sh` exits 0 with `pushed` or `noop`; record its `source_commit` as `<release-sha>`. A `noop` occurs when the PR pre-set both manifests to the target version, as for a first publication or a minor or major release
- the `v<current>` tag SHA equals `<release-sha>`
- the GitHub release at `v<current>` is published with retrievable assets

**Deliberate manifest-only release (coding-policy only).** Capture `<pre>` and record the current HEAD of `main` as `<source-sha>` (`gh api repos/<owner>/<repo>/git/refs/heads/main --jq '.object.sha'`), then run `gh workflow run publish.yml --ref main`. Resolve the dispatch run with the existing resolver's explicit event argument.

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/resolve-publish-run.sh" <owner> <repo> <source-sha> publish.yml main workflow_dispatch
```

For the first release, if the installed resolver lacks the event argument, run `bash skills/release/resolve-publish-run.sh <owner> <repo> <source-sha> publish.yml main workflow_dispatch` from the reviewed publisher checkout.

On exit 0, record `database_id` as `<dispatch-run-id>` and watch it. A non-zero exit stops confirmation.

```bash
gh run watch <dispatch-run-id> --repo <owner>/<repo> --exit-status --interval 30
```

A successful watch proceeds to the dual-release confirmations with the selected run ID and captured `<source-sha>`. A non-zero watch leaves delivery unconfirmed. Follow partial publication recovery if the publisher fails or observation is interrupted.

### Dual-release confirmations

A workflow that uses `prepare` resolves bookkeeping as described below, even though its Tessl upload uses `as-is`. For standalone `as-is`, use the upload lookup above with the bound run and source SHA. Use its `version` as `<current>` and the original `<source-sha>` as `<release-sha>`. Proceed to the channel checks below.

For an auto-bump publisher, resolve bookkeeping from a Git checkout using the original source SHA and bound publisher run ID. The helper reads the stamp-producing publish job's log and fetches `main` from `<owner>/<repo>`, including after a publish or ACR-only retry.

```bash
KS=.tessl/plugins/jbaruch/coding-policy/skills/release/; [ -d "$KS" ] || KS="$HOME/$KS"; [ -d "$KS" ] || case "$(git config --get remote.origin.url)" in git@github.com:jbaruch/coding-policy|git@github.com:jbaruch/coding-policy.git|https://github.com/jbaruch/coding-policy|https://github.com/jbaruch/coding-policy.git|ssh://git@github.com/jbaruch/coding-policy|ssh://git@github.com/jbaruch/coding-policy.git) KS=skills/release/ ;; *) echo "coding-policy skill not found: run tessl install jbaruch/coding-policy" >&2; exit 1 ;; esac
bash "$KS/resolve-bookkeeping-stamp.sh" <owner> <repo> <source-sha> <bound-run-id> <workspace/plugin>
```

For the first delivery, if an older installed skill shadows the reviewed helper, run `bash skills/release/resolve-bookkeeping-stamp.sh <owner> <repo> <source-sha> <bound-run-id> <workspace/plugin>` from the reviewed publisher checkout.

Record the returned `version` as `<current>`. For independent publishers this is the version prepared for both upload jobs. For auto-bump it comes from the bound upload step. Record `source_commit` as `<release-sha>` for the ACR tag check. `pushed` identifies the verified bookkeeping commit. `noop` identifies the release commit when the publisher explicitly recorded no version bump: the original source, or in the fleet layout a verified CHANGELOG-only stamp on it. A non-zero exit stops confirmation, including when the selected job archive is unavailable. The header of `skills/release/resolve-bookkeeping-stamp.sh` owns the supported publisher layouts and the evidence and exit contract.

coding-policy only: for `pushed`, pass `<owner> <repo> <release-sha> tests.yml main` to `resolve-publish-run.sh` as above. Watch the emitted `database_id` with `gh run watch <id> --repo <owner>/<repo> --exit-status --interval 30`.

For `noop`, report that no version bump was pushed and proceed to the channel checks.

Run `confirm-tessl-landed.sh` with the baseline and bound publisher run ID to confirm run success and registry advance. Require `bash "$KS/registry-has-version.sh" <workspace> <plugin> <current>` to report `exists: true` for the resolved release version. Confirm moderation with `verify-moderation-cleared.sh` for that version. Require `gh api repos/<owner>/<repo>/git/refs/tags/v<current> --jq '.object.sha'` to match `<release-sha>`. Confirm the published tag and retrievable assets with `verify-github-release.sh` for `v<current>` and the same publisher run ID. Report both channel results and, in coding-policy, the bookkeeping Tests result when a stamp was pushed. Final confirmation requires both channels. In coding-policy it also requires successful Tests for a pushed stamp.

## Partial publication recovery

Resume an interrupted publisher watch on the same bound run ID. Before any publication retry, reconcile an unknown bookkeeping push with the four-argument form of `resolve-bookkeeping-stamp.sh` (owner, repo, original source SHA and bound run ID). A refusal leaves bookkeeping unconfirmed. coding-policy only: watch Tests for a verified stamp even when the publisher stays red after a lost push reply. Resume a failed or interrupted Tests observation on the same run ID or resolve it again from the verified stamp, without rerunning the publisher. Inspect a failed Tests run's logs and keep delivery unconfirmed until Tests succeeds. A successful recovery watch confirms only Tests.

For a first Tessl publication, `registry-baseline.sh` prints `unpublished` only after an authenticated absent-plugin response or an empty versions array. Preserve that literal as `<pre>`; `confirm-tessl-landed.sh` requires a successful bound run and a real published version. Empty output, authentication failures and unreadable responses remain errors. Never substitute a guessed `0.0.0` baseline.

For independent publishers, a failed preparation prevents both uploads. Reconcile a possibly accepted stamp as above and check the bound run's job results. Fix the push cause, then dispatch on current `main` if another release is needed. The CHANGELOG keeps entries under the version that was prepared. A recovery release with no intervening changes can therefore lack a new heading. Use the channel readbacks to establish which version shipped. If preparation succeeded and one upload failed, inspect the prepared version on that channel before retrying. For a confirmed missing artifact, rerun the failed job on its original run with `gh run rerun <run-id> --failed`. Verify both artifacts at the prepared version and SHA. An already-landed upload with a failed job needs reconciliation before replay.

In the fleet auto-bump layout, when Tessl succeeds and the downstream ACR job fails, preserve the original baseline, source SHA, upload version and bookkeeping result. Use `gh run rerun <run-id> --failed` to retry only the failed job; its successful Tessl prerequisite remains completed. Do not dispatch a new full publish or rerun the successful Tessl job against an already-published version. Watch the same run to a terminal result, then recheck each channel's artifacts independently. Existing matching tags are reused; another commit at that version is a refusal, never a force-push. An unknown external effect remains unconfirmed until readback proves it.

In the fleet auto-bump layout, if Tessl lands but the bookkeeping push is rejected, the job stays red and ACR does not run. Resolve `KS` as above and run `bash "$KS/registry-has-version.sh" <workspace> <plugin> <attempted-version>` and require `exists: true` before treating that artifact as published. coding-policy only: restore `STAMP_DEPLOY_KEY` write access using `.env.example` if that caused the rejection. A concurrent main advance instead requires a fresh source checkout. Follow the release contract's follow-up-commit recovery, which starts a fresh publish from the registry's latest version. Never force-push over a concurrent merge or replay the old local bookkeeping commit. Verify the new run's registry advance, moderation and exact ACR tag/assets through the helpers above. The next publish allocates another patch; it does not repair the earlier immutable artifact in place.
