#!/bin/bash

# Uninstall script for readability-extract tool
# This script removes the readability extraction tool from Claude Code commands

set -e

echo "🗑️ Starting uninstallation of readability-extract tool..."

# Define variables
COMMANDS_DIR="$HOME/.claude/commands"
COMMAND_FILE="$COMMANDS_DIR/readability-extract.md"
PROJECT_DIR="/Users/k22097kk/work/cc-exts/researcher/readability-tool"

# Check if the command file exists
if [ ! -f "$COMMAND_FILE" ]; then
    echo "⚠️  Claude Code command file does not exist. Skipping removal."
else
    # Remove the Claude Code command file
    echo "🗑️  Removing Claude Code command file..."
    rm "$COMMAND_FILE"
    echo "✅ Claude Code command file removed successfully"
fi

# Ask user if they want to remove the tool directory
echo ""
read -p "Do you want to remove the tool directory from '$PROJECT_DIR'? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ -d "$PROJECT_DIR" ]; then
        echo "🗑️  Removing tool directory..."
        rm -rf "$PROJECT_DIR"
        echo "✅ Tool directory removed successfully"
    else
        echo "⚠️  Tool directory does not exist"
    fi
else
    echo "💡 Tool directory left at '$PROJECT_DIR'"
fi

echo ""
echo "🎉 Uninstallation completed!"
echo ""
echo "The readability-extract command has been removed from Claude Code."