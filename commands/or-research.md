---
description: Comprehensive research using parallel sub-agents for search, scraping, and analysis
---

# Open Researcher: Full Research (Sub-Agent Workflow)

Execute comprehensive research by orchestrating multiple specialized sub-agents in parallel.

## Usage

```
/or-research <query> [analysis_types]
```

## Examples

```bash
# Standard research with all analysis types
/or-research "RAG best practices 2025" --all

# Specific analysis types only
/or-research "Vector database comparison" --facts --trends

# Quick research (facts only)
/or-research "Claude API pricing" --facts

# Time-sensitive research
/or-research "Latest AI regulations" --all --time:past-week

# Documentation deep-dive
/or-research "site:docs.anthropic.com Claude API" --summary --facts
```

## Options

### Analysis Types
- `--facts` - Extract key facts, statistics, metrics
- `--trends` - Identify growth, innovation, adoption patterns
- `--sentiment` - Analyze emotional tone
- `--credibility` - Assess source quality
- `--summary` - Generate executive summary
- `--all` - Run all analysis types

### Search Options
- `--time:period` - Time filter (past-hour, past-day, past-week, past-month, past-year)
- `--limit:N` - Number of search results (default: 10)

### Output Options
- `--include-thinking` - Show agent coordination process
- `--format:fmt` - Output format (markdown, json)

## How It Works

This command uses the **Research Orchestrator** pattern:

### 1. Task Decomposition
The orchestrator analyzes your query and breaks it into sub-tasks:
- Search task: Find relevant sources
- Scrape task: Extract detailed content
- Analysis task(s): Extract insights based on requested types

### 2. Parallel Execution
Multiple sub-agents are launched **simultaneously** for efficiency:

```
┌─────────────────────────────────────────────────────────┐
│              Research Orchestrator                       │
│  (Analyzes query, plans sub-tasks)                      │
└────────────────────┬────────────────────────────────────┘
                     │
        ┌────────────┼────────────┐
        │            │            │
        ▼            ▼            ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│   Search     │ │   Scrape     │ │  Analyze     │
│  Sub-Agent   │ │  Sub-Agent   │ │  Sub-Agent   │
│              │ │              │ │              │
│ Web search   │ │ Content      │ │ Extract      │
│ with filters │ │ extraction   │ │ insights     │
└──────────────┘ └──────────────┘ └──────────────┘
        │            │            │
        └────────────┼────────────┘
                     │
                     ▼
            ┌─────────────────┐
            │   Synthesis     │
            │   & Reporting   │
            └─────────────────┘
```

### 3. Result Synthesis
The orchestrator collects results from all sub-agents and generates a comprehensive report.

## Research Workflow

### Phase 1: Planning (5-10 seconds)
```
Query analysis → Intent detection → Task decomposition → Agent assignment
```

### Phase 2: Execution (30s - 2 minutes)
```
All sub-agents run in parallel:
- Search Agent: Web search with MCP tools
- Scrape Agent: Content extraction from URLs
- Analysis Agent(s): Content analysis
```

### Phase 3: Synthesis (10-30 seconds)
```
Collect results → Cross-reference → Generate report → Provide recommendations
```

**Total time**: 1-3 minutes (vs 5-10 minutes sequential)

## Output Format

```markdown
# Research Report: <query>

Generated: <timestamp>
Research duration: <n> seconds
Sub-agents deployed: <n>

---

## Executive Summary
[High-level overview synthesizing all findings]

## Research Methodology
### Sub-Agent Tasks
1. **Search Agent**: Web search for "<query>"
   - Results found: <n>
   - Time filter: <applied>
   - High relevance: <n>

2. **Scrape Agent**: Content extraction
   - URLs processed: <n>
   - Total words: <n>
   - Success rate: <n>%

3. **Analysis Agent**: <analysis_types>
   - Analysis types: <list>
   - Confidence: <high/medium/low>

## Key Findings
[Synthesized findings from all sub-agents]

### Key Facts Analysis
[From Analysis Agent]

### Trend Analysis
[From Analysis Agent - if --trends]

### Sentiment Analysis
[From Analysis Agent - if --sentiment]

### Credibility Assessment
[From Analysis Agent - if --credibility]

## Detailed Results

### Search Results
[From Search Agent - top sources]

### Content Analysis
[From Scrape Agent - extracted content summaries]

## Synthesis & Recommendations
[AI-generated insights and action items]

## Sources
[All sources with relevance and credibility scores]

## Appendix
- Sub-agent execution times
- Data volume processed
- Analysis confidence metrics
```

## Research Intents

### Technology Research
```
Query: "Compare LangChain vs LlamaIndex"

Sub-agents:
1. Search: Documentation, comparisons, benchmarks
2. Scrape: Official docs, technical blogs
3. Analysis: Key facts (features, performance), Summary

Expected time: 1-2 minutes
```

### Market Intelligence
```
Query: "AI agent market size 2025" --trends

Sub-agents:
1. Search: Market reports, industry analysis (time-filtered)
2. Scrape: Reports, announcements
3. Analysis: Trends, Key facts

Expected time: 1-2 minutes
```

### Documentation Research
```
Query: "site:docs.anthropic.com Claude API patterns"

Sub-agents:
1. Search: Site-specific search
2. Scrape: Documentation pages with link following
3. Analysis: Summary, Key facts

Expected time: 2-3 minutes
```

### News Verification
```
Query: "Breaking AI news" --credibility --sentiment --time:past-day

Sub-agents:
1. Search: Recent news (past day)
2. Scrape: News articles
3. Analysis: Credibility, Sentiment

Expected time: 1-2 minutes
```

## Performance Comparison

| Approach | Time | Efficiency |
|----------|------|------------|
| Sequential (single agent) | 5-10 min | Low |
| **Parallel (sub-agents)** | **1-3 min** | **High** |
| Manual research | 30-60 min | Very Low |

## Analysis Types Reference

| Type | Use Case | Output |
|------|----------|--------|
| `--facts` | Research, comparisons | Statistics, metrics, data points |
| `--trends` | Market analysis, forecasting | Growth patterns, signals |
| `--sentiment` | News, reviews, social media | Tone, opinion analysis |
| `--credibility` | Fact-checking, source evaluation | Quality scores, bias assessment |
| `--summary` | Quick overview | Executive summary, key takeaways |
| `--all` | Comprehensive research | All above analyses |

## Best Practices

### 1. Be Specific with Queries
```bash
❌ BAD: /or-research "AI"
✅ GOOD: /or-research "RAG best practices production 2025"
```

### 2. Use Appropriate Analysis Types
```bash
# For data-heavy research
/or-research "Market size report" --facts --trends

# For news verification
/or-research "Breaking news" --credibility --sentiment

# For quick overview
/or-research "Technology overview" --summary
```

### 3. Apply Time Filters for Current Events
```bash
/or-research "Latest developments" --all --time:past-week
```

### 4. Use Site Filters for Documentation
```bash
/or-research "site:docs.example.com API reference" --summary
```

## Advanced Features

### Visible Agent Coordination
`--include-thinking` shows how orchestrator coordinates sub-agents:
- Task decomposition decisions
- Sub-agent assignments
- Result synthesis process
- Confidence scoring rationale

### Custom Analysis Combinations
Mix and match analysis types:
```bash
/or-research "Competitor analysis" --facts --trends --summary
/or-research "Product reviews" --sentiment --facts
/or-research "Research paper" --credibility --summary --facts
```

## See Also

- `/or-search` - Quick search only (no sub-agents)
- `/or-scrape` - Scrape specific URLs (no sub-agents)
- `/or-analyze` - Analyze provided content (no sub-agents)
- Skill: `open-researcher-orchestrator` - Orchestrator reference
