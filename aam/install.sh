#!/bin/bash

# Agent Artifacts Manager (AAM) Installation Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AAM_ROOT="$HOME/.aam"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
CLAUDE_COMMANDS_DIR="$HOME/.claude/commands"

echo "🔧 Installing Agent Artifacts Manager (AAM)..."
echo ""

# Create AAM directory structure
echo "📁 Creating AAM directory structure..."
mkdir -p "$AAM_ROOT"
mkdir -p "$AAM_ROOT/projects"
mkdir -p "$AAM_ROOT/backups"

# Create default project if none exists
if [ ! -f "$AAM_ROOT/projects/project-list.json" ]; then
    echo "📦 Creating default project..."
    DEFAULT_PROJECT_ID="default-$(date +%Y%m%d)"
    mkdir -p "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID"/{artifacts/{code,research,diagrams,summaries},todos,cache}

    # Create project metadata
    cat > "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID/metadata.json" << EOF
{
  "id": "$DEFAULT_PROJECT_ID",
  "name": "Default",
  "description": "Default project for AI agent artifacts",
  "created_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "updated_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "artifact_count": 0,
  "todo_count": 0,
  "cache_size": 0
}
EOF

    # Create empty todo list
    cat > "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID/todos/todo-list.json" << EOF
{
  "todos": []
}
EOF

    # Create empty cache index
    cat > "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID/cache/index.json" << EOF
{
  "entries": [],
  "total_size": 0,
  "entry_count": 0
}
EOF

    # Create project list
    cat > "$AAM_ROOT/projects/project-list.json" << EOF
{
  "projects": [
    {
      "id": "$DEFAULT_PROJECT_ID",
      "name": "Default",
      "path": "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID"
    }
  ]
}
EOF

    # Set as active project
    ln -sf "$AAM_ROOT/projects/$DEFAULT_PROJECT_ID" "$AAM_ROOT/active-project"
    echo "  → Default project created: $DEFAULT_PROJECT_ID"
fi

# Create config
if [ ! -f "$AAM_ROOT/config.yaml" ]; then
    echo "📝 Creating AAM config..."
    cat > "$AAM_ROOT/config.yaml" << EOF
# Agent Artifacts Manager Configuration

defaults:
  project: default
  artifact_type: other
  todo_priority: medium
  cache_ttl: 86400

storage:
  max_project_count: 50
  max_artifact_size_mb: 10
  max_cache_size_mb: 100
  max_todo_count: 1000

retention:
  artifact_days: 90
  completed_todo_days: 30
  cache_days: 7
EOF
    echo "  → Config created"
fi

# Create target directories if they don't exist
mkdir -p "$CLAUDE_SKILLS_DIR"
mkdir -p "$CLAUDE_COMMANDS_DIR"

# Copy skill files
echo "📦 Installing skills..."
for skill in "$SCRIPT_DIR/skills"/aam-*.md; do
    if [ -f "$skill" ]; then
        filename=$(basename "$skill")
        echo "  → $filename"
        cp "$skill" "$CLAUDE_SKILLS_DIR/"
    fi
done

# Copy command files
echo "📦 Installing commands..."
for command in "$SCRIPT_DIR/commands"/aam-*.md; do
    if [ -f "$command" ]; then
        filename=$(basename "$command")
        echo "  → $filename"
        cp "$command" "$CLAUDE_COMMANDS_DIR/"
    fi
done

echo ""
echo "✅ Installation complete!"
echo ""
echo "AAM Structure:"
echo "  Root: $AAM_ROOT"
echo "  Projects: $AAM_ROOT/projects"
echo "  Active: $AAM_ROOT/active-project"
echo ""
echo "Installed files:"
echo "  Skills: $(ls -1 "$CLAUDE_SKILLS_DIR"/aam-*.md 2>/dev/null | wc -l | tr -d ' ') files"
echo "  Commands: $(ls -1 "$CLAUDE_COMMANDS_DIR"/aam-*.md 2>/dev/null | wc -l | tr -d ' ') files"
echo ""
echo "Available commands:"
echo "  /aam-project     - Project management"
echo "  /aam-artifact    - Artifact management"
echo "  /aam-todo        - Todo tracking"
echo "  /aam-cache       - KV cache storage"
echo ""
echo "Quick start:"
echo "  1. Check current project: /aam-project current"
echo "  2. Create new project: /aam-project create \"my-project\""
echo "  3. Save artifact: /aam-artifact save \"content\" --type research"
echo "  4. Add todo: /aam-todo add \"Task description\""
echo "  5. Cache value: /aam-cache set \"key\" \"value\""
echo ""
echo "See AAM README for more details."
