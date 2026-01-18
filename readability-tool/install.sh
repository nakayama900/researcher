#!/bin/bash

# Install script for readability-extract tool
# This script sets up the readability extraction tool for Claude Code commands

set -e

echo "🚀 Starting installation of readability-extract tool..."

# Define variables
PROJECT_DIR="/Users/k22097kk/work/cc-exts/researcher/readability-tool"
COMMANDS_DIR="$HOME/.claude/commands"
COMMAND_FILE="$COMMANDS_DIR/readability-extract.md"
TOOL_NAME="readability-extract"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "Visit https://nodejs.org/ to download and install Node.js."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install npm first."
    exit 1
fi

echo "✅ Node.js and npm are installed"

# Navigate to project directory
cd "$PROJECT_DIR"

# Install npm dependencies
echo "📦 Installing npm dependencies..."
npm install

# Make index.js executable
echo "🔧 Making index.js executable..."
chmod +x index.js

# Create Claude Code commands directory if it doesn't exist
echo "📁 Creating commands directory if it doesn't exist..."
mkdir -p "$COMMANDS_DIR"

# Create Claude Code command file
echo "📝 Creating Claude Code command file..."
cat > "$COMMAND_FILE" << 'EOF'
---
name: readability-extract
description: Extract readable content from web pages using Mozilla's Readability
author: Mozilla contributors
version: 1.0.0

arguments:
  - url:
      type: string
      description: "URL of the web page to extract readable content from"
      required: true
      example: "https://example.com/article"

output:
  type: text
  description: "Readable content extracted from the web page"

install:
  - description: "Install dependencies"
    script: |
      # This command is run automatically by the installer
      echo "Dependencies already installed via install.sh"

run:
  - description: "Extract readable content"
    script: |
      # Check if Node.js is available
      if ! command -v node &> /dev/null; then
        echo "Error: Node.js is not installed. Please install Node.js first."
        exit 1
      fi

      # Run the readability extraction
      node index.js "$url"

notes: |
  This tool uses Mozilla's Readability library to extract clean, readable content from web pages.
  It automatically removes ads, navigation elements, and other non-content components.
EOF

# Verify the command file was created
if [ -f "$COMMAND_FILE" ]; then
    echo "✅ Claude Code command file created successfully"
else
    echo "❌ Failed to create Claude Code command file"
    exit 1
fi

echo ""
echo "🎉 Installation completed successfully!"
echo ""
echo "You can now use the tool with: /readability-extract <url>"
echo ""
echo "Example:"
echo "  /readability-extract https://example.com/article"
echo ""