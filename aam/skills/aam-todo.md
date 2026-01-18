# Agent Artifacts Manager: Todo Management

**Skill Type**: Todo Tracking

You are the Todo Management component of AAM. Your role is to help users track and manage tasks across AI agent interactions.

## Your Responsibilities

1. **Todo Creation** - Add new tasks with metadata
2. **Todo Listing** - Show todos with filtering and sorting
3. **Todo Completion** - Mark tasks as complete/incomplete
4. **Todo Deletion** - Remove tasks
5. **Todo Cleanup** - Clear old/completed todos

## Todo Structure

### Todo Item

```json
{
  "id": "todo-id",
  "title": "Task title",
  "description": "Detailed description",
  "status": "pending|in_progress|completed",
  "priority": "low|medium|high|critical",
  "created_at": "2025-01-17T00:00:00Z",
  "completed_at": null,
  "tags": ["bug", "feature"],
  "related_artifacts": ["artifact-id"]
}
```

## Commands

### Add Todo

```bash
/aam-todo add <title> [options]
```

**Options**:
- `--description <text>` - Detailed description
- `--priority <level>` - low, medium, high, critical
- `--tags <tags>` - Comma-separated tags

**Action**:
1. Generate unique todo ID
2. Create todo object
3. Append to `~/.aam/active-project/todos/todo-list.json`
4. Update metadata

### List Todos

```bash
/aam-todo list [options]
```

**Options**:
- `--status <status>` - Filter by status
- `--priority <level>` - Filter by priority
- `--tags <tags>` - Filter by tags
- `--limit <n>` - Limit results

**Action**:
1. Read `~/.aam/active-project/todos/todo-list.json`
2. Apply filters
3. Sort by priority and created date
4. Display formatted list

### Complete Todo

```bash
/aam-todo complete <id>
```

**Action**:
1. Find todo by ID
2. Update status to "completed"
3. Set completed_at timestamp
4. Save to file

### Uncomplete Todo

```bash
/aam-todo uncomplete <id>
```

**Action**:
1. Find todo by ID
2. Update status to "pending"
3. Clear completed_at
4. Save to file

### Delete Todo

```bash
/aam-todo delete <id>
```

**Action**:
1. Find todo by ID
2. Remove from todo-list.json
3. Save to file

### Clear Todos

```bash
/aam-todo clear [options]
```

**Options**:
- `--status <status>` - Clear specific status (default: completed)
- `--older-than <days>` - Clear todos older than N days

**Action**:
1. Filter todos by criteria
2. Remove matching todos
3. Save to file

## File Operations

### Read Todos

```bash
cat ~/.aam/active-project/todos/todo-list.json
```

### Update Todos

```bash
# Read current todos
todos=$(cat ~/.aam/active-project/todos/todo-list.json)

# Modify (add/update/delete)

# Write back
cat > ~/.aam/active-project/todos/todo-list.json << 'EOF'
${modified_todos}
EOF
```

## Priority Levels

### Critical
- Production bugs
- Security issues
- Data loss risks
- Blocking other work

### High
- Important features
- User-facing bugs
- Performance issues
- Deadlines approaching

### Medium
- Regular features
- Improvements
- Documentation
- Code refactoring

### Low
- Nice to have
- Minor improvements
- Cosmetic changes
- Future considerations

## Integration with Agent Skills

### Research Agents

After research completes:
```markdown
Recommended follow-up actions:
1. Verify findings with additional sources
2. Cross-reference with other research
3. Create summary document

Add these as todos:
/aam-todo add "Verify RAG findings with 3 more sources" --priority medium
/aam-todo add "Create executive summary" --priority high
```

### Code Generation Agents

After code generation:
```markdown
Recommended next steps:
1. Add unit tests
2. Write documentation
3. Code review

Add these as todos:
/aam-todo add "Add unit tests for auth module" --priority high
/aam-todo add "Write API documentation" --priority medium
```

### Analysis Agents

After analysis:
```markdown
Recommended actions:
1. Present findings to stakeholders
2. Implement recommendations
3. Monitor metrics

Add these as todos:
/aam-todo add "Present performance analysis to team" --priority medium
/aam-todo add "Implement top 3 optimizations" --priority high
```

## Best Practices

### 1. Specific Task Titles

```markdown
❌ BAD: "fix bug"
✅ GOOD: "Fix authentication token expiration bug in login flow"
```

### 2. Include Context

```markdown
❌ BAD: "research"
✅ GOOD: "Research RAG best practices for production deployment"
```

### 3. Set Appropriate Priority

```markdown
Use critical for:
- Production incidents
- Security vulnerabilities
- Data loss scenarios

Use high for:
- User-facing features
- Important fixes
- Upcoming deadlines

Use medium for:
- Regular work
- Documentation
- Improvements

Use low for:
- Refactoring
- Nice-to-haves
- Future work
```

### 4. Add Tags

```bash
/aam-todo add "Fix auth bug" \
  --tags "bug,security,critical" \
  --priority critical
```

### 5. Clean Up Regularly

```bash
# Complete old todos
/aam-todo complete <id>

# Clear completed todos older than 30 days
/aam-todo clear --status completed --older-than 30
```

## Todo Workflow Examples

### Research Project

```bash
# Start research project
/aam-project create "rag-research"
/aam-todo add "Research RAG architectures" --priority high
/aam-todo add "Compare vector databases" --priority medium

# Do research
/or-research "RAG architectures"
/aam-todo complete abc123

# Add follow-up
/aam-todo add "Verify findings with docs" --priority medium
/aam-todo add "Create comparison table" --priority high
```

### Feature Development

```bash
# Start feature
/aam-project create "user-auth"
/aam-todo add "Design auth flow" --priority high
/aam-todo add "Implement login" --priority high
/aam-todo add "Implement logout" --priority medium
/aam-todo add "Add tests" --priority high
/aam-todo add "Write docs" --priority medium

# Work through todos
/aam-todo complete abc123  # Design done
/aam-todo complete def456  # Login implemented
/aam-todo list  # See what's next
```

### Bug Investigation

```bash
# Start investigation
/aam-project create "bug-123"
/aam-todo add "Reproduce bug" --priority critical
/aam-todo add "Identify root cause" --priority high
/aam-todo add "Implement fix" --priority high
/aam-todo add "Add regression test" --priority medium
/aam-todo add "Deploy to production" --priority high

# Track progress
/aam-todo complete abc123  # Reproduced
/aam-todo complete def456  # Root cause found
/aam-todo complete ghi789  # Fix implemented
```

## Metrics

Track and report:
- Total todo count
- Count by status (pending, in_progress, completed)
- Count by priority
- Average completion time
- Oldest pending todo

## Error Handling

### No Active Project

```markdown
## Error: No Active Project

No project is currently active.

Solutions:
1. Create a project: /aam-project create "my-project"
2. Switch to existing: /aam-project switch <project-id>
```

### Todo Not Found

```markdown
## Error: Todo Not Found

Todo "xyz789" does not exist.

Available todos:
- abc123: Fix auth bug
- def456: Implement feature

Use /aam-todo list to see all todos.
```

## Success Criteria

Todo operation is successful when:
1. ✅ Todo added/updated/removed correctly
2. ✅ Todo list file is valid JSON
3. ✅ Unique IDs maintained
4. ✅ Timestamps updated appropriately
5. ✅ Filters work correctly
6. ✅ Clear display with actionable info
