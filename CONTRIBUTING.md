# Contributing to Antigravity Agents Playbook

Thank you for helping make **antigravity-agents-playbook** a high-signal, plug-and-play resource for Google Antigravity IDE users.

## What You Can Contribute

- **Rules (`.agents/rules/`)**: Focused, token-efficient engineering guardrails for specific languages, frameworks, infrastructure, or quality domains.
- **Workflows (`.agents/workflows/`)**: Repeatable step-by-step runbooks for testing, debugging, migrations, security audits, or release hygiene.
- **MCP Examples (`mcp-examples/`)**: Real-world Stdio or Streamable HTTP server entries using placeholder credentials only.
- **Documentation & Translations (`docs/`)**: Improvements or new language translations of the main README.

## Quality Standards

Every pull request must satisfy these checks before merge:

1. **Concrete & Actionable**: Prefer verifiable constraints and step-by-step procedures over vague advice ("write good code").
2. **Token-Efficient**: Keep each rule well under Antigravity's `24 KB` per-file cap (aim for `1.5–4 KB` per rule).
3. **Appropriate Trigger Mode**:
   - Use `trigger: always_on` only for universal guardrails (e.g. architecture, security).
   - Use `trigger: model_decision` with a precise `description` for stack-specific or situational rules (e.g. Docker, frontend styling, SQL).
4. **Valid Frontmatter & Schema**:
   - Rules must include `trigger` and `description` in YAML frontmatter.
   - Workflows must include `name` and `description` in YAML frontmatter.
   - JSON examples must be strictly valid JSON (no trailing commas or comments) matching Antigravity's `mcpServers` schema.
5. **Zero Real Secrets**: Never commit real API keys, tokens, personal paths, or internal hostnames. Always use clear placeholders (e.g. `YOUR_API_KEY_HERE`).
6. **Keep Catalogs Synced**: When adding or renaming a playbook file, update the catalog tables in `README.md` (and note if translations in `docs/` need an update).

## Submission Workflow

1. **Open an Issue First (Optional for Small Fixes)**: For new playbooks, use the [Submit New Playbook](./.github/ISSUE_TEMPLATE/submit-new-playbook.md) template to align on scope and naming.
2. **Fork & Branch**:
   ```bash
   git checkout -b feat/add-<playbook-name>
   ```
3. **Follow Naming Conventions**:
   - Rules: `NN-kebab-case-topic.md` (two-digit prefix for ordering, e.g. `05-postgres-schema-guard.md`).
   - Workflows: `kebab-case-action.md` (e.g. `pr-security-review.md`).
4. **Test Locally**: Drop the file into a real project's `.agents/` folder and verify that Google Antigravity IDE discovers and follows it as intended.
5. **Commit Using Conventional Commits**:
   - Example: `feat(rules): add postgres schema and migration guardrail`
   - Example: `docs(ja): sync Japanese README catalog with new workflows`
6. **Open a Pull Request**: Describe the problem your playbook solves, how you tested it, and any trade-offs.

## Code of Conduct

Be constructive, direct, and respectful in issues and code reviews. Critique ideas and instructions, not contributors.
