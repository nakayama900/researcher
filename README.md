# Researcher Tools & Skills

AI-powered research toolkit for Claude Code including article extraction, URL prefetching, multi-agent research, and artifact management.

## Projects

### 1. Article Extractor (readability-tool)
Firefox Readability based article extraction CLI - `article` command.

### 2. URL Prefetch System
Automatic URL content fetching for ask-gemini skill with AAM caching.

### 3. Open Researcher
Multi-agent research system with parallel sub-agent orchestration.

### 4. AAM (Agent Artifacts Manager)
Project-based storage for AI agents (artifacts, todos, cache).

## Quick Start

```bash
# Install Article Extractor
cd readability-tool && npm install -g .

# Install AAM
cd aam && ./install.sh

# Use article extractor
article https://example.com/article

# URL prefetch works automatically with ask-gemini
```

## Open Researcher (Details Below)

- **Research Orchestrator** - Parent agent for task decomposition and coordination
- **Specialized Sub-Agents** - Search, Scrape, and Analysis agents running in parallel
- **MCP Tools** - web-search-prime, web-reader for data collection
- **Parallel Execution** - 2-3x faster than sequential approaches

## What's Different from Standard Skills

### Standard Research/Explorer vs. Open Researcher (Sub-Agent)

| Feature | Standard Skills | Open Researcher |
|---------|----------------|-----------------|
| **Architecture** | Single agent | Multi-agent orchestration |
| **Execution** | Sequential | Parallel (2-3x faster) |
| **Data Source** | Codebase, static docs | Live web (MCP tools) |
| **Coordination** | Manual | Automatic (Orchestrator) |
| **Screenshots** | No | Yes (via web-reader) |
| **AI Analysis** | Basic | Advanced (5 types) |
| **Fault Tolerance** | All-or-nothing | Graceful degradation |

### Key Advantages

1. **Parallel Execution**: Multiple sub-agents run simultaneously (2-3x faster)
2. **Smart Orchestration**: Automatic task decomposition and coordination
3. **Live Web Data**: MCP tools for real-time content access
4. **Specialized Agents**: Each agent optimized for specific tasks
5. **Multi-Analysis**: Sentiment, facts, trends, summary, credibility

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         User Query                              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                    Research Orchestrator                         │
│  • Analyzes query intent                                        │
│  • Decomposes into sub-tasks                                     │
│  • Launches sub-agents in parallel                               │
│  • Synthesizes results                                          │
└──────────────────────────┬──────────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│   Search     │   │   Scrape     │   │  Analyze     │
│  Sub-Agent   │   │  Sub-Agent   │   │  Sub-Agent   │
│              │   │              │   │              │
│ • webSearch  │   │ • webReader  │   │ • AI         │
│   Prime      │   │              │   │   Analysis   │
└──────┬───────┘   └──────┬───────┘   └──────┬───────┘
       │                  │                  │
       └──────────────────┼──────────────────┘
                          │
                          ▼
                ┌─────────────────┐
                │  Orchestrator   │
                │  Synthesis      │
                └─────────────────┘
```

## Installation

### Quick Install

```bash
./install.sh
```

This copies all skills and commands to `~/.claude/`.

### Uninstall

```bash
./uninstall.sh
```

## Quick Start

### Main Command

```bash
# Full research with parallel sub-agents
/or-research "RAG best practices 2025" --all
```

This command:
1. Decomposes your query into sub-tasks
2. Launches Search, Scrape, and Analyze sub-agents **in parallel**
3. Synthesizes results into a comprehensive report

### Analysis Types

```bash
--facts       # Extract key facts, statistics, metrics
--trends      # Identify growth, innovation, adoption patterns
--sentiment   # Analyze emotional tone
--credibility # Assess source quality
--summary     # Generate executive summary
--all         # Run all analysis types
```

## Project Structure

```
researcher/
├── open-researcher/          # Original Next.js application
│   ├── app/
│   ├── lib/
│   └── components/
├── skills/                   # Claude Code skill files
│   ├── open-researcher-orchestrator.md    # Parent agent
│   ├── open-researcher-search-agent.md    # Search sub-agent
│   ├── open-researcher-scrape-agent.md    # Scrape sub-agent
│   ├── open-researcher-analyze-agent.md   # Analysis sub-agent
│   └── open-researcher-architecture.md    # Technical reference
├── commands/                 # Claude Code command files
│   ├── or-search.md          # Quick search
│   ├── or-scrape.md          # Scrape URLs
│   ├── or-analyze.md         # Analyze content
│   └── or-research.md        # Full research (sub-agents)
├── install.sh                # Installation script
├── uninstall.sh              # Uninstallation script
└── README.md                 # This file
```

## Skills Reference

### 1. open-researcher-orchestrator
**Parent Agent** - Research orchestration and coordination.

**Responsibilities**:
- Task decomposition and planning
- Sub-agent launch via Task tool
- Result collection and synthesis
- Report generation

**Key Feature**: Parallel sub-agent execution for 2-3x speed improvement

### 2. open-researcher-search-agent
**Sub-Agent** - Web search using MCP tools.

**Tools**:
- `mcp__web-search-prime__webSearchPrime`

**Features**:
- Smart filtering (time, domain, intent)
- Metadata extraction
- Relevance scoring
- URL recommendations

### 3. open-researcher-scrape-agent
**Sub-Agent** - Content extraction from URLs.

**Tools**:
- `mcp__web-reader__webReader`

**Features**:
- Full markdown content extraction
- Parallel URL processing
- Image and link summaries
- Content quality assessment

### 4. open-researcher-analyze-agent
**Sub-Agent** - AI-powered content analysis.

**Analysis Types**:
- Key Facts (statistics, metrics)
- Trends (growth, innovation)
- Sentiment (emotional tone)
- Credibility (source quality)
- Summary (executive summary)

### 5. open-researcher-architecture
Technical reference for sub-agent orchestration patterns, performance characteristics, and integration.

## Use Cases

### Technology Research
```bash
/or-research "Compare LangChain vs LlamaIndex" --facts --summary

# Sub-agents launched in parallel:
# 1. Search: Documentation, comparisons, benchmarks
# 2. Scrape: Official docs, technical blogs
# 3. Analyze: Key facts and summary

# Time: 1-2 minutes (vs 5-10 minutes sequential)
```

### Market Intelligence
```bash
/or-research "AI agent market 2025" --trends --facts --time:past-month

# Parallel execution:
# - Search (time-filtered)
# - Scrape (reports, announcements)
# - Analyze (trends, facts)

# Time: 1-2 minutes
```

### Documentation Research
```bash
/or-research "site:docs.anthropic.com Claude API" --summary --facts

# Parallel:
# - Site-specific search
# - Documentation scraping
# - Summary and key facts

# Time: 2-3 minutes
```

### News Verification
```bash
/or-research "Breaking AI news" --credibility --sentiment --time:past-day

# Parallel:
# - Recent news search
# - Article scraping
# - Credibility and sentiment analysis

# Time: 1-2 minutes
```

## Performance Comparison

| Approach | Time | Efficiency |
|----------|------|------------|
| Manual research | 30-60 min | Baseline |
| Sequential (single agent) | 5-10 min | 6x faster |
| **Parallel (sub-agents)** | **1-3 min** | **20x faster** |

### Efficiency Calculation

```
Sequential: Search (30s) + Scrape (60s) + Analyze (45s) = 135s
Parallel:   Max(30s, 60s, 45s) + Overhead (10s) = 70s

Efficiency Gain: 135s / 70s = 1.9x faster
```

## Requirements

### MCP Servers

Required MCP servers (must be configured):
- `mcp__web-search-prime` - Web search functionality
- `mcp__web-reader` - Web content extraction

### Model Access

Recommended models:
- **Orchestrator**: Sonnet (balance of speed and capability)
- **Sub-agents**: Haiku (simple tasks) or Sonnet (standard tasks)

### Optional

- **Firecrawl**: For original Open Researcher app (in `open-researcher/` directory)

## Integration with Standard Skills

### Complementary
- **code-explorer**: Use Open Researcher for external context
- **tech-research**: Use Open Researcher for live web data
- **general-purpose**: Use Open Researcher findings for implementation

### Workflow Patterns

**External Research**:
```
User Query → /or-research (parallel sub-agents) → general-purpose (implementation)
```

**Code + Context**:
```
User Query → code-explorer (internal) → /or-research (external) → Plan Agent (architecture)
```

**Verification**:
```
User Query → /or-research (find sources) → /or-analyze (verify credibility) → Decision
```

## Agent Artifacts Manager (AAM) Integration

Open Researcher integrates with **AAM** for persistent storage and cross-session continuity.

### What is AAM?

AAM (Agent Artifacts Manager) is a universal storage system for AI agents that provides:
- **Project-based organization** - Group research by topic
- **Artifact storage** - Save reports, code, diagrams
- **Todo tracking** - Manage follow-up tasks
- **KV cache** - Reuse research results

### Installation

```bash
cd aam
./install.sh
```

### Open Researcher + AAM Workflow

```bash
# 1. Create project for research
/aam-project create "rag-research" --tags "ai,research"

# 2. Perform research (results auto-saved to AAM)
/or-research "RAG best practices 2025" --all

# 3. Results automatically:
#    - Saved as research artifact
#    - Code examples saved as code artifacts
#    - Summary saved as summary artifact
#    - Follow-up todos created
#    - Results cached for reuse

# 4. Next session - resume where you left off
/aam-project switch "rag-research"
/aam-artifact list  # See all saved artifacts
/aam-todo list       # See pending tasks
```

### Benefits

- **Persistence**: Research results survive session restarts
- **Reusability**: Cached results avoid duplicate research
- **Context**: Maintain research context over time
- **Continuity**: Pick up where you left off

### AAM Commands

```bash
# Project management
/aam-project current                    # Show current project
/aam-project switch <project>          # Switch projects
/aam-project list                      # List all projects

# Artifacts
/aam-artifact list                     # List saved research
/aam-artifact get <id>                 # Get specific artifact

# Todos
/aam-todo list                         # Show research tasks
/aam-todo add "Follow up research"     # Add task

# Cache
/aam-cache list                        # Show cached research
/aam-cache get <key>                   # Retrieve cached result
```

### Example: Research Session with AAM

```bash
# Start research project
/aam-project create "llm-benchmark-2025"

# Perform research (auto-saved to AAM)
/or-research "Claude vs GPT-4 benchmarks" --all

# Results saved automatically:
# → research report (artifact)
# → benchmark table (artifact)
# → code examples (artifact)
# → verify with docs (todo)
# → cached for 7 days

# Next session
/aam-project switch "llm-benchmark-2025"
/aam-artifact list --type research  # See what was saved
/aam-todo list                       # See pending tasks

# Reuse cached result
/aam-cache get "research:claude-vs-gpt4"
```

### See Also

- **AAM README**: `aam/README.md` - Full AAM documentation
- **AAM Architecture**: `aam/skills/aam-architecture.md` - Technical details

## Best Practices

### 1. Be Specific with Queries
```bash
❌ BAD: /or-research "AI"
✅ GOOD: /or-research "RAG best practices production 2025"
```

### 2. Use Appropriate Analysis Types
```bash
# Data-heavy research
/or-research "Market size report" --facts --trends

# News verification
/or-research "Breaking news" --credibility --sentiment

# Quick overview
/or-research "Technology overview" --summary
```

### 3. Apply Time Filters
```bash
/or-research "Latest developments" --all --time:past-week
```

### 4. Use Site Filters for Documentation
```bash
/or-research "site:docs.example.com API reference" --summary
```

## Tips

1. **Trust the Orchestrator**: It automatically decomposes tasks optimally
2. **Use --all for comprehensive research**: All analysis types together
3. **Combine analysis types**: Mix and match based on needs
4. **Check confidence scores**: Reports include confidence metrics
5. **Review sub-agent timings**: Understand where time is spent

## Limitations

- **MCP Tool Availability**: Requires web-search-prime and web-reader servers
- **Parallelism Limits**: Practical limit of 5-10 concurrent sub-agents
- **Token Costs**: Multiple sub-agents increase token usage
- **Coordination Overhead**: ~10-20 seconds for orchestration
- **Result Quality**: Varies by sub-agent model choice

## Original Project

Based on [Open Researcher](https://github.com/mendableai/open-researcher) by Mendable AI.

**Note**: This is a sub-agent orchestration rearchitecture. The original Next.js application is in `open-researcher/` for reference.

## License

MIT License

## Contributing

This is a multi-agent skill wrapper. For core functionality issues, refer to the original Open Researcher repository.
