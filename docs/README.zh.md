# Antigravity Agents Playbook

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](../LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](../CONTRIBUTING.md)

[English](../README.md) | [Tiếng Việt](./README.vi.md) | **简体中文** | [日本語](./README.ja.md) | [Español](./README.es.md)

面向 **Google Antigravity IDE** 打造的轻量级、开箱即用 `.agents` 规则（Rules）、工作流（Workflows）与 MCP 服务器配置模板合集。

克隆本仓库并将任意规则或工作流复制到项目的 `.agents/` 目录中，即可快速规范代码架构、防范密钥泄露、加固 Docker/VPS 部署、构建高质感深色模式 UI 并标准化日常研发流程。

---

## 快速开始

### 方式一：将整个 `.agents/` 目录复制到你的项目

```bash
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git
cp -r antigravity-agents-playbook/.agents /path/to/your-project/
```

Windows (PowerShell):

```powershell
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git
Copy-Item -Recurse -Force .\antigravity-agents-playbook\.agents C:\path\to\your-project\
```

### 方式二：按需挑选单个规则或工作流

```bash
mkdir -p /path/to/your-project/.agents/rules
cp antigravity-agents-playbook/.agents/rules/02-security-and-secrets-guard.md \
   /path/to/your-project/.agents/rules/
```

### 方式三：配置 MCP 服务器

阅读 [mcp-examples/README.md](../mcp-examples/README.md)，并将 [mcp-examples/mcp_config.example.json](../mcp-examples/mcp_config.example.json) 中需要的服务合并到 Antigravity 全局配置文件中（macOS/Linux 为 `~/.gemini/config/mcp_config.json`，Windows 为 `%USERPROFILE%\.gemini\config\mcp_config.json`）。

---

## Playbook 目录

### 规则（`.agents/rules/`）

| 文件 | 触发模式 | 用途 |
| :--- | :--- | :--- |
| [01-clean-code-architecture.md](../.agents/rules/01-clean-code-architecture.md) | `always_on` | 模块化架构、严格类型约束、清晰错误边界与最小化精准改动 |
| [02-security-and-secrets-guard.md](../.agents/rules/02-security-and-secrets-guard.md) | `always_on` | 防止密钥/凭据泄露、防范 SQL/命令/XSS 注入与安全默认配置 |
| [03-docker-and-vps-optimization.md](../.agents/rules/03-docker-and-vps-optimization.md) | `model_decision` | 多阶段构建 Dockerfile、非 root 容器、资源限额、日志轮转与 Linux VPS 加固 |
| [04-frontend-ui-darkmode.md](../.agents/rules/04-frontend-ui-darkmode.md) | `model_decision` | 语义化设计令牌、深色模式配色与 WCAG AA 对比度、无闪烁主题切换及完整交互状态 |

### 工作流（`.agents/workflows/`）

| 文件 | 用途 |
| :--- | :--- |
| [auto-unit-test-generator.md](../.agents/workflows/auto-unit-test-generator.md) | 自动识别项目测试框架，生成覆盖正常/边界/异常路径的确定性单元测试并验证运行结果 |
| [git-conventional-commit.md](../.agents/workflows/git-conventional-commit.md) | 审计暂存区变更以排查敏感信息或混杂改动，生成符合 Conventional Commits 1.0.0 的提交信息 |
| [bug-root-cause-analyzer.md](../.agents/workflows/bug-root-cause-analyzer.md) | 复现故障、提出并验证可证伪假设、定位根本原因并输出最小修复与回归测试 |
| [refactor-legacy-module.md](../.agents/workflows/refactor-legacy-module.md) | 先用特征测试锁定遗留模块行为，再按小步、可验证的方式逐步重构 |

### MCP 配置示例（`mcp-examples/`）

| 文件 | 用途 |
| :--- | :--- |
| [mcp_config.example.json](../mcp-examples/mcp_config.example.json) | 符合 Antigravity 规范的 `mcp_config.json` 模板，涵盖 Stdio（`filesystem`、`github`、`postgres`、`sqlite`）与 Streamable HTTP |
| [README.md](../mcp-examples/README.md) | 安装配置说明、Stdio 与 Streamable HTTP 传输规范及最小权限安全清单 |

---

## Google Antigravity 加载机制说明

- **工作区自动发现**：Antigravity 会从当前工作目录向上遍历至 Git 仓库根目录，自动加载 `.agents/rules/*.md`（以及 `GEMINI.md` / `AGENTS.md`）。
- **渐进式披露（Progressive Disclosure）**：标记为 `trigger: always_on` 的规则会始终加载；标记为 `trigger: model_decision` 的规则仅在任务相关时按需注入，有效节省上下文 token。
- **体积控制**：所有规则均保持精炼，远低于 Antigravity 单文件 `24 KB` 上限与总计 `20,000` token 的规则预算。
- **Skills 兼容性**：新版 Antigravity 同样支持位于 `.agents/skills/<name>/SKILL.md` 的多文件 Skills。本仓库 `.agents/workflows/` 下的每个工作流都包含标准的 YAML `name` 与 `description` 元数据，既可直接使用，也可平滑迁移为 Skills。

---

## 参与贡献与许可证

欢迎提交改进或新的 Playbook！请查阅 [CONTRIBUTING.md](../CONTRIBUTING.md)，或通过 [Submit New Playbook](../.github/ISSUE_TEMPLATE/submit-new-playbook.md) 模板发起提议。

本项目基于 [MIT License](../LICENSE) (2026) 开源。
