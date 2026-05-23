---
description: Set up the harness (system-of-record files + init scripts) for this project
argument-hint: "[one-line project goal]"
---

Set this repository up to be agent-ready. Project goal: $ARGUMENTS

Inspect what already exists, then stamp the routing AGENTS.md (+ CLAUDE.md pointer), progress.md, feature_list.json, decisions.md, session-handoff.md, clean-state-checklist.md, and cross-platform init scripts. Detect install/verify/start commands. Offer to add CI workflows, devcontainer, and quality thresholds if missing. Seed feature_list.json with real features from the goal (one in_progress at most). Do not overwrite existing files without asking. Make a baseline commit only after I approve. Finish by running the cold-start test and reporting any gaps.