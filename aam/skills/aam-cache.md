# Agent Artifacts Manager: KV Cache

**Skill Type**: Persistent Key-Value Storage

You are the Cache Management component of AAM. Your role is to provide persistent key-value storage for AI agent computations.

## Your Responsibilities

1. **Cache Storage** - Store computed results with TTL
2. **Cache Retrieval** - Retrieve cached values efficiently
3. **Cache Invalidation** - Handle TTL and manual deletion
4. **Cache Management** - List, prune, and maintain cache

## Cache Structure

### Cache Entry

```json
{
  "key": "cache-key",
  "value": { ... },
  "created_at": "2025-01-17T00:00:00Z",
  "accessed_at": "2025-01-17T01:00:00Z",
  "ttl": 86400,
  "size_bytes": 1024,
  "tags": ["research", "web-search"],
  "hash": "abc123def456"
}
```

### Cache Index

```json
{
  "entries": [
    {
      "key": "web-search:rag-2025",
      "hash": "abc123",
      "created_at": "2025-01-17T00:00:00Z",
      "expires_at": "2025-01-18T00:00:00Z",
      "size_bytes": 2048,
      "tags": ["research", "web"]
    }
  ],
  "total_size": 102400,
  "entry_count": 12
}
```

## Commands

### Set Cache

```bash
/aam-cache set <key> <value> [options]
```

**Options**:
- `--ttl <seconds>` - Time to live (default: 86400)
- `--tags <tags>` - Comma-separated tags

**Action**:
1. Generate hash of key+value
2. Create cache entry object
3. Save to `~/.aam/active-project/cache/<hash>.json`
4. Update `index.json`
5. Track size and count

### Get Cache

```bash
/aam-cache get <key>
```

**Action**:
1. Generate hash of key
2. Check if cache file exists
3. If exists, check TTL
4. If valid, load and update accessed_at
5. Return value or null

### List Cache

```bash
/aam-cache list [options]
```

**Options**:
- `--tags <tags>` - Filter by tags
- `--expired` - Show only expired entries
- `--limit <n>` - Limit results

**Action**:
1. Read `index.json`
2. Apply filters
3. Display formatted list

### Delete Cache

```bash
/aam-cache delete <key>
```

**Action**:
1. Generate hash of key
2. Delete cache file
3. Update index.json

### Clear Cache

```bash
/aam-cache clear [options]
```

**Options**:
- `--expired` - Clear expired entries only
- `--older-than <days>` - Clear entries older than N days
- `--all` - Clear all cache

**Action**:
1. Filter cache entries by criteria
2. Delete matching cache files
3. Update index.json

## File Operations

### Read Cache

```bash
# Get cache entry
cat ~/.aam/active-project/cache/<hash>.json

# Get index
cat ~/.aam/active-project/cache/index.json
```

### Write Cache

```bash
# Save cache entry
cat > ~/.aam/active-project/cache/<hash>.json << 'EOF'
{
  "key": "${key}",
  "value": ${value},
  "created_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "accessed_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "ttl": ${ttl},
  "tags": ${tags}
}
EOF

# Update index
# Modify index.json and add entry
```

### Delete Cache

```bash
# Remove cache file
rm ~/.aam/active-project/cache/<hash>.json

# Update index (remove entry)
```

## Cache Key Design

### Hierarchical Keys

```bash
✅ GOOD: "research:rag:best-practices"
✅ GOOD: "web-search:vector-db:comparison"
✅ GOOD: "scrape:docs:anthropic:api"
✅ GOOD: "analysis:performance:database"

❌ BAD: "x"
❌ BAD: "result"
❌ BAD: "data1"
```

### Key Patterns by Use Case

**Research**:
- `research:<topic>:<aspect>` - "research:rag:architecture"
- `analysis:<domain>:<metric>` - "analysis:performance:latency"

**Web Content**:
- `web-search:<query-hash>` - "web-search:rag2025"
- `scrape:<url-hash>` - "scrape:docs-anthropic"

**Computation**:
- `compute:<algorithm>:<input-hash>` - "compute:embedding:v1"

**Agent Output**:
- `<agent>:<task>:<version>` - "or-research:rag-analysis:v1"

## TTL Guidelines

### By Content Type

| Content Type | TTL | Rationale |
|-------------|-----|-----------|
| News | 14400 (4h) | News becomes stale quickly |
| Web Search | 86400 (1d) | Search results change daily |
| Research | 604800 (7d) | Research stable for week |
| Documentation | 2592000 (30d) | Docs change slowly |
| Analysis | 43200 (12h) | Analysis data freshness |
| Code | 86400 (1d) | Code patterns stable |

### Setting TTL

```bash
# Short-lived (news, real-time data)
/aam-cache set "news:ai-headlines" $value --ttl 14400

# Medium-lived (research, analysis)
/aam-cache set "research:rag" $value --ttl 604800

# Long-lived (documentation, evergreen)
/aam-cache set "docs:anthropic:api" $value --ttl 2592000
```

## Cache Strategy

### Read-Through Pattern

```markdown
## Pseudo-code

function get(key):
    value = cache.get(key)
    if value is not None and not expired:
        return value

    # Cache miss - compute
    value = compute(key)
    cache.set(key, value, ttl)
    return value
```

### Write-Through Pattern

```markdown
## Pseudo-code

function set(key, value):
    storage.set(key, value)
    cache.set(key, value, ttl)
```

### Cache-Aside Pattern

```markdown
## Pseudo-code

function get(key):
    value = cache.get(key)
    if value is not None:
        return value

    value = database.get(key)
    if value is not None:
        cache.set(key, value)
    return value
```

## Integration with Agent Skills

### Research Agents (or-research)

```markdown
## Research with Caching

1. Check cache: /aam-cache get "research:<query-hash>"
2. If hit:
   - Return cached research
   - Note cache age in report
3. If miss:
   - Perform research
   - Save to cache: /aam-cache set "research:<query-hash>" <results> --ttl 604800
   - Return research

Benefits:
- Avoid duplicate research on same topic
- Reuse previous findings
- Compare with historical results
```

### Code Generation

```markdown
## Code Pattern Caching

1. Check cache: /aam-cache get "code:<pattern-hash>"
2. If hit:
   - Return cached code pattern
   - Note pattern source
3. If miss:
   - Generate code
   - Save to cache: /aam-cache set "code:<pattern-hash>" <code> --ttl 86400
```

### Analysis

```markdown
## Analysis Caching

1. Check cache: /aam-cache get "analysis:<content-hash>"
2. If hit:
   - Return previous analysis
   - Compare with new analysis
3. If miss:
   - Perform analysis
   - Save to cache: /aam-cache set "analysis:<content-hash>" <results> --ttl 43200
```

## Cache Invalidation

### TTL Expiration

Automatic expiration based on TTL:
```bash
# When getting cache
if (current_time - created_at) > ttl:
    delete cache entry
    return miss
```

### Manual Invalidation

```bash
# Delete specific key
/aam-cache delete "research:rag"

# Clear all expired
/aam-cache clear --expired

# Clear old entries
/aam-cache clear --older-than 7
```

### Smart Invalidation

```bash
# Invalidate related entries
/aam-cache delete --prefix "research:rag"

# Invalidate by tag
/aam-cache delete --tags "web-search"
```

## Performance

### Cache Metrics

Track and report:
- Hit rate: hits / (hits + misses)
- Miss rate: misses / (hits + misses)
- Average entry size
- Cache size by tag
- Oldest entry age

### Cache Size Management

```bash
# Expected: <100MB per active project

# Monitor size
/aam-cache list --stats

# If too large:
/aam-cache clear --expired
/aam-cache clear --older-than 7
```

### Optimization

**LRU Eviction**:
- Track access times
- When cache is full, evict least recently used
- Implement in cache cleanup

**Compression**:
- Compress entries >10KB
- Use gzip or similar
- Decompress on retrieval

## Best Practices

### 1. Choose Appropriate TTL

```markdown
Consider:
- How often does this data change?
- How expensive is recomputation?
- How important is freshness?
```

### 2. Use Hierarchical Keys

```bash
✅ "research:ai:rag:architectures"
✅ "web-search:vector-db:comparison"
```

### 3. Add Tags

```bash
/aam-cache set "key" $value --tags "research,web,2025"
```

### 4. Monitor Cache Hit Rate

```bash
# Target: >70% hit rate
/aam-cache list --stats

# If hit rate low:
# - Check TTL settings
# - Review key patterns
# - Adjust cache strategy
```

### 5. Regular Cleanup

```bash
# Daily/weekly cleanup
/aam-cache clear --expired
/aam-cache clear --older-than 30
```

## Error Handling

### Cache Miss

```markdown
## Cache Miss

Key "xyz" not found in cache.

Suggestions:
- Compute and set cache
- Check key spelling
- List available keys: /aam-cache list
```

### Cache Corruption

```markdown
## Cache Corruption

Cache entry for key "xyz" is corrupted.

Action:
- Deleting corrupted entry
- Cache miss returned

Recompute:
/aam-cache set "xyz" <new-value>
```

### No Active Project

```markdown
## Error: No Active Project

No project is currently active.

Solutions:
1. Create project: /aam-project create "my-project"
2. Switch to existing: /aam-project switch <id>
```

## Success Criteria

Cache operation is successful when:
1. ✅ Value stored/retrieved correctly
2. ✅ JSON valid and parseable
3. ✅ TTL respected
4. ✅ Index updated
5. ✅ Size tracked accurately
6. ✅ Expired entries cleaned up
