# The harness model

A **harness** is everything around the model: the instructions, files, scripts, and rituals that
govern *when, where, and how* an agent works. The model decides what code to write; the harness decides
whether that work is reliable. The headline evidence: Anthropic ran the same model on the same prompt
("build a 2D game editor") twice — bare, it spent ~$9 in 20 minutes and produced something broken; with
a full harness, it spent ~$200 over 6 hours and produced a working app. The weights didn't change. The
environment did.

The single most important consequence: **the repository is the agent's memory.** An agent's only inputs
are its prompt, the repo files, and tool output — not your Slack, your head, or last session's chat.
Anything not written into the repo effectively does not exist. So continuity and "definition of done"
must live in committed files, never in conversation.

## The five subsystems

Every useful harness has five parts, each with one job:

| Subsystem | Job | Artifact in this suite |
|---|---|---|
| **Instructions** | Tell the agent what to do and in what order — a map, not a manual | `AGENTS.md` (+ `CLAUDE.md` pointer), `docs/` |
| **State** | Track what's done, in progress, and next — persisted to disk | `progress.md`, `feature_list.json`, `decisions.md` |
| **Verification** | Prove work is done; only a passing check counts as evidence | the verify path in `init.ps1`/`init.sh`, `feature_list.json` evidence |
| **Scope** | Constrain to one feature at a time; no overreach | `feature_list.json` (WIP=1) |
| **Lifecycle** | Initialize at start, hand off + clean up at end | `session-start`, `session-wrap` skills, `session-handoff.md`, `clean-state-checklist.md` |

## Why each matters

- **Instructions** rot when they grow. A bloated instruction file burns context budget every session
  and buries the rules that matter — keep the root file a short router and push detail into `docs/`.
  See [context-management.md](./context-management.md).
- **State** is what makes a second session possible. Without it, every session starts from zero,
  re-discovers the project, and often redoes or contradicts prior work.
- **Verification** is the highest-leverage subsystem because agents are systematically overconfident
  about their own work. "Done" must mean *a check ran and produced evidence*, not *the code looks right*.
- **Scope** matters because attention is finite: agents that start many features finish none. One
  `in_progress` feature, verified before the next begins.
- **Lifecycle** is where reliability compounds or decays. A session that ends clean makes the next one
  productive; one that ends messy makes the next one a rescue operation.

This suite gives you each subsystem as concrete files plus the two rituals that operate them. Start with
[the-lifecycle.md](./the-lifecycle.md) to see how they fit together, and use
[method-map.md](./method-map.md) to pick the smallest fix for a specific failure you're seeing.