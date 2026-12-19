# Antigravity Agents Playbook

[![Validate Playbook Repository](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml/badge.svg)](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](./CONTRIBUTING.md)

**English** | [Tiếng Việt](./docs/README.vi.md) | [简体中文](./docs/README.zh.md) | [日本語](./docs/README.ja.md) | [Español](./docs/README.es.md)

A practical, lightweight, plug-and-play collection of `.agents` rules, workflows, and MCP server configuration templates built specifically for **Google Antigravity IDE**.

Clone the repo and drop any rule or workflow straight into your project's `.agents/` directory to enforce clean architecture, prevent secret leaks, harden Docker/VPS deployments, build polished dark-mode UIs, and standardize daily engineering workflows.

---

## One-Line Quick Install

Install any rule, workflow, or the entire playbook directly into your project with the zero-dependency installer scripts in [`scripts/`](./scripts/install.sh). Existing files are safely skipped (or prompted interactively) unless you pass `--force` / `-Force`.

### Linux / macOS / WSL (Bash)

```bash
# Clone once and install everything into your project
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git && ./antigravity-agents-playbook/scripts/install.sh --all --target /path/to/your-project

# Or cherry-pick specific playbooks
./antigravity-agents-playbook/scripts/install.sh \
  --rule 02-security-and-secrets-guard \
  --rule 06-database-and-migration-safety \
  --workflow pr-security-review \
  --target /path/to/your-project

# Or install directly without keeping a local clone
curl -fsSL https://raw.githubusercontent.com/OpenNovaryn/antigravity-agents-playbook/main/scripts/install.sh | bash -s -- --all --target .
```

### Windows (PowerShell)

```powershell
# Clone once and install everything into your project
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git; .\antigravity-agents-playbook\scripts\install.ps1 -All -Target C:\path\to\your-project

# Or cherry-pick specific playbooks
.\antigravity-agents-playbook\scripts\install.ps1 `
  -Rule 02-security-and-secrets-guard,06-database-and-migration-safety `
  -Workflow pr-security-review `
  -Target C:\path\to\your-project

# Preview without writing (-DryRun) or overwrite existing files (-Force)
.\antigravity-agents-playbook\scripts\install.ps1 -All -Target . -DryRun
```

### MCP Servers Setup

Review [mcp-examples/README.md](./mcp-examples/README.md) and merge the servers you need from [mcp-examples/mcp_config.example.json](./mcp-examples/mcp_config.example.json) into your Antigravity global config (`~/.gemini/config/mcp_config.json` on macOS/Linux or `%USERPROFILE%\.gemini\config\mcp_config.json` on Windows).

---

## Playbook Catalog

### Rules (`.agents/rules/`)

| File | Trigger Mode | Purpose |
| :--- | :--- | :--- |
| [01-clean-code-architecture.md](./.agents/rules/01-clean-code-architecture.md) | `always_on` | Modular architecture, strict typing, explicit error boundaries, and surgical edits |
| [02-security-and-secrets-guard.md](./.agents/rules/02-security-and-secrets-guard.md) | `always_on` | Secret leak prevention, SQL/command/XSS injection defense, and safe defaults |
| [03-docker-and-vps-optimization.md](./.agents/rules/03-docker-and-vps-optimization.md) | `model_decision` | Multi-stage Dockerfiles, non-root containers, resource limits, log rotation, and VPS hardening |
| [04-frontend-ui-darkmode.md](./.agents/rules/04-frontend-ui-darkmode.md) | `model_decision` | Token-first dark-mode palettes, WCAG AA contrast, zero-FOUC theme switching, and accessible UI states |
| [05-api-rate-limit-and-error-handling.md](./.agents/rules/05-api-rate-limit-and-error-handling.md) | `model_decision` | Mandatory timeouts, bounded exponential backoff with jitter, `Retry-After` handling, and structured API errors |
| [06-database-and-migration-safety.md](./.agents/rules/06-database-and-migration-safety.md) | `model_decision` | Parameterized queries, mandatory backup/rollback notes for destructive migrations, expand-and-contract, and index checks |

### Workflows (`.agents/workflows/`)

| File | Purpose |
| :--- | :--- |
| [auto-unit-test-generator.md](./.agents/workflows/auto-unit-test-generator.md) | Detect the project's test runner, generate deterministic unit tests (happy/boundary/error paths), and verify exit codes |
| [git-conventional-commit.md](./.agents/workflows/git-conventional-commit.md) | Audit staged diffs for secrets or mixed scopes and create clean Conventional Commits 1.0.0 messages |
| [bug-root-cause-analyzer.md](./.agents/workflows/bug-root-cause-analyzer.md) | Reproduce failures, test falsifiable hypotheses, isolate root causes, and ship minimal fixes with regression tests |
| [refactor-legacy-module.md](./.agents/workflows/refactor-legacy-module.md) | Lock legacy behavior with characterization tests and refactor one verifiable seam at a time |
| [pr-security-review.md](./.agents/workflows/pr-security-review.md) | Step-by-step audit of a git diff or PR for secrets, injection, auth/authz bypasses, and supply-chain risks |
| [release-changelog-generator.md](./.agents/workflows/release-changelog-generator.md) | Analyze git commits since the last tag, recommend SemVer bumps, and generate clean `CHANGELOG.md` release notes |

### Installer Scripts (`scripts/`)

| File | Platform | Purpose |
| :--- | :--- | :--- |
| [install.sh](./scripts/install.sh) | Linux / macOS / WSL | Zero-dependency Bash installer supporting `--rule`, `--workflow`, `--all`, `--target`, `--force`, `--dry-run`, and `--list` |
| [install.ps1](./scripts/install.ps1) | Windows (PowerShell) | Native PowerShell installer supporting `-Rule`, `-Workflow`, `-All`, `-Target`, `-Force`, `-DryRun`, and `-List` |

### MCP Examples (`mcp-examples/`)

| File | Purpose |
| :--- | :--- |
| [mcp_config.example.json](./mcp-examples/mcp_config.example.json) | Valid Antigravity `mcp_config.json` template covering Stdio (`filesystem`, `github`, `postgres`, `sqlite`) and Streamable HTTP |
| [README.md](./mcp-examples/README.md) | Setup guide, transport rules (Stdio vs. Streamable HTTP), and least-privilege security checklist |

---

## How Google Antigravity Loads These Files

- **Automatic Workspace Discovery**: Antigravity walks up from your working directory to your git repository root and loads rules from `.agents/rules/*.md` (alongside `GEMINI.md` / `AGENTS.md`).
- **Progressive Disclosure**: Rules marked `trigger: always_on` load automatically; rules marked `trigger: model_decision` are injected only when relevant, keeping your context budget lean.
- **Size Discipline**: Every rule stays compact and well below Antigravity's `24 KB` per-file limit and `20,000`-token aggregate rules budget.
- **Skills Compatibility Note**: Newer versions of Antigravity also support multi-file skills at `.agents/skills/<name>/SKILL.md`. Every workflow in `.agents/workflows/` includes standard YAML `name` and `description` frontmatter so you can use it as-is or migrate it cleanly into `.agents/skills/` whenever needed.

---

## Repository Structure

```text
antigravity-agents-playbook/
├── .agents/
│   ├── rules/
│   │   ├── 01-clean-code-architecture.md
│   │   ├── 02-security-and-secrets-guard.md
│   │   ├── 03-docker-and-vps-optimization.md
│   │   ├── 04-frontend-ui-darkmode.md
│   │   ├── 05-api-rate-limit-and-error-handling.md
│   │   └── 06-database-and-migration-safety.md
│   └── workflows/
│       ├── auto-unit-test-generator.md
│       ├── git-conventional-commit.md
│       ├── bug-root-cause-analyzer.md
│       ├── refactor-legacy-module.md
│       ├── pr-security-review.md
│       └── release-changelog-generator.md
├── scripts/
│   ├── install.sh
│   └── install.ps1
├── mcp-examples/
│   ├── mcp_config.example.json
│   └── README.md
├── docs/
│   ├── README.vi.md
│   ├── README.zh.md
│   ├── README.ja.md
│   └── README.es.md
├── .github/
│   ├── workflows/
│   │   └── validate-repo.yml
│   └── ISSUE_TEMPLATE/
│       ├── bug-report.md
│       └── submit-new-playbook.md
├── README.md
├── CHANGELOG.md
├── CONTRIBUTING.md
└── LICENSE
```

---

## Contributing & Releases

Contributions are welcome! Read [CONTRIBUTING.md](./CONTRIBUTING.md), report issues via [Bug Report](./.github/ISSUE_TEMPLATE/bug-report.md), propose additions via [Submit New Playbook](./.github/ISSUE_TEMPLATE/submit-new-playbook.md), and track updates in [CHANGELOG.md](./CHANGELOG.md).

## License

Released under the [MIT License](./LICENSE) (2026).
