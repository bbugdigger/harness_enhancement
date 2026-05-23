---
name: session-wrap
description: >-
  Run the end-of-session ritual when finishing or pausing work, or when the context window is getting
  full. Use before you stop: it runs the project's verification, advances feature statuses to "passing"
  only when their checks actually ran and produced recorded evidence, appends a session block to
  progress.md, updates decisions.md, writes the session-handoff.md that the next session depends on,
  runs the clean-state checklist, and commits a safe restart point. Trigger whenever the user says
  "wrap up", "let's stop here", "done for now", "save our progress", "I have to go", or when you notice
  context running low and continuity is at risk. Writing the handoff is the priority — a clean reset or
  a productive next session depends entirely on it.
license: MIT
---

# session-wrap

A session's real output isn't the code you wrote — it's the state you leave behind. The next session
(maybe a fresh context, maybe a different agent, maybe you after a compaction) can only continue from
what's committed to the repo. Entropy is the default: "clean up later" becomes never, and an undocumented
half-finished step costs the next session 30 minutes of rescue before any real work. This ritual makes
ending a session a deliberate transaction: leave a clean, restartable state, or roll back to the last
one — no middle ground.

Work through these before stopping:

1. **Run verification.** Execute the project's standard verification path. Keep success quiet; on
   failure, capture the output verbatim — that exact error is what lets the next session (or you) fix
   it without re-deriving the problem.
2. **Apply the definition-of-done gate.** A feature becomes `passing` **only** if its verification
   command actually ran *this session* and produced evidence you can point to. Confidence is not
   evidence — models are systematically overconfident about their own work. Resist the urge to refactor
   or expand scope now; correctness first, polish later, and not at all if it isn't verified.
3. **Update `feature_list.json`.** Set honest statuses and fill each touched feature's `evidence`
   field. Don't rewrite the list to hide unfinished work, and never weaken or delete a verification to
   make something look done.
4. **Update `progress.md`.** Append a new `### Session NNN` block (Date / Goal / Completed /
   Verification run / Evidence captured / Commits / Files updated / Known risk / Next best step) and
   refresh *Current Verified State* at the top so it reflects reality.
5. **Record decisions.** If you made a non-obvious choice, add it to `decisions.md` (decision / why /
   rejected alternatives / constraints / revisit-when). This is the "why" that no diff or commit
   message preserves.
6. **Write `session-handoff.md`.** Fill all five sections:
   - **Verified Now** — what is working + what verification actually ran.
   - **Changed This Session** — code/behavior added + any infra/harness changes.
   - **Broken Or Unverified** — known defects, unverified paths, risk for the next session.
   - **Next Best Step** — the one highest-priority feature, why it's next, what counts as passing, and
     **what must not change during that step**.
   - **Commands** — startup, verification, and a focused debug command.
7. **Run the clean-state checklist** (`clean-state-checklist.md`). Fix anything unchecked, or document
   why it's deferred. The bar: the next session can run the standard startup + verification immediately,
   with no manual repair.
8. **Commit a safe restart point.** Propose a descriptive commit (what changed + why) and run it once
   the user approves. Commit only when the repo is genuinely safe to resume from.

## When context is running low

If you're triggering this because the context window is filling up (not because the task is finished),
the order changes: **write `session-handoff.md` first**, then update `progress.md`'s Current Verified
State, then propose the commit, then stop. The handoff artifact is the thing that makes a context reset
survivable — a reset with a complete handoff is clean; a reset without one loses the thread. Get that
written while you still have the context to write it well.