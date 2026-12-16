---
name: project-context
description: >-
  Load at the start of every session in TalibAlIlmApp (PC or cloud) to pick up
  the work where the last session left it, and again before finishing any
  session that changed code, data, branches or decisions, to update
  docs/PROJECT_CONTEXT.md. Covers the read order, how cloud and PC sessions
  share the work, and the exact update steps.
---

# Project context: pick up, then leave it current

`docs/PROJECT_CONTEXT.md` is the live state of the project: branches and open
pull requests, what waits on Ismail, how the machines share the work, and a
short session log. Every session reads it first and updates it last.

## At the start of a session

1. Read `CLAUDE.md`, then `docs/PROJECT_CONTEXT.md` §4 and §5.
2. Check that §4 is still true before relying on it:
   ```bash
   git fetch origin
   git log --oneline -1 origin/master
   gh api repos/issmalahad-creator/TalibAlIlmApp/pulls?state=open --jq '.[]|"\(.number) \(.head.ref) -> \(.base.ref) \(.title)"'
   ```
   If something changed (a PR merged, a new branch), fix §4 as part of your work.
3. Find your task in `TODO.md` («الخطة الرئيسية») and load the skill for its
   area.

## Which machine does what

- **Cloud session:** build, test, push a draft PR on a new `claude/...` branch.
  Never push to `master`, never merge.
- **PC session:** fetch, check out the PR branch, run it on the phone or on
  Windows, report what works. Don't rebuild what the cloud already built.
- **Ismail** merges, in the order §4 gives.

## Before you finish

Do this in the same branch as your work, before the last commit:

1. §4: add, change or remove the PR rows your work touched.
2. §5: remove what you finished; add what now waits on Ismail.
3. §8: one line at the top:
   `date · where · what changed · branch or PR · what's next`.
   Trim §8 to about 15 entries.
4. Plain words, no secrets, nothing from other projects.

If the session changed nothing (only answered questions), leave the file alone.
