---
alwaysApply: true
description: Read original review feedback before disposition or merge.
---

# Reviewer Feedback Reading

## Independent Review Context

- An independent read-only review may use a bounded historical index to locate contracts and prior source identities.
- An index never disposes of feedback or establishes that an item needs no action.
- A fresh current-head review assesses current source independently.
- Its verdict does not certify that anyone read or handled earlier feedback.
- Reuse mechanical evidence of a completed full suite only when the exact candidate SHA, command, relevant configuration, platform and toolchain, run provenance and accessible outcome are verifiable and match the candidate and required run.
- Evidence reuse does not replace independent judgment, required CI or personal checks required by the reviewer's role or repository.
- Rerun the suite if the evidence is mismatched or unverifiable, or if independent reproduction is needed.

## Read Before Disposition

- Before disposing of feedback or merging, read every original review body and inline comment in full across all authors, states and pages. Use `skills/release/poll-pr-reviews.sh` and GitHub's original feedback.
- States, inline-comment counts and non-blocking labels are gate or loop signals, not substitutes for the text.
- Act under `rules/review-severity.md` after reading.

## Report the Outcome

- Summarize findings that affect the change or the decision to merge.
