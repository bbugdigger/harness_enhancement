# Project scaffolding

The lifecycle suite handles session reliability (start, work, wrap, resume). But agents also struggle
when the project itself lacks infrastructure that makes work verifiable. This doc covers what project
scaffolding `harness-init` can optionally add and why each piece helps an agent.

## What is project scaffolding?

Project scaffolding is the CI, quality gates, development environment, and documentation conventions that
make a project *machine-verifiable*. An agent that can run `npm test` and get a pass/fail answer works
far more reliably than one that has to eyeball code and guess. Scaffolding turns "I think it works" into
"the check passed."

## Why it benefits AI agents

| Scaffolding | Agent benefit |
|---|---|
| **CI workflows** | An agent can push work and get deterministic pass/fail feedback without human review. The verification path in `init.ps1`/`init.sh` and in `AGENTS.md` now points at something that actually runs. |
| **Commit linting** | Prevents the agent from generating commit messages that break conventions. The `session-wrap` ritual produces clean commits; linting enforces that they stay clean. |
| **Changelog checks** | Gives the agent a deterministic check for "did I update docs for user-facing changes?" — another evidence gate. |
| **Devcontainer** | An agent in a devcontainer gets a consistent, pre-configured environment. No "works on my machine" situations, no time spent installing dependencies. |
| **Quality thresholds** | File length limits, function complexity guidelines, module boundaries — these give the agent explicit rules about when to refactor. Without them, the agent has to guess. |
| **CONTRIBUTING.md** | Documents conventions (branch naming, PR process, commit format) that the agent can follow explicitly rather than inferring from history. |
| **CHANGELOG.md** | A machine-readable version history the agent can reference when writing release notes or deciding whether a change is a patch, minor, or major. |

## When to add scaffolding

`harness-init` detects what's missing and **asks** whether to add it. The lifecycle files
(AGENTS.md, progress.md, feature_list.json, etc.) are always stamped — they're essential. Scaffolding
is optional enrichment that should match the project's actual needs:

- **No CI at all** → add at least a lint + test workflow. An agent without a verification path is flying blind.
- **No `.editorconfig`** → add one. Consistent formatting prevents agents from making whitespace changes that pollute diffs.
- **No devcontainer** → add one if the project has complex setup. Agents in devcontainers don't waste sessions on environment problems.
- **No quality thresholds** → add them if the project has no existing guideline. Agents respect explicit limits more than implicit ones.

## What scaffolding does NOT do

Scaffolding is not a substitute for the lifecycle suite. CI tells you whether the code passes; it does not
tell you *what to work on next* or *where you left off*. Feature lists, progress tracking, and session
handoff fill that gap. The two concerns are complementary:

- **Lifecycle** = session reliability (what to work on, where you are, how to resume)
- **Scaffolding** = project verifiability (does it pass, are conventions followed, can anyone reproduce it)

Both are needed. `harness-init` handles both in one pass because the cold-start test ("can a fresh agent
answer the five questions from the repo alone?") requires both to pass.