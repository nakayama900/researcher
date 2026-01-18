# Node.js Binary Packaging Tools Research - 2025

## Overview

This document provides a comprehensive comparison of Node.js binary packaging tools for creating standalone executables, with specific recommendations for the readability-tool project.

## Tools Compared

### 1. pkg (vercel/pkg) - Most Popular & Active

**Description**: Package your Node.js project into an executable using the Node.js runtime.

**How it Works**:
- Bundles Node.js runtime with application code
- Packages dependencies into the binary
- Compiles to native executables for target platforms
- Uses a patched version of Node.js for compatibility

**Pros**:
- ✅ Most popular and widely adopted
- ✅ Good balance of features and reliability
- ✅ Cross-platform compilation support
- ✅ Well-documented with extensive community support
- ✅ Binary sizes ~40MB for simple applications
- ✅ Actively maintained (though now community-maintained rather than by Vercel)

**Cons**:
- ❌ Limited to specific Node.js versions
- ❌ Some issues with native modules
- ❌ No longer officially maintained by Vercel (community-driven)
- ❌ Can have compatibility issues with newer Node.js features

**Platform Support**: ✅ Full support for macOS, Linux, and Windows

**Active Maintenance Status**: ⚠️ **Community-maintained** - Active community support, but not officially maintained by Vercel

**Best Use Cases**:
- General purpose Node.js applications
- Projects needing reliable cross-platform distribution
- Applications that don't require specific Node.js versions

### 2. nexe - Mature Technology

**Description**: Creates a single executable out of your Node.js applications.

**How it Works**:
- Uses SquashFS for file storage (different approach than pkg)
- Bundles the entire Node.js environment
- Allows custom Node.js version bundling
- More flexible runtime version selection

**Pros**:
- ✅ Mature technology (been around for years)
- ✅ Supports custom Node.js versions
- ✅ Better native module support
- ✅ Can produce smaller binaries than pkg in some cases (less than half size)
- ✅ Cross-compilation capabilities

**Cons**:
- ❌ Fewer pre-compiled Node.js versions available
- ❌ Slower compilation times
- ❌ No official TypeScript support
- ❌ Less active development than pkg
- ❌ More complex to set up

**Platform Support**: ✅ Full support for macOS, Linux, and Windows

**Active Maintenance Status**: ⚠️ **Stable** - Mature and reliable, but less active development

**Best Use Cases**:
- Applications requiring specific Node.js runtime versions
- Projects needing native module support
- Applications where binary size is critical

### 3. node-packer - Alternative Option

**Description**: Creates self-extracting archives for Node.js applications.

**How it Works**:
- Produces self-extracting executable archives
- Unpacks files to temporary directory at runtime
- Different approach than traditional bundlers

**Pros**:
- ✅ Historically produced smaller binaries
- ✅ Faster compilation than nexe
- ✅ Self-extracting nature makes debugging easier

**Cons**:
- ❌ Less popular and mainstream
- ❌ Limited recent development activity (last active around 2020)
- ❌ Smaller community support
- ❌ Runtime overhead from extraction process

**Platform Support**: ✅ Full support for macOS, Linux, and Windows

**Active Maintenance Status**: ⚠️ **Limited** - Little recent activity, not recommended for new projects

**Best Use Cases**:
- Projects where self-extracting archives are preferred
- Applications needing easier debugging capabilities
- Legacy projects already using this tool

### 4. box-node - Less Common

**Description**: Limited information available in current (2025) research.

**Status**: ❌ **Not Recommended** - Appears to be less prominent with limited adoption and documentation.

**Platform Support**: Limited information available

**Active Maintenance Status**: ❌ **Unknown** - Little information about current maintenance status

## Binary Size Comparison

Based on 2025 research:

| Tool | Typical Binary Size | Notes |
|------|-------------------|-------|
| pkg | ~40MB | Good balance for most applications |
| nexe | <20MB (can be less than half of pkg) | Best for size-sensitive applications |
| Bun | ~90-100MB | Includes full runtime, larger but faster |
| Deno | ~135MB | Largest but most modern feature set |

## Platform Support Matrix

| Tool | macOS | Linux | Windows | Notes |
|------|-------|-------|---------|-------|
| pkg | ✅ | ✅ | ✅ | Full cross-platform support |
| nexe | ✅ | ✅ | ✅ | Full cross-platform support |
| node-packer | ✅ | ✅ | ✅ | Full cross-platform support |
| box-node | ? | ? | ? | Limited information |

## Recommendations for readability-tool

### Project Analysis

The readability-tool is a command-line application that:
- Uses Node.js 18+ (likely based on dependencies)
- Has moderate dependencies: @google/generative-ai, @mozilla/readability, dompurify, jsdom
- Is a CLI tool for web content extraction
- Targets cross-platform distribution

### Best Fit Recommendation: **pkg**

**Why pkg is the best choice:**

1. **Popularity & Reliability**: Most widely adopted tool with extensive testing
2. **Good Balance**: Features vs. complexity ratio is optimal
3. **Community Support**: Large community ensures quick help if issues arise
4. **Maintenance**: Still actively maintained despite being community-driven
5. **Dependencies**: Good handling of npm packages and jsdom

**Tradeoffs:**
- Binary size will be larger than nexe (~40-50MB expected)
- Some Node.js version limitations
- Potential compatibility issues with newer Node.js features

### Alternative Recommendation: **nexe**

If binary size is a critical concern:
- Could potentially reduce binary size by 50%+
- Better for distribution over slower networks
- More complex setup and maintenance

### Should we provide binaries?

**YES** - Providing pre-built binaries is highly recommended for this project because:

1. **User Experience**: Eliminates Node.js installation requirement
2. **Accessibility**: Makes the tool usable for non-developers
3. **Distribution**: Single file is easier to distribute than npm package
4. **Consistency**: Ensures same runtime environment across all users
5. **CLI Tool**: Perfect use case for executable packaging

### Build Configuration Suggestions

#### Package.json modifications:

```json
{
  "name": "readability-extract",
  "version": "1.0.0",
  "bin": {
    "readability-extract": "./index.js"
  },
  "scripts": {
    "build:pkg": "pkg . -t node18-linux-x64,node18-macos-x64,node18-win-x64 -o dist/",
    "build": "npm run build:pkg",
    "build:all": "npm run build:pkg"
  },
  "pkg": {
    "targets": [
      "node18-linux-x64",
      "node18-macos-x64",
      "node18-win-x64"
    ],
    "output": "dist/readability-extract",
    "assets": ["README.md"]
  }
}
```

#### Build script (build.js):

```javascript
// build.js
const { execSync } = require('child_process');
const fs = require('fs');
const path = require('path');

// Ensure dist directory exists
const distDir = path.join(__dirname, 'dist');
if (!fs.existsSync(distDir)) {
  fs.mkdirSync(distDir);
}

// Build for all platforms
const platforms = [
  'node18-linux-x64',
  'node18-macos-x64',
  'node18-win-x64'
];

platforms.forEach(target => {
  try {
    const output = `dist/readability-extract-${target.split('-')[2]}`;
    execSync(`pkg . -t ${target} -o ${output}`, {
      stdio: 'inherit',
      cwd: __dirname
    });
    console.log(`✅ Built for ${target}: ${output}`);
  } catch (error) {
    console.error(`❌ Failed to build for ${target}:`, error.message);
  }
});
```

#### CI/CD Integration (GitHub Actions example):

```yaml
name: Build Binaries

on:
  push:
    tags:
      - 'v*'

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      matrix:
        os: [ubuntu-latest, macos-latest, windows-latest]
        node-version: [18]

    steps:
    - uses: actions/checkout@v3

    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: ${{ matrix.node-version }}
        cache: 'npm'

    - name: Install dependencies
      run: npm ci

    - name: Build binary
      run: npm run build
      if: matrix.os == 'ubuntu-latest'

    - name: Build binary
      run: npm run build
      if: matrix.os == 'macos-latest'

    - name: Build binary
      run: npm run build
      if: matrix.os == 'windows-latest'

    - name: Upload binaries
      uses: actions/upload-artifact@v3
      with:
        name: readability-extract-${{ matrix.os }}
        path: dist/
```

### Additional Considerations

1. **Native Modules**: Check if any dependencies are native modules that might require special handling
2. **Entry Point**: Ensure the entry point in package.json is correctly set
3. **Assets**: Include any additional files needed (README, templates, etc.)
4. **Version Management**: Track Node.js version compatibility
5. **Testing**: Test binaries on target platforms before distribution

## Summary

For the readability-tool project, **pkg** is the recommended binary packaging tool due to its reliability, community support, and good balance of features and performance. While nexe offers smaller binaries, the complexity and maintenance overhead make it less suitable for this project.

Providing pre-built binaries is highly recommended to improve user experience and distribution. The suggested build configuration will create executables for all three major platforms with minimal setup complexity.