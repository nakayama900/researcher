# Article Extractor

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/node-%3E%3D14.0.0-brightgreen.svg)](https://nodejs.org/)
[![Mozilla Readability](https://img.shields.io/badge/Powered%20by-Mozilla%20Readability-blue.svg)](https://github.com/mozilla/readability)

Firefoxのリーダービュー機能を提供するMozilla Readabilityライブラリを利用した、ウェブページからクリーンな記事コンテンツを抽出するCLIツールです。Claude Codeとの連携を意識して設計されています。

## 概要

Readability Extractは、ウェブページから広告、サイドバー、ナビゲーションなどのノイズを除去し、メインの記事コンテンツだけを抽出します。以下の入力形式をサポートしています：

- **HTTP/HTTPS URL**: 直接ウェブページから取得
- **ローカルHTMLファイル**: 既存のHTMLファイルを処理
- **標準入力**: パイプラインでの連携

抽出されたコンテンツは、整形されたHTML、プレーンテキスト、またはJSON形式で出力できます。

## 主な機能

- 🚀 **高速な処理**: ノード上で動作する軽量な実装
- 🌐 **多様な入力形式**: URL、ファイル、標準入力をサポート
- 📄 **複数の出力形式**: HTML、テキスト、JSON形式で出力
- 🔗 **相対リンク解決**: ベースURLを指定してリンクを正規化
- 🛡️ **コンテンツのサニタイズ**: DOMPurifyによるXSS対策
- 🎨 **整形されたHTML**: 読みやすいスタイルが適用されたHTML出力
- 📊 **構造化されたデータ**: JSON形式でメタデータも含めて出力
- 🤖 **Claude Code最適化**: Claude Codeとのシームレスな連携
- 🔍 **AI Web検索**: Gemini AIによるウェブ検索機能（オプション）

## インストール

### 事前準備

Node.js 14.0以上が必要です。

```bash
node --version
```

### プロジェクトのセットアップ

```bash
# リポジトリクローン
git clone <repository-url>
cd readability-tool

# 依存関係のインストール
npm install

# グローバルインストール（任意）
npm install -g .
```

### グローバルインストール後

グローバルにインストールした場合、どこからでも`article`コマンドを使用できます：

```bash
article --help
```

### バイナリの使用（Node.js不要）

Node.jsがインストールされていない環境でも、プリビルドされたバイナリを使用できます：

```bash
# バイナリをダウンロードして実行可能にする
chmod +x article-macos  # macOSの場合
chmod +x article-linux  # Linuxの場合

# 実行
./article-macos https://example.com/article
```

**バイナリのビルド方法**：

```bash
# 依存関係のインストール
npm install

# pkgツールのインストール
npm install -g pkg

# 全プラットフォーム向けにビルド
npm run build

# 特定プラットフォームのみビルド
npm run build:macos    # macOS ARM64
npm run build:linux    # Linux x64
npm run build:windows  # Windows x64
```

ビルドされたバイナリは `dist/` ディレクトリに保存されます。

**バイナリサイズ**:
- macOS ARM64: ~62MB
- Linux x64: ~57MB
- Windows x64: ~49MB

バイナリにはNode.jsランタイムとすべての依存関係が含まれているため、単独で実行可能です。

## 使い方

### 基本的な構文

```bash
article [SOURCE] [OPTIONS]
```

### オプション

| オプション | 短縮形 | 説明 | デフォルト値 |
|-----------|--------|------|-------------|
| `--format` | `-f` | 出力形式 (`html`, `text`, `json`) | `html` |
| `--output` | `-o` | 出力ファイルパス | 標準出力 |
| `--base` | `-b` | 相対リンクのベースURL | 自動検出 |
| `--url` | `-u` | `--base`のエイリアス | - |
| `--quiet` | `-q` | エラーメッセージを抑制 | `false` |
| `--help` | `-h` | ヘルプを表示 | - |
| `--version` | `-v` | バージョン情報を表示 | - |

## 使用例

### 1. URLから記事を抽出

```bash
# URLからHTML形式で抽出
article https://example.com/article

# URLからテキスト形式で抽出
article https://example.com/article -f text

# URLからJSON形式で抽出
article https://example.com/article -f json
```

### 2. ローカルファイルから抽出

```bash
# ローカルHTMLファイルを処理
article article.html

# ファイルを指定して出力先を指定
article article.html -o clean-article.html

# テキスト形式で出力
article article.html -f text -o article.txt
```

### 3. 標準入力から抽出

```bash
# curlと組み合わせて使用
curl -s https://example.com/article | article -

# catと組み合わせて使用
cat article.html | article - -b https://example.com

# ベースURLを指定して相対リンクを解決
echo '<a href="/page">リンク</a>' | article - -b https://example.com
```

### 4. AI Web検索（Gemini AI）

```bash
# Web検索を実行
article --search "最新のJavaScriptトレンド"

# カスタムAPIキーを使用した検索
article --search "AIニュース" --api-key your-api-key-here

# JSON形式で検索結果を取得
article --search "ウェブ開発" -f json

# 環境変数でAPIキーを設定
export GEMINI_API_KEY=your-api-key
article --search "機械学習の最新動向"
```

### 5. 高度な使用例

```bash
# 複数の記事をバッチ処理
for url in "https://example1.com" "https://example2.com" "https://example3.com"; do
  article "$url" -f text -o "article-$(echo $url | sed 's/.*\/\([^/]*\)$/\1/').txt"
done

# JSON出力をjqで加工
article https://example.com/article -f json | jq '.title, .byline'
```

## 出力形式

### HTML形式

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>記事のタイトル</title>
  <style>
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      line-height: 1.6;
      max-width: 40em;
      margin: 2em auto;
      padding: 0 1em;
      color: #333;
    }
    /* その他のスタイル... */
  </style>
</head>
<body>
  <h1>記事のタイトル</h1>
  <p class="meta">著者名</p>
  <hr>
  <div>
    <p>記事の本文コンテンツ...</p>
  </div>
</body>
</html>
```

### テキスト形式

```
記事のタイトル
====================

By: 著者名

記事の抜粋
----------------------------------------

記事の本文コンテンツ...
```

### JSON形式

```json
{
  "title": "記事のタイトル",
  "byline": "著者名",
  "excerpt": "記事の抜粋",
  "content": "<p>記事の本文コンテンツ...</p>",
  "textContent": "記事の本文コンテンツ...",
  "length": 1234,
  "dir": "ltr",
  "siteName": "サイト名",
  "publishedTime": "2023-01-01T00:00:00.000Z"
}
```

## 終了コード

| 終了コード | 意味 |
|------------|------|
| `0` | 成功 |
| `1` | エラー（無効な入力、解析失敗など） |

## Claude Codeとの連携

Readability ExtractはClaude Codeとの連携を意識して設計されています。以下のような使用シーンを想定しています：

### 1. ドキュメント分析

```bash
# ドキュメントを読み込んでClaude Codeに渡す
curl -s https://example.com/docs | article -f text | mcp__web-reader__webReader
```

### 2. コンテンツ収集

```bash
# 複数の記事を収集して分析
article https://example.com/article -f json | jq -r '.content' | mcp__web-reader__webReader
```

### 3. ワークフロー統合

```bash
# Claude Codeのスクリプト内で使用
# 例：記事をクリーン化して要約
article "$url" -f text | claude "この記事を要約してください"
```

## web-reader MCPツールとの比較

| 機能 | Readability Extract | web-reader MCP |
|------|-------------------|----------------|
| **アプローチ** | クライアントサイドでの抽出 | サーバーサイドでの抽出 |
| **依存関係** | Node.jsランタイム必要 | MCPサーバー必要 |
| **処理速度** | 高速（ローカル処理） | ネットワーク越しに依存 |
| **出力形式** | HTML, テキスト, JSON | テキスト, Markdown |
| **カスタマイズ性** | 高い（ソースコード直接編集） | 限定的（設定ファイルのみ） |
| **オフライン使用** | 可能 | 不可（MCPサーバー必要） |
| **Claude Code統合** | 直接実行可能 | MCPプロトコル経由 |

**おすすめの使い分け：**
- Readability Extract：高速な処理が必要な場合、オフラインで使用したい場合、詳細なカスタマイズが必要な場合
- web-reader MCP：簡単な使用を求める場合、Markdown出力が必要な場合、既存のMCPワークフローに統合したい場合

## 技術仕様

- **エンジン**: Mozilla Readability 0.6.0
- **HTMLパーサ**: JSDOM
- **XSS対策**: DOMPurify
- **AI検索**: Google Gemini AI (オプション)
- **バイナリパッケージング**: pkg (Vercel)
- **対応プロトコル**: HTTP/HTTPS
- **エンコーディング**: UTF-8（自動検出）
- **対応Node.jsバージョン**: 18.0以上
- **バイナリ対応プラットフォーム**: macOS ARM64, Linux x64, Windows x64

## 制限事項

- JavaScriptで動的に生成されるコンテンツには対応していません
- ログインが必要なコンテンツには対応していません
- レンダリング結果に依存するレイアウトは正しく抽出できない場合があります
- 一部の高度なウェブサイトでは抽出精度が低下する可能性があります
- バイナリ版はNode.js版より約2-3倍遅いです（パフォーマンスのトレードオフ）
- バイナリサイズは約50-60MBです（Node.jsランタイム同梱のため）
- Gemini AI検索にはAPIキーが必要です（別途取得が必要）

## 開発

### ローカルでの実行

```bash
# プロジェクトディレクトリで
npm install

# 実行
node index.js --help
```

### コントリビューション

1. Forkしてリポジトリをクローン
2. ブランチを作成 (`git checkout -b feature/AmazingFeature`)
3. 変更をコミット (`git commit -m 'Add some AmazingFeature'`)
4. ブランチにプッシュ (`git push origin feature/AmazingFeature`)
5. Pull Requestを作成

## ライセンス

このプロジェクトはMITライセンスの下で公開されています。詳細は[LICENSE](LICENSE)ファイルを参照してください。

## 関連プロジェクト

- [Mozilla Readability](https://github.com/mozilla/readability) - このツールの核となるライブラリ
- [JSDOM](https://github.com/jsdom/jsdom) - Node.js用のDOM実装
- [DOMPurify](https://github.com/cure53/DOMPurify) - XSS対策ライブラリ

## 更新履歴

### v1.0.0
- 初期リリース
- 基本的な記事抽出機能の実装
- HTML, テキスト, JSON形式の出力サポート
- URL, ファイル, 標準入力のサポート

---

**注意**: このツールはMozilla Readabilityライブラリをベースとしています。抽出精度や結果は元のライブラリの品質に依存します。