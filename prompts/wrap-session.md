---
description: Wrap this session — verify, update state + handoff, clean-state check, commit a restart point
---

Wrap up this session and leave a clean, restartable state:

1. Run the standard verification path. Report failures verbatim; stay quiet on success.
2. Update feature_list.json — a feature becomes `passing` only if its verification actually ran and you recorded the evidence. Do not refactor or expand scope now.
3. Append a new session block to progress.md and refresh Current Verified State.
4. Record any non-obvious decision in decisions.md.
5. Write/update session-handoff.md (Verified Now / Changed / Broken-or-Unverified / Next Best Step / Commands).
6. Run the clean-state checklist; fix or document anything unchecked.
7. Propose a descriptive commit of the safe restart point and commit it once I approve.