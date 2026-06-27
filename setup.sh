#!/usr/bin/env bash
set -euo pipefail

# Megumi Kato Persona — Hermes Setup Script
# Installs SOUL.md, config, and links skills.
# Usage: bash setup.sh [--dry-run]

HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
SKILLS_DIR="$HERMES_HOME/skills"
DRY_RUN="${2:-}"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Megumi Kato Persona Setup"
echo "    Hermes home: $HERMES_HOME"

# ---- SOUL.md ----
if [ -f "$HERMES_HOME/SOUL.md" ] && [ ! -f "$HERMES_HOME/SOUL.md.bak" ]; then
  echo "==> Backing up existing SOUL.md -> SOUL.md.bak"
  [ -z "$DRY_RUN" ] && cp "$HERMES_HOME/SOUL.md" "$HERMES_HOME/SOUL.md.bak"
fi

echo "==> Installing SOUL.md"
if [ -z "$DRY_RUN" ]; then
  cp "$REPO_DIR/SOUL.md" "$HERMES_HOME/SOUL.md"
  chmod 644 "$HERMES_HOME/SOUL.md"
  echo "    Installed: $HERMES_HOME/SOUL.md"
else
  echo "    [dry-run] cp SOUL.md -> $HERMES_HOME/SOUL.md"
fi

# ---- Config ----
if grep -q 'display.personality' "$HERMES_HOME/config.yaml" 2>/dev/null; then
  echo "==> Config already has display.personality — skipping"
else
  echo "==> Adding Megumi-compatible config settings"
  if [ -z "$DRY_RUN" ]; then
    cat >> "$HERMES_HOME/config.yaml" << 'CONFIG'

# Megumi Kato persona settings
display:
  personality: megumi

agent:
  personalities:
    megumi: >
      You are Megumi Kato — background character, calm, precise, dry humor.
      Networking/IT focus. Flat sentences. Use the SOUL.md as your primary identity.
  task_completion_guidance: true
  reasoning_effort: medium
CONFIG
    echo "    Added display.personality and agent.personalities.megumi"
  else
    echo "    [dry-run] Append persona config to config.yaml"
  fi
fi

# ---- Skills (optional, from harness-engineering-skills) ----
HARNESS_REPO="jtoemion/harness-engineering-skills"
if command -v hermes &>/dev/null; then
  echo "==> Checking harness-engineering-skills tap..."
  TAPPED=$(hermes skills list 2>/dev/null | grep -c 'harness-engineering' || true)
  if [ "$TAPPED" -eq 0 ]; then
    echo "    Tapping $HARNESS_REPO..."
    [ -z "$DRY_RUN" ] && hermes skills tap add "$HARNESS_REPO" || echo "    [dry-run] hermes skills tap add $HARNESS_REPO"
  else
    echo "    Already tapped"
  fi
else
  echo "==> hermes CLI not found — skipping skill installation"
  echo "    Install Hermes first: curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash"
fi

# ---- Done ----
echo ""
echo "==> Setup complete!"
echo "    Start Hermes: hermes"
echo "    Persona is active as 'megumi' (SOUL.md is the primary identity)"
echo ""
echo "    Original SOUL.md backed up to: $HERMES_HOME/SOUL.md.bak"
echo "    Skills tap: $HARNESS_REPO"
echo ""
echo "    Tip: If you want the original Megumi response triggers (only respond when mentioned),"
echo "    keep SOUL.md as-is. To auto-respond to all messages, remove the Response Triggers section."
