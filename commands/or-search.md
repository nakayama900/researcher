---
description: Quick web search with AI-powered result filtering and metadata extraction
---

# Open Researcher: Quick Web Search

Execute intelligent web search via Firecrawl with automatic result filtering.

## Usage

```
/or-search <query>
```

## Examples

```bash
# Basic search
/or-search React Server Components best practices

# With time filter
/or-search "TypeScript 5.0 features" --time:past-week

# Site-specific
/or-search site:docs.anthropic.com "Claude API examples"

# With custom limit
/or-search "Next.js deployment" --limit:10
```

## Options

- `--limit:N` - Number of results (default: 5)
- `--time:period` - past-hour, past-day, past-week, past-month, past-year

## What This Does

1. Executes web search via Firecrawl
2. Applies smart filtering based on query intent
3. Returns structured results with metadata
4. Extracts dates, titles, descriptions
5. Provides source links

## Output

Structured search results with:
- Result titles and URLs
- Descriptions and metadata
- Extracted publication dates (when available)
- Relevance ranking
- Link discovery counts

## See Also

- `/or-scrape` - For scraping full content from URLs
- `/or-research` - For comprehensive research workflow
- `/or-analyze` - For analyzing scraped content
