---
description: Deep content scraping with optional recursive link following
---

# Open Researcher: Scrape URL

Scrape web content with automatic screenshot capture and link discovery.

## Usage

```
/or-scrape <url>
```

## Examples

```bash
# Single page scrape
/or-scrape https://docs.anthropic.com/claude/docs

# With link filtering
/or-scrape https://blog.example.com --filter:/blog/

# With recursive scraping
/or-scrape https://docs.example.com --filter:/docs/api/ --depth:2 --links:10

# Specific pattern
/or-scrape https://example.com/tutorials --filter:/tutorials/.*-guide$
```

## Options

- `--filter:pattern` - Regex to filter links (e.g., `/blog/`, `/docs/api/`)
- `--depth:N` - Max link depth (default: 1)
- `--links:N` - Max links per level (default: 5)
- `--format:fmt` - Output format: markdown, html (default: markdown)

## What This Does

1. Scrapes the main URL for full content
2. Captures page screenshot
3. Discovers all links on the page
4. Optionally follows filtered links recursively
5. Returns structured content with metadata

## Output

Full page content with:
- Title and description
- Complete markdown content
- Screenshot capture status
- All discovered links
- Recursive scrape results (if depth > 0)
- Content previews from sub-pages

## See Also

- `/or-search` - For finding URLs to scrape
- `/or-research` - For search + scrape workflow
- `/or-analyze` - For analyzing scraped content
