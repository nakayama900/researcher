---
description: Analyze content with AI-powered sentiment, facts, trends, or credibility analysis
---

# Open Researcher: Analyze Content

Perform AI-powered content analysis to extract insights and patterns.

## Usage

```
/or-analyze <content> --type:<analysis_type>
```

## Examples

```bash
# Sentiment analysis
/or-analyze "The product launched successfully with great adoption" --type:sentiment

# Extract key facts (pass scraped content)
/or-analyze <scraped_web_content> --type:key_facts

# Trend analysis
/or-analyze <industry_report> --type:trends

# Generate summary
/or-analyze <long_article> --type:summary

# Credibility check
/or-analyze <news_article> --type:credibility
```

## Analysis Types

- `--type:sentiment` - Analyze emotional tone (Positive/Negative/Neutral)
- `--type:key_facts` - Extract statistics, metrics, and data points
- `--type:trends` - Identify growth, innovation, and adoption patterns
- `--type:summary` - Generate executive summary
- `--type:credibility` - Assess source quality and trustworthiness

## What This Does

1. Parses and processes input content
2. Applies pattern matching for the analysis type
3. Extracts relevant information and insights
4. Scores and ranks findings
5. Generates actionable recommendations

## Output

Structured analysis including:
- Analysis results specific to type
- Supporting evidence from content
- Confidence scores
- Contextual notes
- Recommendations

## See Also

- `/or-search` - For finding content to analyze
- `/or-scrape` - For scraping content from URLs
- `/or-research` - For full research workflow with analysis
