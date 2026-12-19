# Changelog

All notable changes to **antigravity-agents-playbook** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-12-19

### Added
- **Cross-platform one-command installers (`scripts/`)**:
  - `scripts/install.sh` (Bash for Linux/macOS/WSL) with `--rule`, `--workflow`, `--all`, `--all-rules`, `--all-workflows`, `--target`, `--force`, `--dry-run`, `--list`, safe overwrite protection, and colored output.
  - `scripts/install.ps1` (PowerShell for Windows) with matching flags (`-Rule`, `-Workflow`, `-All`, `-Target`, `-Force`, `-DryRun`, `-List`) and safe overwrite protection.
- **Expanded `.agents/rules/` library**:
  - `05-api-rate-limit-and-error-handling.md` — timeout enforcement, bounded exponential backoff with jitter, `Retry-After` handling, structured error envelopes, and zero swallowed exceptions.
  - `06-database-and-migration-safety.md` — parameterized queries, short transactions, mandatory backup/rollback notes before destructive migrations, expand-and-contract rollouts, and index/EXPLAIN checks.
- **Expanded `.agents/workflows/` library**:
  - `pr-security-review.md` — step-by-step PR/diff security audit covering secrets, injection, auth/authz/IDOR, mass assignment, dependencies, and CI/Docker configs.
  - `release-changelog-generator.md` — SemVer release note generation and `CHANGELOG.md` updates from real Git commit history.
- **Automated Quality Gate (GitHub Actions CI)**:
  - `.github/workflows/validate-repo.yml` validating all JSON files, `.agents` YAML frontmatter & 24 KB rule size limits, relative Markdown links across all READMEs, and `scripts/install.sh` syntax & smoke tests.
- **Repository Governance**:
  - Added `.github/ISSUE_TEMPLATE/bug-report.md` alongside `submit-new-playbook.md`.
  - Added `CHANGELOG.md`.

### Changed
- Upgraded `README.md` and all localized READMEs (`docs/README.vi.md`, `docs/README.zh.md`, `docs/README.ja.md`, `docs/README.es.md`) with One-Line Quick Install commands, the GitHub Actions CI status badge, and updated playbook/script catalog tables.

## [1.0.0] - 2026-12-19

### Added
- Initial plug-and-play repository structure for **Google Antigravity IDE**.
- Core `.agents/rules/`:
  - `01-clean-code-architecture.md`
  - `02-security-and-secrets-guard.md`
  - `03-docker-and-vps-optimization.md`
  - `04-frontend-ui-darkmode.md`
- Core `.agents/workflows/`:
  - `auto-unit-test-generator.md`
  - `git-conventional-commit.md`
  - `bug-root-cause-analyzer.md`
  - `refactor-legacy-module.md`
- MCP configuration templates (`mcp-examples/mcp_config.example.json`, `mcp-examples/README.md`) covering Stdio and Streamable HTTP transports.
- Multilingual documentation (`README.md`, `docs/README.vi.md`, `docs/README.zh.md`, `docs/README.ja.md`, `docs/README.es.md`), `CONTRIBUTING.md`, `.github/ISSUE_TEMPLATE/submit-new-playbook.md`, and MIT `LICENSE`.

[2.0.0]: https://github.com/OpenNovaryn/antigravity-agents-playbook/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/OpenNovaryn/antigravity-agents-playbook/releases/tag/v1.0.0
