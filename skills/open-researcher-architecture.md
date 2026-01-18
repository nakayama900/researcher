# Open Researcher Architecture Reference

Technical reference for understanding Open Researcher's sub-agent orchestration architecture and integration patterns.

## Overview

Open Researcher is a **multi-agent research system** that uses:
- **Research Orchestrator** - Parent agent for task decomposition and coordination
- **Specialized Sub-Agents** - Search, Scrape, and Analysis agents
- **MCP Tools** - web-search-prime, web-reader for data collection
- **Parallel Execution** - Concurrent sub-agent execution for efficiency

## Core Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         User Query                              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                    Research Orchestrator                         │
│  (Parent Agent - open-researcher-orchestrator.md)               │
│                                                                 │
│  1. Analyzes query intent                                       │
│  2. Decomposes task into sub-tasks                              │
│  3. Plans parallel execution strategy                           │
│  4. Launches sub-agents via Task tool                           │
│  5. Collects and synthesizes results                            │
└──────────────────────────┬──────────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│   Search     │   │   Scrape     │   │  Analyze     │
│  Sub-Agent   │   │  Sub-Agent   │   │  Sub-Agent   │
│              │   │              │   │              │
│ Tools:       │   │ Tools:       │   │ Tools:       │
│ • webSearch  │   │ • webReader  │   │ • None       │
│   Prime      │   │              │   │   (AI)       │
└──────┬───────┘   └──────┬───────┘   └──────┬───────┘
       │                  │                  │
       └──────────────────┼──────────────────┘
                          │
                          ▼
                ┌─────────────────┐
                │  MCP Servers    │
                │                 │
                │ • web-search-   │
                │   prime         │
                │ • web-reader    │
                └─────────────────┘
                          │
                          ▼
                ┌─────────────────┐
                │   Orchestrator  │
                │   Synthesis     │
                │                 │
                │ • Combine       │
                │ • Cross-ref     │
                │ • Report        │
                └─────────────────┘
```

## Agent Specifications

### 1. Research Orchestrator (Parent Agent)

**Skill File**: `open-researcher-orchestrator.md`

**Responsibilities**:
- Query analysis and intent detection
- Task decomposition into independent sub-tasks
- Sub-agent orchestration via Task tool
- Result collection and synthesis
- Report generation

**Tools Used**:
- `Task` - Launch sub-agents
- `TaskOutput` - Collect sub-agent results

**Key Capabilities**:
- Parallel sub-agent execution
- Research strategy planning
- Multi-source synthesis
- Confidence scoring

### 2. Search Sub-Agent

**Skill File**: `open-researcher-search-agent.md`

**Responsibilities**:
- Execute web searches using MCP tools
- Apply smart filtering (time, domain, intent)
- Extract metadata (dates, sources, descriptions)
- Return structured results

**Tools Used**:
```javascript
mcp__web-search-prime__webSearchPrime({
  search_query: string,
  search_domain_filter: string (optional),
  search_recency_filter: string (optional),
  content_size: string (medium/high),
  location: string (cn/us)
})
```

**Output**:
- Structured search results with metadata
- Relevance scoring
- Date extraction
- URL recommendations for scraping

### 3. Scrape Sub-Agent

**Skill File**: `open-researcher-scrape-agent.md`

**Responsibilities**:
- Extract full content from URLs
- Capture metadata and images
- Process multiple URLs in parallel
- Return structured data

**Tools Used**:
```javascript
mcp__web-reader__webReader({
  url: string,
  timeout: number (default: 20),
  no_cache: boolean (default: false),
  return_format: string (markdown/text),
  retain_images: boolean (default: true),
  with_images_summary: boolean,
  with_links_summary: boolean
})
```

**Output**:
- Full markdown content
- Metadata (title, description)
- Image and link summaries
- Content quality assessment

### 4. Analyze Sub-Agent

**Skill File**: `open-researcher-analyze-agent.md`

**Responsibilities**:
- Extract key facts and statistics
- Identify trends and patterns
- Assess sentiment and credibility
- Generate summaries

**Tools Used**:
- None (AI-based analysis)

**Analysis Types**:
1. **Key Facts**: Statistics, metrics, entities
2. **Trends**: Growth, innovation, adoption patterns
3. **Sentiment**: Emotional tone analysis
4. **Credibility**: Source quality assessment
5. **Summary**: Executive summary generation

## Task Orchestration Pattern

### Phase 1: Task Decomposition

```javascript
// Orchestrator analyzes query
const query = "RAG best practices 2025";

const taskDecomposition = {
  intent: "technology_research",
  timeSensitive: true,  // "2025"
  subTasks: [
    {
      type: "search",
      agent: "search-sub-agent",
      prompt: "Search for RAG best practices with time filter: past year",
      priority: "high"
    },
    {
      type: "scrape",
      agent: "scrape-sub-agent",
      dependencies: ["search"],  // Wait for search results
      prompt: "Scrape top 5 URLs from search results",
      priority: "high"
    },
    {
      type: "analyze",
      agent: "analyze-sub-agent",
      dependencies: ["scrape"],  // Wait for scraped content
      prompt: "Analyze for key facts, trends, and summary",
      analysisTypes: ["facts", "trends", "summary"],
      priority: "high"
    }
  ]
};
```

### Phase 2: Parallel Execution

```javascript
// Orchestrator launches sub-agents in parallel
// CRITICAL: All Task calls in SINGLE message for true parallelism

[
  Task({
    subagent_type: "general-purpose",
    model: "sonnet",
    prompt: "<search-agent-prompt>",
    run_in_background: true
  }),
  Task({
    subagent_type: "general-purpose",
    model: "sonnet",
    prompt: "<scrape-agent-prompt>",
    run_in_background: true
  }),
  Task({
    subagent_type: "general-purpose",
    model: "sonnet",
    prompt: "<analyze-agent-prompt>",
    run_in_background: true
  })
]

// Returns task_ids for background execution
```

### Phase 3: Result Collection

```javascript
// Orchestrator collects results
const results = [];

for (const task_id of task_ids) {
  const result = TaskOutput({
    task_id: task_id,
    block: true,
    timeout: 300000  // 5 minutes
  });
  results.push(result);
}

// Synthesize into report
```

## Research Strategies by Intent

### Technology Research

```
Query: "Compare LangChain vs LlamaIndex"

Decomposition:
1. Search: Documentation, comparisons, benchmarks
2. Scrape: Official docs, technical blogs
3. Analyze: Key facts (features, performance), Summary

Execution: Parallel (1 → 2,3 → synthesis)
Time: 1-2 minutes
```

### Market Intelligence

```
Query: "AI agent market size 2025"

Decomposition:
1. Search: Market reports (time-filtered: oneMonth)
2. Scrape: Reports, announcements
3. Analyze: Trends, Key facts

Execution: Parallel
Time: 1-2 minutes
```

### Documentation Deep-Dive

```
Query: "site:docs.anthropic.com Claude API"

Decomposition:
1. Search: Site-specific search
2. Scrape: Documentation pages (with link following)
3. Analyze: Summary, Key facts

Execution: Parallel (2 uses link following)
Time: 2-3 minutes
```

### News Verification

```
Query: "Breaking AI news"

Decomposition:
1. Search: Recent news (time-filtered: oneDay)
2. Scrape: News articles
3. Analyze: Credibility, Sentiment

Execution: Parallel
Time: 1-2 minutes
```

## Performance Characteristics

### Execution Time Comparison

| Approach | Sub-Agents | Parallel | Sequential |
|----------|-----------|----------|------------|
| Quick Search | 1 | 30s | 30s |
| Standard Research | 3 | 2-3 min | 6-9 min |
| Deep Research | 5+ | 5-10 min | 25-50 min |

### Efficiency Gains

```
Parallel Execution Formula:
Total Time = Max(Sub-Agent Times) + Overhead

Example:
- Search Agent: 30s
- Scrape Agent: 60s
- Analyze Agent: 45s
- Overhead: 10s

Parallel Total = Max(30, 60, 45) + 10 = 70s
Sequential Total = 30 + 60 + 45 = 135s

Efficiency Gain: 135s / 70s = 1.9x faster
```

### Resource Optimization

| Model | Use Case | Token Cost |
|-------|----------|------------|
| haiku | Quick searches | Low |
| sonnet | Standard research | Medium |
| opus | Complex synthesis | High |

**Best Practice**: Use haiku for simple sub-tasks to save tokens.

## MCP Tool Reference

### web-search-prime

**Server**: `mcp__web-search-prime`

**Tool**: `webSearchPrime`

**Parameters**:
```javascript
{
  search_query: string (required),
  search_domain_filter: string (optional),
  search_recency_filter: string (optional),
  content_size: string (medium/high),
  location: string (cn/us)
}
```

**Recency Filters**:
- `oneDay` - Past 24 hours
- `oneWeek` - Past 7 days
- `oneMonth` - Past 30 days
- `oneYear` - Past 365 days
- `noLimit` - No time filter

### web-reader

**Server**: `mcp__web-reader`

**Tool**: `webReader`

**Parameters**:
```javascript
{
  url: string (required),
  timeout: number (default: 20),
  no_cache: boolean (default: false),
  return_format: string (markdown/text),
  retain_images: boolean (default: true),
  with_images_summary: boolean,
  with_links_summary: boolean
}
```

## Integration Patterns

### Pattern 1: External Research

```
User Query → Orchestrator → Parallel Sub-Agents → Synthesis → Report
```

**Use case**: Research external technologies, market analysis

### Pattern 2: Code + Context

```
code-explorer (internal) → Orchestrator (external) → general-purpose (implementation)
```

**Use case**: Understanding internal code + external context

### Pattern 3: Verification

```
Orchestrator → Search/Scrape → Analyze (credibility) → Decision
```

**Use case**: Fact-checking, source verification

## Error Handling

### Sub-Agent Timeout

```javascript
try {
  const result = TaskOutput({
    task_id: task_id,
    block: true,
    timeout: 300000
  });
} catch (timeout) {
  // Note timeout in report
  // Continue with other sub-agent results
  // Suggest retry or alternative approach
}
```

### MCP Tool Failure

```javascript
try {
  const searchResults = mcp__web-search-prime__webSearchPrime({...});
} catch (error) {
  // Fall back to standard web search
  // Note reduced capability
  // Suggest manual verification
}
```

### Partial Results

```javascript
// If some sub-agents fail
const successfulResults = results.filter(r => r.status === 'success');

if (successfulResults.length > 0) {
  // Synthesize partial results
  // Note missing information
  // Suggest follow-up tasks
}
```

## Best Practices

### 1. Always Launch in Parallel

```markdown
❌ BAD: Sequential Task calls
Task 1 → Wait → Task 2 → Wait → Task 3

✅ GOOD: Parallel Task calls
[Task 1, Task 2, Task 3] in single message
```

### 2. Use Appropriate Models

```markdown
- haiku: Simple searches, quick scraping
- sonnet: Standard research tasks
- opus: Complex synthesis, critical analysis
```

### 3. Provide Clear Prompts

```markdown
❌ BAD: "Search for AI"
✅ GOOD: "Search for 'Claude Opus 4 vs GPT-4 benchmark comparison 2025'
         using mcp__web-search-prime__webSearchPrime
         with search_recency_filter: oneMonth"
```

### 4. Handle Failures Gracefully

```markdown
If sub-agent fails:
1. Document failure
2. Continue with other results
3. Suggest alternatives
4. Don't fail entire workflow
```

### 5. Optimize for Query Intent

```markdown
Time-sensitive → Use search_recency_filter
Documentation → Use search_domain_filter
Comparison → Search for comparative terms
Research → Prioritize official/academic sources
```

## Architecture Evolution

### V1 (Original Open Researcher)
```
Single Agent (Claude Opus 4) → Tools → Firecrawl → Report
```

### V2 (Sub-Agent Orchestration - Current)
```
Orchestrator → Parallel Sub-Agents → MCP Tools → Synthesis → Report
```

### V3 (Future - Hierarchical Agents)
```
Orchestrator → Domain Orchestrators → Specialized Agents → Tools → Synthesis
```

## Comparison with Single-Agent Approach

| Aspect | Single-Agent | Sub-Agent |
|--------|-------------|-----------|
| Execution | Sequential | Parallel |
| Time | 5-10 min | 1-3 min |
| Efficiency | Low | High (2-3x) |
| Scalability | Limited | High |
| Fault tolerance | All-or-nothing | Graceful degradation |
| Coordination | N/A | Orchestrator overhead |
| Complexity | Simple | Moderate |

## Implementation Notes

### Task Tool Requirements

- **run_in_background**: Always `true` for parallel execution
- **model**: Choose based on task complexity
- **prompt**: Clear instructions with skill reference
- **timeout**: Adjust based on expected execution time

### Result Synthesis

1. **Collect** all sub-agent results
2. **Validate** result quality and completeness
3. **Cross-reference** findings across agents
4. **Identify** consensus and conflicts
5. **Generate** unified report with confidence scores

### Confidence Scoring

```markdown
High Confidence:
- Multiple sub-agents agree
- Official sources cited
- Data quality high

Medium Confidence:
- Some agreement
- Mixed source quality
- Partial data

Low Confidence:
- Conflicting information
- Unknown sources
- Insufficient data
```

## Limitations

- **MCP Tool Availability**: Requires web-search-prime and web-reader servers
- **Parallelism Limits**: Practical limit of 5-10 concurrent sub-agents
- **Token Costs**: Multiple sub-agents increase token usage
- **Coordination Overhead**: Orchestrator adds ~10-20 seconds
- **Result Consistency**: Different sub-agents may have varying quality

## Troubleshooting

### Sub-Agent Not Responding

**Symptoms**: TaskOutput timeout

**Solutions**:
1. Increase timeout limit
2. Check sub-agent prompt complexity
3. Use simpler model (haiku vs sonnet)
4. Break into smaller tasks

### MCP Tool Errors

**Symptoms**: Tool call failures

**Solutions**:
1. Verify MCP server is running
2. Check tool parameters
3. Fall back to standard tools
4. Note limitation in report

### Poor Result Quality

**Symptoms**: Inconsistent or low-quality results

**Solutions**:
1. Improve sub-agent prompts
2. Add context and examples
3. Use appropriate model
4. Validate results before synthesis

## Future Enhancements

Potential improvements:
- [ ] Hierarchical sub-orchestrators for complex research
- [ ] Dynamic sub-agent spawning based on task complexity
- [ ] Result caching for repeated queries
- [ ] Confidence-weighted synthesis
- [ ] Automatic follow-up task generation
- [ ] Multi-modal analysis (images, videos)
- [ ] Real-time progress updates
- [ ] Collaborative filtering for result ranking
