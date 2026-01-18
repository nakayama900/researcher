---
description: Persistent key-value cache for AI agent computations
---

# Agent Artifacts Manager: Cache Command

Manage persistent cache for storing computed results and reusing them.

## Usage

```
/aam-cache set <key> <value> [options]
/aam-cache get <key>
/aam-cache list [options]
/aam-cache delete <key>
/aam-cache clear
```

## Examples

```bash
# Set cache value
/aam-cache set "web-search:rag-2025" '{"results": [...]}'

# Get cache value
/aam-cache get "web-search:rag-2025"

# Set with TTL (time to live)
/aam-cache set "api:github-stats" '{"stars": 1000}' --ttl 3600

# List all cache
/aam-cache list

# List by tag
/aam-cache list --tags "research"

# Delete cache entry
/aam-cache delete "web-search:rag-2025"

# Clear expired cache
/aam-cache clear --expired

# Clear all cache
/aam-cache clear --all
```

## Options

### Set Options
- `--ttl <seconds>` - Time to live (default: 86400 = 1 day)
- `--tags <tags>` - Comma-separated tags

### List Options
- `--tags <tags>` - Filter by tags
- `--expired` - Show only expired entries
- `--limit <n>` - Limit results

### Clear Options
- `--expired` - Clear expired entries only
- `--older-than <days>` - Clear entries older than N days
- `--all` - Clear all cache

## Cache Key Patterns

Good cache key patterns:
- `web-search:<query-hash>` - Web search results
- `scrape:<url-hash>` - Scraped content
- `analysis:<content-hash>` - Analysis results
- `research:<topic-hash>` - Research findings

## Output Format

### Set Output

```markdown
## Cache Entry Set

**Key**: web-search:rag-2025
**TTL**: 86400 seconds (1 day)
**Size**: 2.3 KB
**Expires**: 2025-01-18 22:30

**Tags**: research,web
```

### Get Output

```markdown
## Cache Hit

**Key**: web-search:rag-2025
**Age**: 2 hours old
**Expires**: In 22 hours

---
{cached value}
---
```

### List Output

```markdown
## Cache Entries (12)

### web-search:rag-2025
**Size**: 2.3 KB
**Age**: 2 hours
**Expires**: 22 hours
**Tags**: research,web

### scrape:docs-anthropic
**Size**: 15 KB
**Age**: 1 day
**Expires**: EXPIRED
**Tags**: docs,scrape

...

Use /aam-cache get <key> to retrieve value.
```

## Use Cases

### Research Caching

```bash
# After expensive research
/aam-cache set "research:rag-comparison" $research_result --ttl 604800

# Reuse in next session
/aam-cache get "research:rag-comparison"
```

### Web Search Caching

```bash
# Cache web search results
/aam-cache set "search:vector-db-2025" $search_results --tags "web,research"

# Check cache before searching
if /aam-cache get "search:vector-db-2025"; then
  echo "Using cached results"
else
  /or-search "vector database 2025"
  /aam-cache set "search:vector-db-2025" $results
fi
```

### Computation Caching

```bash
# Cache expensive analysis
/aam-cache set "analysis:performance-metrics" $metrics --tags "analysis"

# Reuse when needed
/aam-cache get "analysis:performance-metrics"
```

## Best Practices

### 1. Use Hierarchical Keys

```bash
✅ GOOD: "research:rag:best-practices"
✅ GOOD: "web-search:vector-db:comparison"
❌ BAD: "x123"
```

### 2. Set Appropriate TTL

```bash
# Short-lived (1 hour)
/aam-cache set "api:stock-price" $value --ttl 3600

# Medium-lived (1 day)
/aam-cache set "web-search:news" $value --ttl 86400

# Long-lived (1 week)
/aam-cache set "research:evergreen" $value --ttl 604800
```

### 3. Add Tags

```bash
/aam-cache set "research:ai" $value --tags "research,ai,2025"
```

### 4. Clean Up Expired

```bash
# Remove expired entries
/aam-cache clear --expired

# Remove old entries
/aam-cache clear --older-than 30
```

## Cache Strategy

### Check Before Compute

```markdown
## Research Workflow

1. Check cache: /aam-cache get <key>
2. If miss:
   - Perform research
   - Save to cache: /aam-cache set <key> <value>
3. If hit:
   - Use cached value
   - Note cache age in report
```

### TTL Guidelines

| Content Type | TTL | Rationale |
|-------------|-----|-----------|
| News | 1-4 hours | News becomes stale quickly |
| Web search | 1-7 days | Search results change moderately |
| Research | 7-30 days | Research findings stable |
| Documentation | 30-90 days | Docs change slowly |
| Analysis | 1-7 days | Depends on data volatility |

## Performance

### Cache Benefits

- **Speed**: Cache hit returns in <10ms vs research taking 1-3 min
- **Cost**: Reduced API calls
- **Consistency**: Same results for same query

### Cache Size Management

```bash
# Monitor cache size
/aam-cache list --stats

# Expected: <100MB per active project
# If larger: /aam-cache clear --expired
```

## See Also

- `/aam-artifact` - Save permanent results
- `/aam-todo` - Track tasks
- `/aam-project` - Project management
