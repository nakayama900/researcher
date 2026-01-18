#!/bin/bash

# Agent Artifacts Manager (AAM) Uninstallation Script

set -e

CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
CLAUDE_COMMANDS_DIR="$HOME/.claude/commands"
AAM_ROOT="$HOME/.aam"

echo "🗑️  Uninstalling Agent Artifacts Manager (AAM)..."
echo ""

# Remove skill files
echo "📦 Removing skills..."
for skill in "$CLAUDE_SKILLS_DIR"/aam-*.md; do
    if [ -f "$skill" ]; then
        filename=$(basename "$skill")
        echo "  → $filename"
        rm "$skill"
    fi
done

# Remove command files
echo "📦 Removing commands..."
for command in "$CLAUDE_COMMANDS_DIR"/aam-*.md; do
    if [ -f "$command" ]; then
        filename=$(basename "$command")
        echo "  → $filename"
        rm "$command"
    fi
done

# Ask about AAM data
echo ""
read -p "Remove AAM data directory ($AAM_ROOT)? [y/N] " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗑️  Removing AAM data..."
    rm -rf "$AAM_ROOT"
    echo "  → AAM data removed"
else
    echo "⏸️  AAM data preserved in $AAM_ROOT"
    echo "   To remove manually: rm -rf $AAM_ROOT"
fi

echo ""
echo "✅ Uninstallation complete!"
echo ""
echo "All AAM files have been removed from Claude Code."
