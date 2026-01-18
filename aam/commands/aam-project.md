---
description: Manage project-based artifact storage for AI agent outputs
---

# Agent Artifacts Manager: Artifact Command

Quick command for saving artifacts without detailed options.

## Usage

```
/aam-artifact <content> --type <type>
```

## Quick Examples

```bash
# Save research finding
/aam-artifact "RAG systems use vector databases for semantic search" \
  --type research \
  --tags "ai,research"

# Save code snippet
/aam-artifact 'def authenticate(user): ...' \
  --type code \
  --tags "python,auth"

# From file
/aam-artifact @research.md --type research
```

## Quick Options

- `--type <type>` - code, research, diagram, summary, analysis, other (required)
- `--tags <tags>` - Comma-separated tags
- `--title <title>` - Artifact title

## Output

```
Artifact saved: abc123 (research)
View with: /aam-artifact get abc123
```

## Full Management

For advanced artifact management:
```bash
/aam-artifact list          # List all artifacts
/aam-artifact get <id>      # Get specific artifact
/aam-artifact delete <id>   # Delete artifact
```

## See Also

- `/aam-project` - Project management
- `/aam-todo` - Todo tracking
- `/aam-cache` - KV storage
