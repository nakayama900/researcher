#!/bin/bash

# Open Researcher Multi-Agent Skills & Commands Installation Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
CLAUDE_COMMANDS_DIR="$HOME/.claude/commands"

echo "🔧 Installing Open Researcher Multi-Agent Skills & Commands..."
echo ""

# Create target directories if they don't exist
mkdir -p "$CLAUDE_SKILLS_DIR"
mkdir -p "$CLAUDE_COMMANDS_DIR"

# Copy skill files
echo "📦 Installing skills..."
for skill in "$SCRIPT_DIR/skills"/open-researcher*.md; do
    if [ -f "$skill" ]; then
        filename=$(basename "$skill")
        echo "  → $filename"
        cp "$skill" "$CLAUDE_SKILLS_DIR/"
    fi
done

# Copy command files
echo "📦 Installing commands..."
for command in "$SCRIPT_DIR/commands"/or-*.md; do
    if [ -f "$command" ]; then
        filename=$(basename "$command")
        echo "  → $filename"
        cp "$command" "$CLAUDE_COMMANDS_DIR/"
    fi
done

echo ""
echo "✅ Installation complete!"
echo ""
echo "Installed files:"
echo "  Skills: $(ls -1 "$CLAUDE_SKILLS_DIR"/open-researcher*.md 2>/dev/null | wc -l | tr -d ' ') files"
echo "  Commands: $(ls -1 "$CLAUDE_COMMANDS_DIR"/or-*.md 2>/dev/null | wc -l | tr -d ' ') files"
echo ""
echo "Available commands:"
echo "  /or-search     - Quick web search"
echo "  /or-scrape     - Scrape URL content"
echo "  /or-analyze    - Analyze content"
echo "  /or-research   - Full research with parallel sub-agents"
echo ""
echo "Skills (multi-agent system):"
echo "  open-researcher-orchestrator  - Parent agent for coordination"
echo "  open-researcher-search-agent  - Web search sub-agent"
echo "  open-researcher-scrape-agent  - Content scraping sub-agent"
echo "  open-researcher-analyze-agent - Content analysis sub-agent"
echo "  open-researcher-architecture  - Technical reference"
echo ""
echo "Quick start:"
echo "  /or-research \"Your research query\" --all"
echo ""
echo "See README.md for more details."
