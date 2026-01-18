#!/usr/bin/env node

/**
 * Readability Extract - Firefox Reader View for Claude Code
 *
 * Extract clean article content from web pages using Mozilla's Readability library.
 * Supports URLs, HTML files, and stdin input. Outputs clean HTML or text.
 */

const fs = require('fs');
const path = require('path');
const { JSDOM } = require('jsdom');
const { Readability } = require('@mozilla/readability');
const createDOMPurify = require('dompurify');

const VERSION = '2.0.0';

// Parse command line arguments
function parseArgs(args) {
  const result = {
    source: null,
    output: null,
    format: 'html',
    base: null,
    help: false,
    version: false,
    quiet: false
  };

  for (let i = 0; i < args.length; i++) {
    const arg = args[i];

    switch (arg) {
      case '-h':
      case '--help':
        result.help = true;
        break;
      case '-v':
      case '--version':
        result.version = true;
        break;
      case '-o':
      case '--output':
        result.output = args[++i];
        break;
      case '-f':
      case '--format':
        result.format = args[++i];
        break;
      case '-b':
      case '--base':
        result.base = args[++i];
        break;
      case '-q':
      case '--quiet':
        result.quiet = true;
        break;
      case '-u':
      case '--url':
        result.base = args[++i];
        break;
      default:
        if (arg.startsWith('-')) {
          console.error(`Unknown option: ${arg}`);
          process.exit(1);
        }
        if (result.source) {
          console.error(`Multiple sources specified: ${result.source} and ${arg}`);
          process.exit(1);
        }
        result.source = arg;
    }
  }

  // Validate format
  if (!['html', 'text', 'json'].includes(result.format)) {
    console.error(`Invalid format: ${result.format}. Must be html, text, or json.`);
    process.exit(1);
  }

  return result;
}

// Print usage
function printUsage() {
  console.log(`
Article Extractor v${VERSION} - Firefox Reader View for Claude Code

USAGE:
  article [SOURCE] [OPTIONS]

SOURCE:
  URL          HTTP/HTTPS URL to fetch
  file.html    Local HTML file
  -            Read from stdin

OPTIONS:
  -f, --format <fmt>   Output format: html (default), text, json
  -o, --output <file>  Write to file instead of stdout
  -b, --base <url>     Base URL for relative links (stdin/file input)
  -u, --url <url>      Alias for --base
  -q, --quiet          Suppress error messages
  -h, --help           Show this help
  -v, --version        Show version

EXAMPLES:
  # Extract from URL
  article https://example.com/article

  # Extract from file
  article article.html

  # Extract from stdin
  cat article.html | article -

  # Output as plain text
  article https://example.com -f text

  # Output as JSON
  article https://example.com -f json

  # Save to file
  article https://example.com -o clean.html

EXIT CODES:
  0    Success
  1    Error (invalid input, parse failure, etc.)

For more information: https://github.com/mozilla/readability
`);
}

// Print version
function printVersion() {
  console.log(`readability-extract v${VERSION}`);
  console.log(`Using @mozilla/readability v${require('@mozilla/readability/package.json').version}`);
}

// Fetch URL
async function fetchURL(url) {
  try {
    const response = await fetch(url);
    if (!response.ok) {
      throw new Error(`HTTP ${response.status}: ${response.statusText}`);
    }
    return await response.text();
  } catch (error) {
    throw new Error(`Failed to fetch URL: ${error.message}`);
  }
}

// Parse HTML and extract article
function extractArticle(html, url) {
  const dom = new JSDOM(html, { url });
  const document = dom.window.document;
  const DOMPurify = createDOMPurify(dom.window);

  // Check if probably readerable
  const reader = new Readability(document);
  const article = reader.parse();

  if (!article) {
    return null;
  }

  // Sanitize HTML content
  article.content = DOMPurify.sanitize(article.content);

  return article;
}

// Format article as HTML
function formatHTML(article) {
  let html = `<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>${escapeHTML(article.title)}</title>
  <style>
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      line-height: 1.6;
      max-width: 40em;
      margin: 2em auto;
      padding: 0 1em;
      color: #333;
    }
    h1 {
      font-size: 2em;
      margin-bottom: 0.5em;
    }
    .meta {
      color: #666;
      font-style: italic;
      margin-bottom: 1em;
    }
    hr {
      border: none;
      border-top: 1px solid #eee;
      margin: 2em 0;
    }
    img {
      max-width: 100%;
      height: auto;
    }
  </style>
</head>
<body>
  <h1>${escapeHTML(article.title)}</h1>
`;

  if (article.byline) {
    html += `  <p class="meta">${escapeHTML(article.byline)}</p>\n`;
  }

  html += `  <hr>\n`;
  html += `  <div>\n`;
  html += article.content;
  html += `\n  </div>\n`;
  html += `</body>\n</html>\n`;

  return html;
}

// Format article as plain text
function formatText(article) {
  const dom = new JSDOM(`<!DOCTYPE html><html><body>${article.content}</body></html>`);
  const document = dom.window.document;

  let text = `${article.title}\n`;
  text += `${'='.repeat(article.title.length)}\n\n`;

  if (article.byline) {
    text += `By: ${article.byline}\n\n`;
  }

  if (article.excerpt) {
    text += `${article.excerpt}\n\n`;
    text += `${'-'.repeat(40)}\n\n`;
  }

  // Get text content, preserving some structure
  text += document.body.textContent;

  return text;
}

// Format article as JSON
function formatJSON(article) {
  return JSON.stringify({
    title: article.title,
    byline: article.byline,
    excerpt: article.excerpt,
    content: article.content,
    textContent: article.textContent,
    length: article.length,
    dir: article.dir,
    siteName: article.siteName,
    publishedTime: article.publishedTime
  }, null, 2);
}

// Escape HTML
function escapeHTML(str) {
  if (!str) return '';
  return str.replace(/[&<>"']/g, m => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#039;'
  }[m]));
}

// Main function
async function main() {
  const args = parseArgs(process.argv.slice(2));

  if (args.help) {
    printUsage();
    process.exit(0);
  }

  if (args.version) {
    printVersion();
    process.exit(0);
  }

  // Determine input source
  let source = args.source;
  let sourceType = null; // 'url', 'file', 'stdin'

  if (!source) {
    if (process.stdin.isTTY) {
      console.error('No input source specified');
      printUsage();
      process.exit(1);
    }
    source = '-';
  }

  if (source === '-') {
    sourceType = 'stdin';
  } else if (source.startsWith('http://') || source.startsWith('https://')) {
    sourceType = 'url';
  } else {
    sourceType = 'file';
  }

  // Determine base URL
  let baseURL = args.base;
  if (sourceType === 'url') {
    baseURL = baseURL || source;
  }

  // Read input
  let html;
  try {
    if (sourceType === 'url') {
      if (!args.quiet) console.error(`Fetching: ${source}`);
      html = await fetchURL(source);
    } else if (sourceType === 'file') {
      if (!args.quiet) console.error(`Reading: ${source}`);
      html = fs.readFileSync(source, 'utf8');
    } else {
      if (!args.quiet) console.error('Reading from stdin...');
      html = await new Promise((resolve, reject) => {
        let data = '';
        process.stdin.on('data', chunk => data += chunk);
        process.stdin.on('end', () => resolve(data));
        process.stdin.on('error', reject);
      });
    }
  } catch (error) {
    console.error(`Error reading input: ${error.message}`);
    process.exit(1);
  }

  // Extract article
  if (!args.quiet) console.error('Extracting article...');
  const article = extractArticle(html, baseURL);

  if (!article) {
    console.error('Failed to extract article content');
    console.error('The page may not have recognizable article content');
    process.exit(1);
  }

  // Format output
  let output;
  switch (args.format) {
    case 'html':
      output = formatHTML(article);
      break;
    case 'text':
      output = formatText(article);
      break;
    case 'json':
      output = formatJSON(article);
      break;
  }

  // Write output
  if (args.output) {
    fs.writeFileSync(args.output, output, 'utf8');
    if (!args.quiet) console.error(`Written to: ${args.output}`);
  } else {
    console.log(output);
  }

  if (!args.quiet) console.error('Done!');
}

// Run main
main().catch(error => {
  console.error(`Error: ${error.message}`);
  process.exit(1);
});
