# Agent Artifacts Manager (AAM) Architecture

Universal artifact, todo, and cache management system for AI agent skills.

## Overview

AAM provides a persistent storage and organization layer for AI agents, enabling:
- **Project-based organization** - Group related artifacts by project
- **Artifact management** - Save, retrieve, and organize generated content
- **Todo tracking** - Manage tasks across agent interactions
- **KV cache** - Persistent key-value store for computed results
- **Cross-session persistence** - Maintain state between conversations

## Directory Structure

```
~/.aam/                              # AAM root directory
├── config.yaml                       # Global configuration
├── projects/
│   ├── project-list.json            # Index of all projects
│   ├── project-a/                   # Example project
│   │   ├── metadata.json            # Project metadata
│   │   ├── artifacts/               # Generated artifacts
│   │   │   ├── code/
│   │   │   ├── research/
│   │   │   ├── diagrams/
│   │   │   └── summaries/
│   │   ├── todos/                  # Task tracking
│   │   │   └── todo-list.json
│   │   └── cache/                  # KV storage
│   │       ├── index.json          # Cache index
│   │       └── <hash>.json         # Cache entries
│   ├── project-b/
│   └── project-c/
└── active-project                   # Symlink to current project
```

## Core Concepts

### 1. Projects

Projects are top-level containers for organizing work.

**Project Metadata**:
```json
{
  "id": "project-id",
  "name": "Project Name",
  "description": "Project description",
  "created_at": "2025-01-17T00:00:00Z",
  "updated_at": "2025-01-17T00:00:00Z",
  "artifact_count": 15,
  "todo_count": 8,
  "cache_size": 1024
}
```

### 2. Artifacts

Artifacts are persistent outputs from agent work.

**Artifact Types**:
- `code` - Generated code files
- `research` - Research reports and findings
- `diagram` - Diagrams and visualizations
- `summary` - Summaries and documentation
- `analysis` - Analysis results
- `other` - Miscellaneous artifacts

**Artifact Metadata**:
```json
{
  "id": "artifact-id",
  "type": "code|research|diagram|summary|analysis|other",
  "name": "Artifact name",
  "description": "Description",
  "content_path": "artifacts/code/main.py",
  "created_at": "2025-01-17T00:00:00Z",
  "tags": ["tag1", "tag2"],
  "source_agent": "or-research",
  "size_bytes": 2048
}
```

### 3. Todos

Todos track tasks across agent interactions.

**Todo Item**:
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
  "related_artifacts": ["artifact-id-1"]
}
```

### 4. KV Cache

Persistent key-value store for computed results.

**Cache Entry**:
```json
{
  "key": "cache-key",
  "value": { ... },
  "created_at": "2025-01-17T00:00:00Z",
  "accessed_at": "2025-01-17T01:00:00Z",
  "ttl": 86400,
  "size_bytes": 1024,
  "tags": ["research", "web-search"]
}
```

## File System Operations

### Project Management

```bash
# Create project
mkdir -p ~/.aam/projects/<project-id>/{artifacts/{code,research,diagrams,summaries},todos,cache}

# Update project list
# Modify ~/.aam/projects/project-list.json

# Set active project
ln -sf ~/.aam/projects/<project-id> ~/.aam/active-project
```

### Artifact Operations

```bash
# Save artifact
echo "{content}" > ~/.aam/active-project/artifacts/<type>/<artifact-id>.json
echo "{metadata}" > ~/.aam/active-project/artifacts/<type>/<artifact-id>.meta.json

# List artifacts
find ~/.aam/active-project/artifacts -name "*.meta.json"
```

### Todo Operations

```bash
# Add todo
# Append to ~/.aam/active-project/todos/todo-list.json

# Update todo
# Modify entry in ~/.aam/active-project/todos/todo-list.json
```

### Cache Operations

```bash
# Set cache value
echo "{value}" > ~/.aam/active-project/cache/<hash>.json
# Update index.json

# Get cache value
cat ~/.aam/active-project/cache/<hash>.json
```

## Integration with Agent Skills

### Usage Pattern

```markdown
## From any agent skill:

1. Check if project exists
   /aam-project current

2. Save artifact from agent work
   /aam-artifact save <content> --type research --title "Analysis"

3. Add follow-up task to todos
   /aam-todo add "Verify findings with additional sources" --priority high

4. Cache expensive computation
   /aam-cache set "web-search:rag-2025" <results> --ttl 3600

5. Retrieve from cache on next run
   /aam-cache get "web-search:rag-2025"
```

### Example Workflows

**Research Agent**:
```
1. Check cache for existing research on query
2. If miss, perform research
3. Save results as artifact
4. Cache results for future queries
5. Create todos for follow-up research
```

**Code Generation Agent**:
```
1. Save generated code as artifact
2. Add implementation todos
3. Cache code patterns for reuse
```

**Analysis Agent**:
```
1. Retrieve past analysis from cache
2. Compare with current analysis
3. Save combined results as artifact
4. Update todos with discrepancies found
```

## Configuration

### Global Config (~/.aam/config.yaml)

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
  max_todo_count: 1000

retention:
  artifact_days: 90
  completed_todo_days: 30
  cache_days: 7

paths:
  aam_root: ~/.aam
  projects_dir: ~/.aam/projects
  active_link: ~/.aam/active-project
```

## Performance Considerations

### Cache Efficiency

**Hit Rate Target**: >70%
**Avg Lookup**: <10ms for cache hit
**Storage Growth**: <1MB/day per active project

### Optimization Strategies

1. **LRU Eviction** - Remove least recently used cache entries
2. **Compression** - Compress large artifacts (>100KB)
3. **Indexing** - Maintain in-memory index for fast lookups
4. **Pruning** - Automatic cleanup of old entries

## Error Handling

### Project Errors

- **No active project**: Auto-create "default" project
- **Project not found**: Suggest `/aam-project list`
- **Project access denied**: Check file permissions

### Artifact Errors

- **Artifact too large**: Suggest compression or external storage
- **Artifact not found**: List available artifacts
- **Invalid type**: Validate against allowed types

### Cache Errors

- **Cache miss**: Return null, suggest recomputation
- **Cache corruption**: Delete and recompute
- **TTL expired**: Delete entry, return miss

## Security Considerations

### File Permissions

```bash
# Restrict AAM directory to user only
chmod 700 ~/.aam
chmod 600 ~/.aam/projects/*/cache/*.json
```

### Sensitive Data

- API keys should never be cached
- Personal data should be encrypted
- Use appropriate file permissions

### Validation

- Validate all file paths to prevent directory traversal
- Sanitize artifact names and tags
- Limit cache entry sizes

## Future Enhancements

- [ ] Encryption for sensitive artifacts
- [ ] Compression for large artifacts
- [ ] Search across all artifacts
- [ ] Tag-based filtering
- [ ] Artifact versioning
- [ ] Cross-project references
- [ ] Import/export functionality
- [ ] Remote sync (S3, GCS)
- [ ] Web UI for browsing artifacts
- [ ] Metrics and analytics

## Comparison with Alternatives

| Feature | AAM | File System | Database |
|---------|-----|-------------|----------|
| Project organization | ✓ | Manual | Complex |
| Typed artifacts | ✓ | No | Schema required |
| Todo tracking | ✓ | No | Manual |
| Persistent cache | ✓ | No | Built-in |
| Agent integration | ✓ | No | Manual |
| Zero setup | ✓ | ✓ | ✗ |
| Portability | ✓ | ✓ | Complex |

## Migration Guide

### From File-Based Artifacts

```bash
# Before: Manual file organization
~/research/project1/reports/
~/research/project1/code/

# After: AAM
/aam-project create project1
/aam-artifact save report.md --project project1 --type research
/aam-artifact save main.py --project project1 --type code
```

### From In-Memory State

```bash
# Before: State lost between sessions
# After: Persistent state
/aam-cache set "computed-result" <value>
# Retrieved in next session
```
