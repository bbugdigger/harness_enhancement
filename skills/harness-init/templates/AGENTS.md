# {{PROJECT_NAME}}

> Operating contract for AI coding agents. This file is a **map, not a manual** — routing and invariants only. Project details live in `docs/` and are read on demand.

## Startup Workflow

Run this every time you begin a session (the `session-start` ritual):

1. Confirm you are at the repository root (`pwd`).
2. Read `progress.md` — the Current Verified State and the last session block.
3. Read `feature_list.json` — find the highest-priority unfinished feature.
4. Read `session-handoff.md` if present — the Next Best Step from last time.
5. `git log --oneline -10` — what changed recently.
6. Run the standard startup/verify path: `init.ps1` (Windows) or `./init.sh` (unix).
7. **If the baseline is broken, fix that first.** Never stack new work on a broken start.
8. Read `decisions.md` if it bears on the chosen feature.
9. Pick **exactly one** unfinished feature. State the next step and what counts as done, then begin.

## Working Rules

- **WIP = 1.** At most one feature `in_progress`. Finish (and verify) before starting the next.
- **Done = verified, not written.** Never mark a feature `passing` without recorded evidence.
- **Stay in scope.** No "while I'm here" refactors. Don't touch what the current feature doesn't need.
- **Don't weaken verification.** Never delete/skip tests or loosen checks to make work look done.
- **The repo is the memory.** Durable facts go in tracked files, not in chat history.

## Definition Of Done

A feature is done only when **all** hold:

1. The behavior is implemented.
2. Its verification command actually ran.
3. The evidence is recorded in `feature_list.json` (`evidence`) and `progress.md`.
4. The repo is restartable — a fresh session can continue from artifacts alone.

## End Of Session

Before stopping (the `session-wrap` ritual):

1. Run verification. Report failures verbatim; stay quiet on success.
2. Update `feature_list.json` statuses + evidence (only advance to `passing` with proof).
3. Append a session block to `progress.md` and refresh Current Verified State.
4. Record any non-obvious decision in `decisions.md`.
5. Write/update `session-handoff.md`.
6. Run `clean-state-checklist.md`; fix or document anything unchecked.
7. Commit a safe restart point.

## Routing Map

- `feature_list.json` — scope and status (what's done, what's next).
- `progress.md` — durable session log + Current Verified State.
- `session-handoff.md` — the compact "where we are / what's next" note.
- `decisions.md` — why non-obvious choices were made (survives context resets).
- `clean-state-checklist.md` — the end-of-session gate.
- `docs/` — deeper architecture/product/reference material (read on demand).