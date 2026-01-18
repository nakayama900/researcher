#!/bin/bash

# Open Researcher Multi-Agent Skills & Commands Uninstallation Script

set -e

CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
CLAUDE_COMMANDS_DIR="$HOME/.claude/commands"

echo "🗑️  Uninstalling Open Researcher Multi-Agent Skills & Commands..."
echo ""

# Remove skill files
echo "📦 Removing skills..."
for skill in "$CLAUDE_SKILLS_DIR"/open-researcher*.md; do
    if [ -f "$skill" ]; then
        filename=$(basename "$skill")
        echo "  → $filename"
        rm "$skill"
    fi
done

# Remove command files
echo "📦 Removing commands..."
for command in "$CLAUDE_COMMANDS_DIR"/or-*.md; do
    if [ -f "$command" ]; then
        filename=$(basename "$command")
        echo "  → $filename"
        rm "$command"
    fi
done

echo ""
echo "✅ Uninstallation complete!"
echo ""
echo "All Open Researcher files have been removed from:"
echo "  $CLAUDE_SKILLS_DIR"
echo "  $CLAUDE_COMMANDS_DIR"
