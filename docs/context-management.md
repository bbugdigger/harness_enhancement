# Context management

Long projects fail less from weak models than from **context rot**: the window fills with stale
instructions and intermediate noise, and the agent gets measurably worse. The fix is rarely "a bigger
window" — it's keeping the *signal* high. Four practices do most of the work.

## 1. Routing file, not a manual

Keep the root instruction file (`AGENTS.md`) a **map**: project overview, startup, the verification
path, a short list of hard rules, and links to deeper docs. Push architecture, product detail, and edge
cases into `docs/`, read on demand. Why it matters: the instruction file is re-read every session, so
every wasted line is a recurring tax. An ETH Zurich study found poorly-structured instruction files made
agents spend **14–22% more reasoning tokens with no improvement in success rate**. Aim to keep `AGENTS.md`
around 100 lines.

## 2. Progressive disclosure

Don't load everything up front. Let the agent pull in a reference (a `docs/` file, a skill) only when the
task calls for it. This is exactly how skills work — name + description always in context, the body only
when triggered. Structure your repo so knowledge is *findable by navigation* rather than *front-loaded*.

## 3. Sub-agents as a context firewall

For a discrete sub-task (search, a focused analysis), delegate to a sub-agent and have it return a short,
cited answer (e.g. `path/to/file.ts:42`) instead of dumping all its intermediate tool calls into the main
thread. The noise stays in the sub-agent; the main session keeps its coherence. This is how you do a lot
of work without bloating the conversation that has to survive.

## 4. Reset over compaction — gated by a good handoff

When context fills, you can compact (summarize in place) or reset (clean slate). Resets avoid the
"context anxiety" that degrades behavior, **but only if a complete handoff artifact exists** — the cost
of a reset is that the next agent must reconstruct state from `session-handoff.md` alone. So when context
runs low, run `session-wrap` (or `/context-low`) and write the handoff *first*, then reset.

Note this is **model-specific**: in Anthropic's testing, Sonnet 4.5 needed full resets to avoid anxiety,
while Opus tolerated compaction. Tune the knob to the model you're running.

## The meta-rule: prune the harness too

Every harness component encodes an assumption about what the model can't do on its own. Models improve;
assumptions go stale. Periodically remove a component and see if quality holds — if it does, the harness
just got leaner. A smaller harness that the agent actually follows beats a comprehensive one it ignores.

See [the-lifecycle.md](./the-lifecycle.md) for where these practices fit, and
[method-map.md](./method-map.md) to map a specific failure to a fix.