# Antigravity Agents Playbook

[![Validate Playbook Repository](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml/badge.svg)](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](../LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](../CONTRIBUTING.md)

[English](../README.md) | [Tiếng Việt](./README.vi.md) | [简体中文](./README.zh.md) | **日本語** | [Español](./README.es.md)

**Google Antigravity IDE** 向けに設計された、軽量かつ即戦力の `.agents` ルール、ワークフロー、MCP サーバー設定テンプレート集です。

リポジトリをクローンして必要なルールやワークフローをプロジェクトの `.agents/` にコピーするだけで、クリーンアーキテクチャの徹底、シークレット漏洩防止、Docker/VPS の最適化、高品質なダークモード UI 実装、開発フローの標準化をすぐに導入できます。

---

## ワンライン・クイックインストール（One-Line Quick Install）

[`scripts/`](../scripts/install.sh) の依存関係ゼロのインストーラーを使うことで、ルールやワークフローを数秒で対象プロジェクトへ導入できます。`--force` / `-Force` を指定しない限り、既存ファイルは安全にスキップ（または対話的に確認）されます。

### Linux / macOS / WSL (Bash)

```bash
# クローンしてすべてのルール・ワークフローを導入
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git && ./antigravity-agents-playbook/scripts/install.sh --all --target /path/to/your-project

# 必要なルール・ワークフローのみ選択して導入
./antigravity-agents-playbook/scripts/install.sh \
  --rule 02-security-and-secrets-guard \
  --rule 06-database-and-migration-safety \
  --workflow pr-security-review \
  --target /path/to/your-project

# ローカルクローンを残さずに直接インストール
curl -fsSL https://raw.githubusercontent.com/OpenNovaryn/antigravity-agents-playbook/main/scripts/install.sh | bash -s -- --all --target .
```

### Windows (PowerShell)

```powershell
# クローンしてすべてのルール・ワークフローを導入
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git; .\antigravity-agents-playbook\scripts\install.ps1 -All -Target C:\path\to\your-project

# 必要なルール・ワークフローのみ選択して導入
.\antigravity-agents-playbook\scripts\install.ps1 `
  -Rule 02-security-and-secrets-guard,06-database-and-migration-safety `
  -Workflow pr-security-review `
  -Target C:\path\to\your-project

# ドライラン確認（-DryRun）または強制上書き（-Force）
.\antigravity-agents-playbook\scripts\install.ps1 -All -Target . -DryRun
```

### MCP サーバーの設定

[mcp-examples/README.md](../mcp-examples/README.md) を参照し、[mcp-examples/mcp_config.example.json](../mcp-examples/mcp_config.example.json) から利用するサーバー設定を Antigravity のグローバル設定（macOS/Linux: `~/.gemini/config/mcp_config.json`、Windows: `%USERPROFILE%\.gemini\config\mcp_config.json`）へ統合してください。

---

## プレイブック一覧

### ルール（`.agents/rules/`）

| ファイル | トリガー方式 | 目的 |
| :--- | :--- | :--- |
| [01-clean-code-architecture.md](../.agents/rules/01-clean-code-architecture.md) | `always_on` | モジュール設計、厳密な型定義、明示的なエラー境界、最小差分の編集 |
| [02-security-and-secrets-guard.md](../.agents/rules/02-security-and-secrets-guard.md) | `always_on` | シークレット漏洩防止、SQL/コマンド/XSS インジェクション対策、安全なデフォルト設定 |
| [03-docker-and-vps-optimization.md](../.agents/rules/03-docker-and-vps-optimization.md) | `model_decision` | マルチステージ Dockerfile、非 root 実行、リソース制限、ログローテーション、Linux VPS 堅牢化 |
| [04-frontend-ui-darkmode.md](../.agents/rules/04-frontend-ui-darkmode.md) | `model_decision` | セマンティックトークン設計、WCAG AA 準拠のダークモード配色、FOUC 防止テーマ切替、アクセシブルな UI 状態管理 |
| [05-api-rate-limit-and-error-handling.md](../.agents/rules/05-api-rate-limit-and-error-handling.md) | `model_decision` | タイムアウト強制、ジッター付き指数バックオフリトライ、`Retry-After` 準拠、構造化エラー応答、例外握りつぶし禁止 |
| [06-database-and-migration-safety.md](../.agents/rules/06-database-and-migration-safety.md) | `model_decision` | パラメータ化クエリ、破壊的マイグレーション前のバックアップ・ロールバック手順必須化、Expand-and-Contract、インデックス・EXPLAIN 確認 |

### ワークフロー（`.agents/workflows/`）

| ファイル | 目的 |
| :--- | :--- |
| [auto-unit-test-generator.md](../.agents/workflows/auto-unit-test-generator.md) | 既存のテストランナーを検出し、正常系・境界値・異常系を網羅する決定的なユニットテストを生成・実行検証 |
| [git-conventional-commit.md](../.agents/workflows/git-conventional-commit.md) | ステージ済み差分のシークレット混入やスコープ混在を検査し、Conventional Commits 1.0.0 準拠のコミットを作成 |
| [bug-root-cause-analyzer.md](../.agents/workflows/bug-root-cause-analyzer.md) | 再現手順の確認、反証可能な仮説検証、根本原因の特定、最小限の修正とリグレッションテストの追加 |
| [refactor-legacy-module.md](../.agents/workflows/refactor-legacy-module.md) | 既存の振る舞いを仕様化テストで保護した上で、小さな検証可能ステップごとにレガシーコードを安全にリファクタリング |
| [pr-security-review.md](../.agents/workflows/pr-security-review.md) | PR・git diff のシークレット漏洩、インジェクション、認証・認可バイパス、依存関係リスクを段階的に監査 |
| [release-changelog-generator.md](../.agents/workflows/release-changelog-generator.md) | 前回タグ以降のコミット履歴から SemVer バージョンを判定し、`CHANGELOG.md` のリリースノートを更新 |

### インストーラー（`scripts/`）

| ファイル | 対象環境 | 目的 |
| :--- | :--- | :--- |
| [install.sh](../scripts/install.sh) | Linux / macOS / WSL | `--rule` / `--workflow` / `--all` / `--target` / `--force` / `--dry-run` / `--list` 対応の Bash インストーラー |
| [install.ps1](../scripts/install.ps1) | Windows (PowerShell) | `-Rule` / `-Workflow` / `-All` / `-Target` / `-Force` / `-DryRun` / `-List` 対応の PowerShell インストーラー |

### MCP 設定例（`mcp-examples/`）

| ファイル | 目的 |
| :--- | :--- |
| [mcp_config.example.json](../mcp-examples/mcp_config.example.json) | Stdio（`filesystem` / `github` / `postgres` / `sqlite`）および Streamable HTTP に対応した有効な `mcp_config.json` テンプレート |
| [README.md](../mcp-examples/README.md) | セットアップ手順、トランスポート仕様（Stdio / Streamable HTTP）、最小権限セキュリティチェックリスト |

---

## Google Antigravity での読み込み仕様

- **ワークスペース自動検出**: Antigravity はカレントディレクトリから Git リポジトリルートまで遡り、`.agents/rules/*.md`（および `GEMINI.md` / `AGENTS.md`）を自動的に読み込みます。
- **プログレッシブ・ディスクロージャー**: `trigger: always_on` のルールは常時有効になり、`trigger: model_decision` のルールは関連タスク時のみ読み込まれるため、コンテキスト消費を抑えられます。
- **サイズ設計**: 各ルールファイルは Antigravity の 1 ファイル上限 `24 KB` およびルール総予算 `20,000` トークンを十分に下回るよう簡潔に保たれています。
- **Skills 互換性**: 新しい Antigravity では `.agents/skills/<name>/SKILL.md` 形式の Skills もサポートされています。`.agents/workflows/` の各ファイルは標準的な YAML `name` / `description` フロントマターを備えており、そのまま利用することも Skills へ移行することも可能です。

---

## コントリビュート・変更履歴・ライセンス

貢献を歓迎します。[CONTRIBUTING.md](../CONTRIBUTING.md) を確認し、不具合報告は [Bug Report](../.github/ISSUE_TEMPLATE/bug-report.md)、新規提案は [Submit New Playbook](../.github/ISSUE_TEMPLATE/submit-new-playbook.md) をご利用ください。リリース履歴は [CHANGELOG.md](../CHANGELOG.md) を参照してください。

[MIT License](../LICENSE) (2026) の下で公開されています。
