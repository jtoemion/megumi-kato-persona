#!/usr/bin/env bash
set -euo pipefail

# Back up and diff against existing config before overwriting.

SOURCE="$1"
TARGET="${2:-$HOME/.hermes/config.yaml}"

if [ ! -f "$TARGET" ]; then
  echo "No existing config at $TARGET — installing fresh."
  cp "$SOURCE" "$TARGET"
  exit 0
fi

BACKUP="${TARGET}.$(date +%Y%m%d_%H%M%S).bak"
cp "$TARGET" "$BACKUP"
echo "Backed up existing config to $BACKUP"

# Warn about model/provider differences
echo ""
echo "=== Config differences (your laptop vs this template) ==="
echo "These settings WILL differ — that's expected:"
echo "  - model.default     (your provider)"
echo "  - model.provider    (your API endpoint)"
echo "  - terminal.*        (your terminal setup)"
echo "  - telegram/discord  (your platform credentials)"
echo ""
echo "=== Persona-specific settings in this template ==="
echo "  - agent.personalities.megumi"
echo "  - display.personality"
echo "  - agent.task_completion_guidance"
echo "  - agent.reasoning_effort"
echo ""
echo "To merge selectively:"
echo "  diff -u $BACKUP $SOURCE | less"
echo ""
echo "To apply anyway:"
echo "  cp $SOURCE $TARGET"
