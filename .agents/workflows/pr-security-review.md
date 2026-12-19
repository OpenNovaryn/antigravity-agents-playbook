---
name: pr-security-review
description: Audit a pull request or git diff step-by-step for leaked secrets, injection vulnerabilities, auth/authz bypasses, unsafe defaults, and supply-chain risks.
---

# Pull Request Security Review

Use this workflow to perform a focused, evidence-based security audit of a pull request, branch diff, or staged changes before merge.

## Inputs
- Base branch / commit range (e.g. `main...HEAD`), PR number, or staged diff (`git diff --staged`).

## Step-by-Step Audit

### 1. Gather Full Diff & Context
- Inspect the changed file list and diff (`git diff --stat <base>...HEAD` and `git diff <base>...HEAD`).
- Read surrounding functions/middleware for security-sensitive files (auth handlers, API routes, DB queries, shell wrappers, IaC/Dockerfiles, CI workflows)—never review security hunks in total isolation.

### 2. Secrets & Sensitive Data Exposure
- Scan every added/modified line for:
  - Hardcoded API keys, bearer tokens, private keys, database passwords, webhook secrets, or `.env` files.
  - Logging statements leaking `Authorization` headers, cookies, session tokens, passwords, or PII.
  - Verbose error handlers returning stack traces or raw database errors to external clients.

### 3. Input Validation & Injection Risks
- **SQL / NoSQL**: Verify all queries use parameterized bindings; flag string concatenation, raw query helpers, or unvalidated dynamic `ORDER BY`/filter keys.
- **Command / Code Injection**: Check subprocess calls, `exec`/`spawn`, template engines, and deserializers (`eval`, `yaml.load`, `pickle`, `innerHTML`).
- **Path Traversal & SSRF**: Confirm file paths are resolved and jailed under an allowed root, and user-supplied URLs block loopback/private metadata IPs (`127.0.0.1`, `169.254.169.254`, RFC 1918 ranges).

### 4. Authentication, Authorization & Business Logic
- Verify every new or modified state-changing or sensitive endpoint enforces:
  1. **Authentication** (valid session/JWT verified server-side).
  2. **Authorization / Ownership** (IDOR/BOLA check confirming the caller owns or has role permission for the target resource ID).
  3. **Mass Assignment Protection** (explicit allowlist of writable fields—preventing callers from setting `role`, `isAdmin`, `ownerId`, or `balance`).
- Check CORS, cookie flags (`HttpOnly`, `Secure`, `SameSite`), CSRF protection, and rate limits on auth endpoints.

### 5. Dependencies, CI & Infrastructure Risks
- Inspect lockfile and manifest changes (`package.json`, `requirements.txt`, `go.mod`, `Cargo.toml`) for typosquatted, unpinned, or unnecessary new packages.
- Check GitHub Actions / CI workflows for untrusted `pull_request_target` script injection or overly broad `permissions: write-all`.
- Check Dockerfiles and deploy configs for root execution, exposed internal DB ports, or disabled TLS verification.

## Output Format (Security Audit Report)
Rank findings by severity (**Critical**, **High**, **Medium**, **Low / Hardening**):
1. **Merge Verdict**: `Approve`, `Approve with minor hardening`, or `Request Changes (Blocking Issues Found)`.
2. **Findings**: For each issue include `Severity`, `File & Line`, `Exploit Scenario`, and `Concrete Remediation`.
3. **Areas Audited & Clear**: Brief list of checked categories with no issues found, plus any blind spots not visible in the diff.
