---
description: Track and manage tasks across AI agent interactions
---

# Agent Artifacts Manager: Todo Management

Track tasks and action items across multiple AI agent sessions.

## Usage

```
/aam-todo add <title> [options]
/aam-todo list [options]
/aam-todo complete <id>
/aam-todo uncomplete <id>
/aam-todo delete <id>
/aam-todo clear
```

## Examples

```bash
# Add task
/aam-todo add "Implement user authentication" --priority high

# Add with description
/aam-todo add "Fix performance bug" \
  --description "Query optimization needed for user list" \
  --priority critical \
  --tags "bug,performance"

# List all todos
/aam-todo list

# List by status
/aam-todo list --status pending

# Complete task
/aam-todo complete abc123

# Delete task
/aam-todo delete abc123

# Clear completed
/aam-todo clear --status completed
```

## Options

### Add Options
- `--description <text>` - Detailed description
- `--priority <level>` - low, medium, high, critical
- `--tags <tags>` - Comma-separated tags

### List Options
- `--status <status>` - Filter by status: pending, in_progress, completed
- `--priority <level>` - Filter by priority
- `--tags <tags>` - Filter by tags
- `--limit <n>` - Limit results

### Clear Options
- `--status <status>` - Clear specific status (default: completed)
- `--older-than <days>` - Clear todos older than N days

## Output Format

### Add Output

```markdown
## Todo Added

**ID**: abc123
**Title**: Implement user authentication
**Priority**: high
**Status**: pending

**View**: /aam-todo list
```

### List Output

```markdown
## Todos (8)

### Critical (1)
- [ ] abc123: Fix authentication bug (critical)
  Tags: bug,security

### High (2)
- [ ] def456: Implement user auth (high)
  Tags: feature,auth
- [~] ghi789: Optimize queries (in_progress)
  Tags: performance

### Medium (3)
- [x] jkl012: Write tests (completed)
  Tags: testing
...

Use /aam-todo complete <id> to mark complete.
```

## Priority Levels

| Priority | Description | Usage |
|----------|-------------|-------|
| `critical` | Blocking issues | Production bugs, security issues |
| `high` | Important tasks | Feature work, important fixes |
| `medium` | Normal tasks | Regular work items |
| `low` | Nice to have | Improvements, refactoring |

## Integration with Agent Skills

### Research Agents

```markdown
After research:
1. Add todo for verification
2. Add todo for additional research
3. Add todo for implementation

Example:
/aam-todo add "Verify research with 3 more sources" --priority medium
```

### Code Generation

```markdown
After code generation:
1. Add todos for testing
2. Add todos for documentation
3. Add todos for code review

Example:
/aam-todo add "Add unit tests for auth module" --priority high
```

### Analysis

```markdown
After analysis:
1. Add todos for follow-up analysis
2. Add todos for recommendations
3. Add todos for stakeholder review

Example:
/aam-todo add "Present findings to team" --priority medium
```

## Best Practices

### 1. Use Descriptive Titles

```bash
❌ BAD: /aam-todo add "fix bug"
✅ GOOD: /aam-todo add "Fix authentication token expiration bug"
```

### 2. Set Appropriate Priority

```bash
# Critical: Production issues
/aam-todo add "Fix security vulnerability" --priority critical

# High: Important features
/aam-todo add "Implement user registration" --priority high

# Medium: Regular work
/aam-todo add "Update documentation" --priority medium

# Low: Improvements
/aam-todo add "Refactor code style" --priority low
```

### 3. Add Context

```bash
/aam-todo add "Optimize database queries" \
  --description "User list takes 5+ seconds, need to add indexes" \
  --priority high \
  --tags "performance,database"
```

### 4. Complete Tasks When Done

```bash
# Mark as complete
/aam-todo complete abc123

# View completed
/aam-todo list --status completed

# Clean up old completed tasks
/aam-todo clear --status completed --older-than 30
```

## Todo Workflow

```bash
# Research session starts
/aam-todo add "Research RAG best practices" --priority high
/aam-todo add "Compare vector databases" --priority medium

# During research
/aam-todo complete abc123  # RAG research done
/aam-todo add "Verify findings with docs" --priority medium

# Research complete
/aam-todo complete def456

# Next session
/aam-todo list  # See what's pending
```

## See Also

- `/aam-artifact` - Save research results
- `/aam-project` - Switch projects
- `/aam-cache` - Cache computations
