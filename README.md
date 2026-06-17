# docs-humanizer

`docs-humanizer` は、技術文書を人間らしく編集するための独立したエージェントスキルです。`f4ah6o/moonrepo/.agents/skills/docs-humanizer` から抽出されましたが、中核のワークフローは特定のリポジトリ構成、Git ワークツリー、プロジェクトマネージャに依存しなくなりました。

このスキルは日本語の技術文書を対象としています。監査スクリプトは、全角ダッシュ、チャットボット由来の残存表現、機械的な太字ラベル、誇張された重要性の主張、繰り返しの接続語、曖昧な出典表記、テンプレート化された冒頭・結びなど、AI 生成にありがちな記述を検出します。

## 基本的な考え方

人間化（ヒューマナイゼーション）は編集作業であり、リポジトリ操作ではありません。

スクリプトの出力はトリアージとして使い、より具体的で、責任が明確で、役に立つ文章にできる場合にのみ書き直します。意図的な例や必要な専門用語を、監査を黙らせるためだけに書き換えないでください。

## スキャン対象

- 単一のドキュメントファイル
- ドキュメントディレクトリ
- 通常のプロジェクトディレクトリ（Git リポジトリかどうかを問わない）

対応拡張子は `*.md`、`*.mdx`、`*.txt`、`*.rst`、`*.adoc` です。`.git/`、`node_modules/`、`dist/`、`coverage/`、`target/`、`_build/`、`vendor/` などの生成・依存ディレクトリは除外されます。

## 必要なもの

- `bash`
- `find`
- 標準的な POSIX 系ユーザランドの `grep`、`awk`、`wc`、`tr`

`git`、`rg`、`jq` は不要です。

## クイックスタート

カレントディレクトリを監査する:

```bash
bash scripts/audit-docs.sh
```

ファイルを 1 つ監査する:

```bash
bash scripts/audit-docs.sh README.en.md
```

ドキュメントディレクトリを監査する:

```bash
bash scripts/audit-docs.sh docs/
```

対象パスの完全な人間化ワークフローを表示する:

```bash
bash scripts/humanize-docs.sh docs/
```

`humanize-docs.sh` は監査を実行し、チェックリストへの参照を表示し、エージェントまたは手動レビューで従うべき編集ループを出力します。

## GitHub CLI でのインストール

```bash
gh skill install f4ah6o/docs-humanizer docs-humanizer
```

スキルは `skills/docs-humanizer/SKILL.md` に配置されており、`skills/*/SKILL.md` という検出パターンに一致します。

## Codex へのインストール

このリポジトリを Codex のスキルディレクトリにコピーします:

```bash
mkdir -p ~/.codex/skills
cp -R /path/to/docs-humanizer ~/.codex/skills/docs-humanizer
```

その後、文書を編集する際に `docs-humanizer` スキルを使うよう Codex に指示してください。

## Claude Code へのインストール

Claude Code はルートに `SKILL.md` があるため、このリポジトリをスキルディレクトリとして使用できます。

ローカルユーザへのインストール例:

```bash
mkdir -p ~/.claude/skills
cp -R /path/to/docs-humanizer ~/.claude/skills/docs-humanizer
```

チームでプロジェクトローカルの Claude 設定を管理している場合は、`CLAUDE.md` のワークフローをコピーまたは参照することで、Claude Code がスキルを呼び出すタイミングを認識します。

## リポジトリ構成

```text
.
├── CLAUDE.md
├── README.md
├── README.en.md
├── SKILL.md
├── skills/
│   └── docs-humanizer/
│       └── SKILL.md
├── references/
│   └── anti-ai-checklist-ja.md
└── scripts/
    ├── audit-docs.sh
    ├── docs-workflow.sh
    └── humanize-docs.sh
```

`docs-workflow.sh` は互換性ラッパーとして残されています。新規利用では `humanize-docs.sh` を推奨します。

## 典型的なレビューサイクル

1. `bash scripts/audit-docs.sh <ファイルまたはディレクトリ>` を実行する。
2. `references/anti-ai-checklist-ja.md` を読む。
3. まずフラグが立った行を編集する。
4. 監査で引っかからなくても、冒頭・結び・密な箇条書きは手動で読み直す。
5. 残った検出が意図的な例、必要な専門用語、許容できる文体の選択になるまで監査を再実行する。
6. 実行可能な手順を含む文書では、変更したコマンド、パス、例を検証する。
