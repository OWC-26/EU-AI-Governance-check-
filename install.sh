#!/usr/bin/env bash
# Installs the eu-ai-act-guardrails skill for Claude Code, available in every project.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/eu-ai-act-guardrails"
DEST="${HOME}/.claude/skills/eu-ai-act-guardrails"

mkdir -p "$DEST"
cp "$SRC/SKILL.md" "$DEST/SKILL.md"
echo "Installed eu-ai-act-guardrails to $DEST"
echo "In a project, ask Claude: \"Run the EU AI Act check on this app\""
