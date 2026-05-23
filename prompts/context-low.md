---
description: Context is running low — write the handoff artifact NOW so we can reset cleanly
---

Context is running low. Write the handoff artifact FIRST, before anything else:

1. Write/update `session-handoff.md` immediately. Fill all five sections:
   - **Verified Now** — what is working + what verification actually ran.
   - **Changed This Session** — code/behavior added + any infra/harness changes.
   - **Broken Or Unverified** — known defects, unverified paths, risk for next session.
   - **Next Best Step** — the one highest-priority feature, why it's next, what counts as passing, **what must not change**.
   - **Commands** — startup, verification, focused debug command.

2. Update `progress.md` Current Verified State at the top.

3. Propose a commit for the restart point.

Stop after the commit. A context reset with a complete handoff is clean; a reset without one loses the thread.