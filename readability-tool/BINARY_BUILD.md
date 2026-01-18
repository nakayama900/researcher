# バイナリビルドガイド

このガイドでは、articleツールのバイナリビルド方法について説明します。

## 概要

バイナリビルドを行うことで、Node.jsがインストールされていない環境でもツールを実行できます。

### メリット

- ✅ **Node.js不要**: エンドユーザーはNode.jsをインストールする必要がありません
- ✅ **単一ファイル**: 配布が簡単で、依存関係の問題がありません
- ✅ **クロスプラットフォーム**: macOS、Linux、Windows向けにビルド可能
- ✅ **一貫性**: すべてのユーザーが同じランタイム環境を使用

### デメリット

- ❌ **ファイルサイズ**: バイナリサイズは約50-60MB
- ❌ **パフォーマンス**: Node.js版より2-3倍遅い
- ❌ **更新の手間**: 新しいバージョンを配布する際は再ビルドが必要

## ビルド方法

### 事前準備

1. Node.js 18.0以上がインストールされていること
2. プロジェクトの依存関係がインストールされていること

```bash
cd /path/to/readability-tool
npm install
```

### pkgツールのインストール

```bash
# グローバルインストール（推奨）
npm install -g pkg

# またはプロジェクトローカル
npm install --save-dev pkg
```

### ビルドコマンド

#### 全プラットフォーム向けにビルド

```bash
npm run build
```

これにより以下のバイナリが `dist/` ディレクトリに作成されます：
- `article-linux` (Linux x64)
- `article-macos` (macOS ARM64)
- `article-win.exe` (Windows x64)

#### 特定プラットフォームのみビルド

```bash
# macOS ARM64のみ
npm run build:macos

# Linux x64のみ
npm run build:linux

# Windows x64のみ
npm run build:windows
```

### 手動ビルド

より細かい制御が必要な場合は、pkgを直接実行します：

```bash
# 単一プラットフォーム
pkg index.js -t node18-macos-arm64 -o dist/article-macos

# 複数プラットフォーム（カンマ区切り）
pkg index.js -t node18-macos-arm64,node18-linux-x64 -o dist/article

# 出力ファイル名を指定
pkg . --targets node18-macos-arm64 --output dist/binary
```

## バイナリの使用方法

### macOS / Linux

```bash
# 実行権限を付与
chmod +x dist/article-macos

# 実行
./dist/article-macos https://example.com/article

# またはPATHに追加
sudo cp dist/article-macos /usr/local/bin/article
article https://example.com/article
```

### Windows

```bash
# 実行（PowerShellまたはコマンドプロンプト）
.\dist\article-win.exe https://example.com/article

# またはPATHに追加（手動でdistフォルダをシステムPATHに追加）
```

## CI/CDへの統合

### GitHub Actionsの例

```yaml
name: Build Binaries

on:
  push:
    tags:
      - 'v*'
  workflow_dispatch:

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      matrix:
        os: [ubuntu-latest, macos-latest, windows-latest]
        include:
          - os: ubuntu-latest
            target: node18-linux-x64
            output: article-linux
          - os: macos-latest
            target: node18-macos-arm64
            output: article-macos
          - os: windows-latest
            target: node18-win-x64
            output: article-win.exe

    steps:
    - uses: actions/checkout@v3

    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: 18
        cache: 'npm'

    - name: Install dependencies
      run: npm ci

    - name: Install pkg
      run: npm install -g pkg

    - name: Build binary
      run: pkg index.js -t ${{ matrix.target }} -o dist/${{ matrix.output }}

    - name: Upload binary
      uses: actions/upload-artifact@v3
      with:
        name: article-${{ matrix.os }}
        path: dist/${{ matrix.output }}

    - name: Create Release
      if: startsWith(github.ref, 'refs/tags/')
      uses: softprops/action-gh-release@v1
      with:
        files: dist/${{ matrix.output }}
      env:
        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

### GitLab CIの例

```yaml
build-binaries:
  image: node:18
  only:
    - tags
  script:
    - npm ci
    - npm install -g pkg
    - npm run build
  artifacts:
    paths:
      - dist/*
    expire_in: 1 month
```

## パフォーマンス比較

### ベンチマーク結果

| 操作 | Node.js版 | バイナリ版 | 遅延 |
|------|----------|----------|------|
| シンプルURL抽出 | 0.41s | 1.24s | ~3x |
| 大きなHTMLファイル | 1.21s | 4.48s | ~3.7x |
| ヘルプ表示 | 即座 | 即座 | 変わらず |

### メモリ使用量

| バージョン | メモリ使用量 |
|----------|------------|
| Node.js版 | ~50MB |
| バイナリ版 | ~80MB |

## トラブルシューティング

### ビルドエラー

#### 問題: `Cannot find module 'jsdom'`

**解決策**:
```bash
npm install
```

#### 問題: `pkg: command not found`

**解決策**:
```bash
npm install -g pkg
# または
npx pkg index.js -t node18-macos-arm64
```

#### 問題: `Error: Unknown platform`

**解決策**: サポートされているターゲットを使用しているか確認してください：
- `node18-linux-x64`
- `node18-linux-arm64`
- `node18-macos-x64`
- `node18-macos-arm64`
- `node18-win-x64`
- `node18-win-arm64`

### 実行時エラー

#### 問題: `FATAL ERROR: Ineffective mark-compacts near heap limit`

**解決策**: Node.jsのヒープサイズを増やします（バイナリには適用できません）：

```bash
node --max-old-space-size=4096 index.js [args]
```

#### 問題: macOSで「開発元を検証できない」警告

**解決策**:
```bash
xattr -cr dist/article-macos
```

## 高度な設定

### pkg設定（package.json）

```json
{
  "pkg": {
    "scripts": ["index.js"],
    "assets": ["**/*.json"],
    "targets": ["node18-linux-x64", "node18-macos-arm64", "node18-win-x64"],
    "outputPath": "dist"
  }
}
```

### カスタムアセットのバンドル

```bash
pkg . --assets "**/*.html,**/*.css"
```

### 圧縮オプション

```bash
# pkgは自動的にバイナリを圧縮します
# 手動でUPXでさらに圧縮可能（実行速度が低下します）
brew install upx  # macOS
upx --best --lzma dist/article-macos
```

## ベストプラクティス

1. **バージョン管理**: バイナリ名にバージョン番号を含めると良い
   ```bash
   pkg . -t node18-macos-arm64 -o dist/article-v1.0.0-macos
   ```

2. **チェックサムの提供**: バイナリの整合性を確認するためにチェックサムを提供
   ```bash
   shasum -a 256 dist/* > checksums.txt
   ```

3. **テスト**: 各プラットフォームでバイナリをテスト
   ```bash
   ./dist/article-macos --version
   ```

4. **ドキュメント**: バイナリと一緒にREADMEを配布

5. **自動化**: CI/CDで自動ビルドを設定

## 更新履歴

### v1.0.0
- 初回リリース
- pkgによるバイナリビルドサポート
- macOS ARM64、Linux x64、Windows x64対応

## 参考資料

- [pkg公式ドキュメント](https://github.com/vercel/pkg)
- [Node.jsドキュメント](https://nodejs.org/docs/)
- [バイナリ配布のベストプラクティス](https://github.com/vercel/pkg#usage)

## サポート

問題が発生した場合は、GitHub Issuesで報告してください。
