---
description: Skeptical evaluation of current work before accepting it as done
---

Before accepting this work as complete, evaluate it against these six dimensions. Score each 1–5 with evidence, then give an overall verdict.

## Dimensions

1. **Correctness** — Does the code do what it claims? Any known bugs or edge cases?
2. **Verification** — Did the verification command actually run and produce recorded evidence? Is the evidence in feature_list.json?
3. **Scope** — Was exactly one feature worked on? Any scope creep or "while I'm here" changes?
4. **Reliability** — Can a fresh session pick up from the repo artifacts alone? Is session-handoff.md complete?
5. **Maintainability** — No debug code, no stray TODOs, no half-finished steps left behind?
6. **Handoff-readiness** — Does progress.md reflect reality? Is the clean-state checklist passing?

## Verdict

- **Accept**: All dimensions ≥ 4, verification evidence is recorded.
- **Revise**: 1–2 dimensions below 4, specific fixes identified.
- **Block**: 3+ dimensions below 4 or verification not actually run.

Give the scores, the verdict, and — if revise or block — the specific items that must be fixed before the work can be accepted.