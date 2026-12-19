# MCP Server Configuration Examples for Google Antigravity IDE

This directory provides a ready-to-adapt `mcp_config.example.json` for connecting external tools and data sources to **Google Antigravity IDE** using the [Model Context Protocol (MCP)](https://modelcontextprotocol.io/).

## Where Antigravity Reads `mcp_config.json`

| Scope | Path (macOS / Linux) | Path (Windows) |
| :--- | :--- | :--- |
| **Global (all sessions)** | `~/.gemini/config/mcp_config.json` | `%USERPROFILE%\.gemini\config\mcp_config.json` |
| **Plugin-scoped** | `plugins/<plugin-name>/mcp_config.json` | `plugins\<plugin-name>\mcp_config.json` |

## Supported Transports

1. **Stdio Transport (Local CLI / Process)**
   - Spawns a local command (`npx`, `uvx`, `node`, `python3`, or a compiled binary) and communicates over `stdin`/`stdout`.
   - Required field: `command`
   - Optional fields: `args` (array of strings), `env` (key-value string map)
2. **Streamable HTTP Transport (Remote MCP Endpoint)**
   - Connects to a remote MCP server over Streamable HTTP (MCP 2025-03-26 spec).
   - Required field: `url` (point to the Streamable HTTP endpoint, typically `/mcp`).
   - **Note**: Legacy HTTP+SSE (`/sse`) transport is not supported directly. If you must connect to a legacy SSE-only server, bridge it via a local Stdio wrapper such as `mcp-remote`.

## Included Examples (`mcp_config.example.json`)

| Server Key | Transport | Purpose | Requirements |
| :--- | :--- | :--- | :--- |
| `filesystem` | Stdio | Scoped file operations inside an explicit directory | Node.js (`npx`) |
| `github` | Stdio | Inspect repositories, PRs, issues, and diffs | Node.js + GitHub PAT |
| `postgres-readonly` | Stdio | Read-only SQL schema inspection and queries | Node.js + Postgres URL |
| `sqlite-local` | Stdio | Query a local SQLite database file | Python `uv` (`uvx`) |
| `remote-docs-http` | Streamable HTTP | Connect to a hosted remote MCP server | HTTPS endpoint URL |

## Quick Setup

1. Copy only the servers you actually need from `mcp_config.example.json` into your global `~/.gemini/config/mcp_config.json` (merge inside the `"mcpServers"` object if the file already exists).
2. Replace every placeholder path and credential (`YOUR_GITHUB_PAT_HERE`, `YOUR_DB_PASSWORD`, `/absolute/path/to/...`).
3. Verify the connection in Antigravity IDE via **Additional Options (`...`) > MCP Servers** and confirm the server shows as connected with its tools listed.

## Security Best Practices

- **Never commit real tokens**: Keep live `mcp_config.json` files in your local `~/.gemini/config/` directory, never inside a public git repository.
- **Least-privilege credentials**:
  - Give database MCP servers a dedicated **read-only** database role (`SELECT` only).
  - Scope GitHub Personal Access Tokens to the minimum required repositories and permissions.
  - Restrict `filesystem` roots to a single project folder rather than `/` or your entire home directory.
- **Keep toolsets lean**: Enable only the MCP servers you actively use so tool schemas do not consume unnecessary context tokens.
