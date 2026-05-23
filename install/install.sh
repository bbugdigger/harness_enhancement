#!/usr/bin/env bash
# harness-setup installer — wires skills + prompt-commands into Claude Code, Pi, and oh-my-pi.
# Safe to re-run. Detects which harnesses are installed and copies (or links) into each.
# Usage: ./install.sh [--link]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
LINK=false

for arg in "$@"; do
  case "$arg" in
    --link|-l|--symlink) LINK=true ;;
    *) echo "Unknown option: $arg"; echo "Usage: $0 [--link]"; exit 1 ;;
  esac
done

SKILLS_SRC="$ROOT_DIR/skills"
PROMPTS_SRC="$ROOT_DIR/prompts"
SKILLS=("harness-init" "session-start" "session-wrap")
PROMPTS=("init-harness.md" "resume-work.md" "wrap-session.md" "context-low.md" "review-gate.md")

installed=0
skipped=0

copy_or_link() {
  local src="$1" dst="$2"
  if [ "$LINK" = true ]; then
    ln -sfn "$src" "$dst"
    echo "  linked: $dst -> $src"
  else
    cp -r "$src" "$dst"
    echo "  copied: $dst"
  fi
}

# --- Claude Code ---
CLAUDE_SKILLS="$HOME/.claude/skills"
CLAUDE_COMMANDS="$HOME/.claude/commands"

if [ -d "$HOME/.claude" ] || [ -d "$CLAUDE_SKILLS" ]; then
  echo ""
  echo "=== Claude Code ==="
  mkdir -p "$CLAUDE_SKILLS" "$CLAUDE_COMMANDS"
  for skill in "${SKILLS[@]}"; do
    if [ -d "$SKILLS_SRC/$skill" ]; then
      copy_or_link "$SKILLS_SRC/$skill" "$CLAUDE_SKILLS/$skill"
      ((installed++)) || true
    fi
  done
  for prompt in "${PROMPTS[@]}"; do
    if [ -f "$PROMPTS_SRC/$prompt" ]; then
      copy_or_link "$PROMPTS_SRC/$prompt" "$CLAUDE_COMMANDS/$prompt"
      ((installed++)) || true
    fi
  done
else
  echo ""
  echo "=== Claude Code: skipped (no ~/.claude directory) ==="
  ((skipped++)) || true
fi

# --- Pi ---
PI_SKILLS="$HOME/.pi/agent/skills"
PI_PROMPTS="$HOME/.pi/agent/prompts"

if [ -d "$HOME/.pi" ] || [ -d "$HOME/.pi/agent" ]; then
  echo ""
  echo "=== Pi ==="
  mkdir -p "$PI_SKILLS" "$PI_PROMPTS"
  for skill in "${SKILLS[@]}"; do
    if [ -d "$SKILLS_SRC/$skill" ]; then
      copy_or_link "$SKILLS_SRC/$skill" "$PI_SKILLS/$skill"
      ((installed++)) || true
    fi
  done
  for prompt in "${PROMPTS[@]}"; do
    if [ -f "$PROMPTS_SRC/$prompt" ]; then
      copy_or_link "$PROMPTS_SRC/$prompt" "$PI_PROMPTS/$prompt"
      ((installed++)) || true
    fi
  done
else
  echo ""
  echo "=== Pi: skipped (no ~/.pi directory) ==="
  ((skipped++)) || true
fi

# --- oh-my-pi ---
OMP_SKILLS="$HOME/.omp/agent/skills"
OMP_COMMANDS="$HOME/.omp/agent/commands"

if [ -d "$HOME/.omp" ] || [ -d "$HOME/.omp/agent" ]; then
  echo ""
  echo "=== oh-my-pi ==="
  mkdir -p "$OMP_SKILLS" "$OMP_COMMANDS"
  for skill in "${SKILLS[@]}"; do
    if [ -d "$SKILLS_SRC/$skill" ]; then
      copy_or_link "$SKILLS_SRC/$skill" "$OMP_SKILLS/$skill"
      ((installed++)) || true
    fi
  done
  for prompt in "${PROMPTS[@]}"; do
    if [ -f "$PROMPTS_SRC/$prompt" ]; then
      copy_or_link "$PROMPTS_SRC/$prompt" "$OMP_COMMANDS/$prompt"
      ((installed++)) || true
    fi
  done
else
  echo ""
  echo "=== oh-my-pi: skipped (no ~/.omp directory) ==="
  ((skipped++)) || true
fi

echo ""
echo "=== Summary ==="
echo "Installed: $installed item(s)"
echo "Skipped:   $skipped harness(es) not found"
echo ""
if [ "$installed" -eq 0 ]; then
  echo "No harness directories found. Install at least one of:"
  echo "  - Claude Code (creates ~/.claude on first run)"
  echo "  - Pi (creates ~/.pi on first run)"
  echo "  - oh-my-pi (creates ~/.omp on first run)"
fi