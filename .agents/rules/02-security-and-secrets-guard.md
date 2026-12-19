---
trigger: always_on
description: Prevent secret leaks, injection vulnerabilities, insecure defaults, and unsafe dependency or shell operations.
---

# Security & Secrets Guard

Apply these security rules unconditionally across source code, configuration files, scripts, and terminal commands.

## 1. Secrets & Credentials Protection
- **Zero Hardcoded Secrets**: Never write API keys, tokens, passwords, private keys, JWT secrets, or connection strings with embedded credentials into source code, tests, docs, or example configs.
- **Use Environment Variables**: Read sensitive values from environment variables or a dedicated secret manager. Provide `.env.example` files with clearly fake placeholder values (e.g. `YOUR_API_KEY_HERE`).
- **Protect Sensitive Files**: Never print, dump, or copy the contents of `.env`, `*.pem`, `*.key`, `id_rsa`, `credentials.json`, or token caches into chat outputs, logs, or commits.
- **Gitignore Hygiene**: Verify that `.env`, `.env.local`, key files, and local credential stores are listed in `.gitignore` before staging changes.

## 2. Injection & Input Safety
- **SQL & NoSQL**: Always use parameterized queries or prepared statements. Never build queries via string concatenation or template interpolation with untrusted input.
- **Command Execution**: Avoid shell execution with user-controlled strings. When spawning subprocesses, pass an explicit argument array (`shell: false`) and strictly allowlist or validate inputs.
- **XSS & HTML Rendering**: Rely on framework auto-escaping. Avoid `dangerouslySetInnerHTML`, `innerHTML`, or raw template interpolation unless input is sanitized with a vetted sanitizer.
- **Path Traversal**: Normalize and resolve user-supplied file paths against a fixed base directory, and reject any resolved path that escapes that root.
- **Deserialization & Eval**: Never call `eval`, `new Function`, unsafe `yaml.load`, or untrusted `pickle`/binary deserialization on external data.

## 3. Authentication, Authorization & Transport
- **Server-Side Enforcement**: Never rely on client-side checks or hidden UI elements for access control. Enforce authentication and ownership/role checks on every protected backend endpoint.
- **Safe Cryptography**: Use standard, modern primitives (Argon2id/bcrypt/scrypt for passwords, CSPRNG for tokens, constant-time comparison for secrets/HMACs). Never invent custom crypto or use MD5/SHA-1 for security tokens.
- **Secure Defaults**: Configure strict CORS origins (avoid `*` with credentials), `HttpOnly` + `Secure` + `SameSite` session cookies, and rate limiting on auth endpoints.

## 4. Supply-Chain & Execution Guardrails
- **Verify Packages**: Do not invent package names or add unrequested dependencies. Prefer well-maintained packages and respect lockfiles.
- **No Blind Remote Execution**: Never recommend or run `curl ... | sh` or unverified remote scripts in project automation without checksum/signature verification.
- **Least Privilege**: Request only the minimum IAM scopes, database permissions (e.g. read-only where sufficient), and file permissions needed.

## 5. Stop-and-Warn Triggers
Immediately pause and alert the developer if you detect:
- A real credential or private key committed or staged in the repository.
- An endpoint exposing PII or mutating data without authentication/authorization.
- A requested change that disables TLS verification, CSRF protection, or security middleware in production code.
