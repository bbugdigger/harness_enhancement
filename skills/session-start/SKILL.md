---
name: session-start
description: >-
  Run the start-of-session ritual when resuming work on a project that already has an agent harness
  (AGENTS.md, progress.md, feature_list.json). Use at the very beginning of a work session, before
  making changes: it reads the progress log, feature list, and any session handoff, checks recent git
  history, runs the project's init/verify path, fixes a broken baseline before anything else, then
  picks exactly one highest-priority unfinished feature and states the next step for confirmation.
  Trigger whenever the user says "let's continue", "pick up where we left off", "what's next",
  "resume", "back to the X project", or otherwise signals the start of a session on existing work. If
  the repo has no harness yet, recommend the harness-init skill instead of improvising.
license: MIT
---

# session-start

The agent that finished last session is gone; you have its notes, not its memory. Treat yourself like
a skilled engineer with amnesia who kept a careful journal. The point of this ritual is to rebuild
exactly enough state to continue correctly — and to resist the strong pull to start coding before you
know where things stand. Most wasted sessions begin with an agent that skipped orientation, redid
finished work, or built on top of an already-broken baseline.

Do these in order. **Do not edit code until step 9.**

1. **Confirm location.** `pwd` — make sure you're at the repository root, not a subdirectory.
2. **Read `progress.md`.** Start with *Current Verified State*, then the most recent session block.
   This is the system of record for where things actually are.
3. **Read `feature_list.json`.** Note the status of each feature and find the highest-priority one
   that is `not_started` or `in_progress`.
4. **Read `session-handoff.md`** if it exists — especially *Next Best Step* and *What must not change*.
5. **Check recent history.** `git log --oneline -10` to see what the last sessions actually committed.
6. **Run the standard startup/verify path.** `init.ps1` on Windows, `./init.sh` on unix. Let it
   install and run the verification command.
7. **If the baseline is broken, stop and fix that first.** Never stack new feature work on a failing
   start — you'll spend the session debugging last session's mess while thinking you're building, and
   you'll hide the breakage under new code. A green baseline is the precondition for everything else.
8. **Read `decisions.md`** if it bears on the feature you're about to touch, so you don't unknowingly
   undo a deliberate choice (compaction and resets lose the "why" — this file is where it survived).
9. **Pick exactly one feature and confirm.** Choose the single highest-priority unfinished feature.
   Tell the user: what you'll work on, what counts as done (its verification command), and the very
   next step. Then wait for go-ahead. One feature at a time isn't bureaucracy — diluted attention is
   why agents touch ten files and finish nothing.

## If there's no harness

If the repo has no `AGENTS.md` / `progress.md` / `feature_list.json`, there's nothing to resume from.
Don't fake it by guessing — tell the user and recommend running **harness-init** first to establish
the system of record. Then this ritual will have something to read.