#!/usr/bin/env bash
# Standardized boot + verify. Edit the three commands for this project.
set -euo pipefail
INSTALL_CMD="{{INSTALL_CMD}}"
VERIFY_CMD="{{VERIFY_CMD}}"
START_CMD="{{START_CMD}}"

echo "cwd: $(pwd)"
if [ -n "$INSTALL_CMD" ]; then echo "== install =="; eval "$INSTALL_CMD"; fi
if [ -n "$VERIFY_CMD" ]; then
  echo "== verify =="
  if ! eval "$VERIFY_CMD"; then
    echo "Baseline verification FAILED. Fix the baseline before new feature work." >&2
    exit 1
  fi
fi
echo "== start command (run manually) =="
echo "$START_CMD"
if [ "${RUN_START_COMMAND:-}" = "1" ] && [ -n "$START_CMD" ]; then eval "$START_CMD"; fi