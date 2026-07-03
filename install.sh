#!/usr/bin/env bash
# x-to-skill installer
# Usage: curl -fsSL https://raw.githubusercontent.com/nalediym/x-to-skill/main/install.sh | bash

set -euo pipefail

REPO="https://github.com/nalediym/x-to-skill.git"
INSTALL_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/x-to-skill"
CLAUDE_SKILLS="$HOME/.claude/skills"

echo "Installing x-to-skill..."

# Clone or update
if [ -d "$INSTALL_DIR" ]; then
  echo "Updating existing install..."
  git -C "$INSTALL_DIR" pull --ff-only
else
  echo "Cloning repo..."
  git clone "$REPO" "$INSTALL_DIR"
fi

# Symlink into Claude Code skills
mkdir -p "$CLAUDE_SKILLS"
ln -sf "$INSTALL_DIR" "$CLAUDE_SKILLS/x-to-skill"

echo ""
echo "Installed! Verify with:"
echo "  ls -la $CLAUDE_SKILLS/x-to-skill/SKILL.md"
echo ""
echo "Usage: In Claude Code, type /x-to-skill and paste a screenshot, URL, or idea."
