---
name: harness-init
description: >-
  Set up a repository so AI coding agents can work in it reliably across many sessions. Use when
  starting serious agent work in a new or existing repo, or when a project lacks the durable files
  agents need to orient themselves. Inspects the repo, then stamps a routing AGENTS.md (+ a CLAUDE.md
  pointer), durable state files (progress.md, feature_list.json, decisions.md, session-handoff.md), a
  clean-state checklist, and cross-platform init scripts; detects install/verify/start commands; seeds
  the feature list from the project goal; offers to scaffold CI, devcontainer, and quality thresholds
  when missing; makes a baseline commit; and runs a cold-start test. Trigger whenever the user says
  things like "make this repo agent-ready", "set up the harness", "add agent scaffolding",
  "bootstrap this project for Claude/Codex/Pi", or is about to begin multi-session work in a repo
  with no AGENTS.md / progress.md / feature_list.json yet — even if they never say "harness".
license: MIT
---

# harness-init

Make a repository legible to coding agents so a fresh, context-free session can answer five questions
from the repo alone: **what is this, how do I run it, how do I verify it, what's done, what's next.**
That property — not the amount of scaffolding — is the goal. Agents fail far more often because the
environment is illegible than because the model is weak; this skill fixes the environment once so every
later session starts from solid ground.

This is a one-time setup. The recurring rituals live in the companion skills **session-start** (resume)
and **session-wrap** (handoff + clean state).

## Step 1 — Inspect before you touch anything

You are working in a real repo that may already have history and conventions. Look first, write second:

- Is it a git repo? Run `git status` / `git log --oneline -5`.
- What's the stack and package manager? (manifests: `package.json`, `pyproject.toml`, `Cargo.toml`,
  `go.mod`, etc.) What are the real install / test / run commands?
- Do harness files already exist (`AGENTS.md`, `CLAUDE.md`, `progress.md`, `feature_list.json`,
  `.cursorrules`)? **Never overwrite an existing file without explicit user confirmation** — show what
  you'd change and ask. Merge into what's there rather than clobbering it.
- Is CI configured? (`.github/workflows/`, `Jenkinsfile`, `.gitlab-ci.yml`, etc.)
- Is a devcontainer present? (`.devcontainer/devcontainer.json`)
- Are there quality thresholds documented anywhere? (linting config, `.editorconfig`, etc.)

## Step 2 — Stamp the lifecycle files

The blank artifacts live in this skill's `templates/` directory. Copy them into the project root and
fill the placeholder tokens with what you detected in Step 1.

| Template | Stamps to | Purpose |
|---|---|---|
| `templates/AGENTS.md` | `AGENTS.md` | Routing instruction file (the map): startup, rules, definition of done, end-of-session |
| `templates/CLAUDE.md` | `CLAUDE.md` | One-line pointer to AGENTS.md (so the two never drift) |
| `templates/progress.md` | `progress.md` | Durable session log + Current Verified State |
| `templates/feature_list.json` | `feature_list.json` | Machine-readable scope, one feature in_progress at a time |
| `templates/decisions.md` | `decisions.md` | Why non-obvious choices were made (survives context resets) |
| `templates/session-handoff.md` | `session-handoff.md` | Skeleton handoff note (session-wrap fills it) |
| `templates/clean-state-checklist.md` | `clean-state-checklist.md` | End-of-session gate |
| `templates/init.ps1` + `templates/init.sh` | `init.ps1`, `init.sh` | Standardized boot + verify (Windows + unix) |

Placeholder tokens to replace: `{{PROJECT_NAME}}`, `{{INSTALL_CMD}}`, `{{VERIFY_CMD}}`, `{{START_CMD}}`.
Ship both `init.ps1` and `init.sh` so the harness works on Windows, unix, and CI — fill the same three
commands into each. If the project clearly only targets one OS, you may stamp only that script and note why.

Keep `AGENTS.md` a **map, not a manual** (≤ ~100 lines): routing and invariants only. Anything longer —
architecture, product detail, edge cases — belongs in `docs/` and is read on demand. A bloated
instruction file wastes context budget on every single session and buries the rules that matter.

## Step 3 — Offer project scaffolding (when missing)

After stamping lifecycle files, check whether the repo is missing common project infrastructure. If any
of these are absent, **ask the user** whether to add them (do not add without confirmation):

| Missing | Template | Purpose |
|---|---|---|
| No CI workflows | `templates/ci/` | Lint, typecheck, test on push; commit-lint; changelog-check |
| No devcontainer | `templates/devcontainer/` | VS Code / GitHub Codespaces ready |
| No quality thresholds doc | `templates/quality/` | File/function/nesting guidelines |
| No `.editorconfig` | — | Consistent formatting across editors |
| No `CHANGELOG.md` | — | Version history following Keep a Changelog |
| No `CONTRIBUTING.md` | — | Development guidelines and commit conventions |

Adapt the CI workflow template to the project's detected stack. The placeholder `ci-workflow.yml` has
`{{INSTALL_CMD}}` and `{{VERIFY_CMD}}` tokens — fill them with the same commands you detected.

If the user declines scaffolding, that's fine — the lifecycle files are the essential part, everything
else is optional enrichment.

## Step 4 — Seed the feature list

Turn the user's goal into a handful of *real* `feature_list.json` entries (delete the example entry).
If the goal isn't clear, ask for it. Each feature is a triple: a user-visible behavior, the exact
command that verifies it, and a status. Start everything at `not_started`; keep at most one
`in_progress`. Don't pre-bloat — seed the few features you actually know; later sessions add more.

If the user asks for project scaffolding (Step 3), add a feature for "CI and quality gates are set up
and passing" so verification coverage extends to the project infrastructure itself.

## Step 5 — Define the startup and verification paths

Fill `init.ps1` / `init.sh` and the `## Startup Workflow` / verification references in `AGENTS.md` with
the concrete commands. The verification path is the most important line in the whole harness: it's what
lets a future session (and the session-wrap skill) prove work is actually done instead of guessing.

## Step 6 — Baseline commit

Commit the scaffold so there's a clean point to resume from. **Propose the commit and run it only after
the user approves** (and branch first if you're on the default branch and that's the local convention).
Don't bundle unrelated changes into this commit.

## Step 7 — Run the cold-start test

Verify your own work the way the next agent will experience it. Confirm the repo now answers, from its
files alone (no chat history):

1. **What is this system?** (AGENTS.md / README)
2. **How do I run it?** (init script + AGENTS.md)
3. **How do I verify it?** (the verification path)
4. **What's done / in progress?** (feature_list.json, progress.md)
5. **What's the next best step?** (progress.md / session-handoff.md)

Report which questions are answered and flag any gaps you couldn't fill — those are the harness's weak
spots and are worth telling the user about explicitly.