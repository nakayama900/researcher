# Agent Artifacts Manager (AAM)

Universal artifact, todo, and cache management system for AI agent skills.

## Overview

AAM provides persistent storage and organization for AI agents, enabling:
- **Project-based organization** - Group related work
- **Artifact storage** - Save generated code, research, diagrams
- **Todo tracking** - Manage tasks across sessions
- **KV cache** - Reuse computed results

## Quick Start

### Installation

```bash
cd /Users/k22097kk/work/cc-exts/researcher/aam
./install.sh
```

This creates:
- `~/.aam/` - AAM root directory
- Default project for artifacts
- Skills and commands in `~/.claude/`

### Basic Usage

```bash
# Check current project
/aam-project current

# Save artifact
/aam-artifact save "Research findings..." --type research --title "Analysis"

# Add todo
/aam-todo add "Verify findings" --priority high

# Cache computation
/aam-cache set "web-search:rag" $results --ttl 86400
```

## Directory Structure

```
~/.aam/
├── config.yaml                    # Global configuration
├── projects/
│   ├── project-list.json         # All projects
│   ├── default-20250117/         # Default project
│   │   ├── metadata.json
│   │   ├── artifacts/
│   │   │   ├── code/
│   │   │   ├── research/
│   │   │   ├── diagrams/
│   │   │   └── summaries/
│   │   ├── todos/
│   │   │   └── todo-list.json
│   │   └── cache/
│   │       ├── index.json
│   │       └── <hash>.json
│   └── my-research/
└── active-project                # Symlink to current
```

## Commands

### Project Management

```bash
/aam-project create "my-project" [--description "desc"] [--tags "tags"]
/aam-project list
/aam-project switch "my-project"
/aam-project current
/aam-project delete "my-project"
```

### Artifact Management

```bash
/aam-artifact save <content> --type <type> [--title "title"] [--tags "tags"]
/aam-artifact list [--type <type>] [--tags <tags>]
/aam-artifact get <id>
/aam-artifact delete <id>
```

**Artifact Types**: `code`, `research`, `diagram`, `summary`, `analysis`, `other`

### Todo Management

```bash
/aam-todo add <title> [--description "desc"] [--priority <level>]
/aam-todo list [--status <status>] [--priority <level>]
/aam-todo complete <id>
/aam-todo uncomplete <id>
/aam-todo delete <id>
/aam-todo clear [--status completed]
```

**Priorities**: `low`, `medium`, `high`, `critical`

### KV Cache

```bash
/aam-cache set <key> <value> [--ttl <seconds>] [--tags <tags>]
/aam-cache get <key>
/aam-cache list [--tags <tags>]
/aam-cache delete <key>
/aam-cache clear [--expired] [--all]
```

## Integration with Agent Skills

### Open Researcher Example

```markdown
## Research Workflow with AAM

1. Create research project
   /aam-project create "rag-research" --tags "ai,research"

2. Perform research
   /or-research "RAG best practices 2025" --all

3. Results auto-saved as artifacts
   ← Research report
   ← Code examples
   ← Summary

4. Follow-up todos auto-created
   ← Verify with docs
   ← Compare tools

5. Cached for future queries
   ← Next search hits cache
```

### Generic Agent Pattern

```markdown
## Any Agent Skill Can Use AAM

### Before Work
- Check cache: /aam-cache get <key>
- Switch project: /aam-project switch <project>

### During Work
- Save progress: /aam-artifact save <content>
- Add tasks: /aam-todo add "follow-up task"

### After Work
- Cache results: /aam-cache set <key> <value>
- Mark todos complete: /aam-todo complete <id>
```

## Benefits

### For Agents

- **Persistence**: State across sessions
- **Reusability**: Cache expensive computations
- **Organization**: Project-based structure
- **Context**: Maintain work context

### For Users

- **Continuity**: Resume work where left off
- **Traceability**: Full history of artifacts
- **Organization**: All work in one place
- **Efficiency**: Reuse previous results

## File Structure

```
aam/
├── skills/                         # Claude Code skills
│   ├── aam-architecture.md        # Technical reference
│   ├── aam-project.md             # Project management
│   ├── aam-artifact.md            # Artifact storage
│   ├── aam-todo.md                # Todo tracking
│   └── aam-cache.md               # KV cache
├── commands/                       # CLI commands
│   ├── aam-project.md
│   ├── aam-artifact.md
│   ├── aam-todo.md
│   └── aam-cache.md
├── install.sh                      # Installation script
├── uninstall.sh                    # Uninstallation script
└── README.md                       # This file
```

## Configuration

Edit `~/.aam/config.yaml`:

```yaml
defaults:
  project: default
  artifact_type: other
  todo_priority: medium
  cache_ttl: 86400

storage:
  max_project_count: 50
  max_artifact_size_mb: 10
  max_cache_size_mb: 100

retention:
  artifact_days: 90
  completed_todo_days: 30
  cache_days: 7
```

## Best Practices

### 1. Project Organization

```bash
# Create project for each work stream
/aam-project create "rag-research" --tags "ai,research"
/aam-project create "feature-auth" --tags "development,feature"
/aam-project create "bug-investigation" --tags "bug,analysis"

# Switch between contexts
/aam-project switch "rag-research"
# ... work ...
/aam-project switch "feature-auth"
# ... work ...
```

### 2. Artifact Management

```bash
# Save with context
/aam-artifact save $research_report \
  --type research \
  --title "RAG Architecture 2025" \
  --description "Comprehensive RAG system analysis" \
  --tags "ai,research,rag"

# Find artifacts later
/aam-artifact list --type research --tags "rag"
```

### 3. Todo Workflow

```bash
# Plan work
/aam-todo add "Research RAG" --priority high
/aam-todo add "Implement POC" --priority high
/aam-todo add "Write tests" --priority medium

# Work through todos
/aam-todo complete abc123  # Research done
/aam-todo list  # What's next

# Clean up
/aam-todo clear --status completed --older-than 30
```

### 4. Caching Strategy

```bash
# Cache expensive computations
/or-research "AI trends 2025" --all
/aam-cache set "research:ai-trends-2025" $results --ttl 604800

# Reuse later
/aam-cache get "research:ai-trends-2025"
```

## Advanced Usage

### Cross-Project Artifacts

```bash
# Save in one project
/aam-project switch "research"
/aam-artifact save "findings..." --type research

# Reference from another project
/aam-project switch "implementation"
# Use saved findings as context
```

### Artifact Relationships

```bash
# Save related artifacts
/aam-artifact save "architecture diagram" --type diagram --id arch-001
/aam-artifact save "code implementation" --type code --related arch-001

# Link todos to artifacts
/aam-todo add "Implement arch-001" --related arch-001
```

### Cache Invalidation

```bash
# Check cache age
/aam-cache list

# Clear expired
/aam-cache clear --expired

# Clear old
/aam-cache clear --older-than 7
```

## Examples

### Research Session

```bash
# 1. Create project
/aam-project create "llm-benchmark" --tags "ai,research"

# 2. Plan research
/aam-todo add "Benchmark Claude vs GPT-4" --priority high
/aam-todo add "Create comparison table" --priority medium
/aam-todo add "Write report" --priority medium

# 3. Do research
/or-research "Claude vs GPT-4 benchmark 2025" --all

# 4. Results saved automatically
# - Research report (artifact)
# - Comparison table (artifact)
# - Follow-up tasks (todos)

# 5. Mark complete
/aam-todo complete abc123

# 6. Next session
/aam-project switch "llm-benchmark"
/aam-todo list  # See remaining tasks
```

### Development Session

```bash
# 1. Create project
/aam-project create "user-auth" --tags "development,feature"

# 2. Plan implementation
/aam-todo add "Design auth flow" --priority high
/aam-todo add "Implement login" --priority high
/aam-todo add "Add tests" --priority high

# 3. Implement
# (code generation saves artifacts automatically)

# 4. Track progress
/aam-todo complete abc123  # Design done
/aam-todo complete def456  # Implementation done

# 5. Review artifacts
/aam-artifact list --type code
```

## Troubleshooting

### No Active Project

```bash
/aam-project list  # See available projects
/aam-project switch <project-id>  # Switch to project
```

### Cache Miss

```bash
/aam-cache list  # See cached keys
/aam-cache set <key> <value>  # Set cache value
```

### Todo List Empty

```bash
/aam-todo add "Start working on project" --priority medium
```

## Uninstallation

```bash
cd /Users/k22097kk/work/cc-exts/researcher/aam
./uninstall.sh
```

This removes skills and commands. Data preserved in `~/.aam/` unless you choose to delete it.

## License

MIT License

## Contributing

This is part of the Open Researcher project. Contributions welcome!
