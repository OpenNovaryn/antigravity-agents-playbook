---
trigger: model_decision
description: Apply when creating or modifying Dockerfiles, docker-compose files, reverse proxy configs, systemd units, or Linux VPS deployment setups.
---

# Docker & VPS Production Optimization

Apply these guidelines when writing container definitions, orchestration configs, or Linux VPS infrastructure files.

## 1. Dockerfile Best Practices
- **Multi-Stage Builds**: Separate build/compilation stages from the final runtime stage so compilers, build caches, and dev dependencies never ship in the production image.
- **Pinned, Minimal Base Images**: Pin explicit major.minor tags (or digests for critical services) using slim/alpine/distroless bases. Never use `:latest` in production Dockerfiles.
- **Optimal Layer Caching**: Copy dependency manifests (`package.json`, `lockfile`, `pyproject.toml`, `go.mod`, `Cargo.toml`) and install dependencies *before* copying application source code.
- **Non-Root Execution**: Create and switch to a dedicated non-root `USER` in the final runtime stage.
- **Clean Build Context**: Always pair a Dockerfile with a `.dockerignore` excluding `.git`, `node_modules`, `.venv`, `.env*`, build artifacts, and local logs.
- **Health Checks**: Define a lightweight `HEALTHCHECK` (or orchestrator probe) that checks actual service readiness without heavy overhead.

## 2. Docker Compose & Runtime Controls
- **Explicit Resource Limits**: Set memory and CPU limits/reservations (`deploy.resources.limits` or `mem_limit` / `cpus`) so a runaway container cannot OOM-kill the entire VPS.
- **Bounded Log Rotation**: Configure logging drivers (`json-file` with `max-size: "10m"` and `max-file: "3"`) to prevent unbounded container logs from filling the host disk.
- **Network Isolation**: Place databases, caches, and internal workers on an `internal` bridge network. Bind internal service ports to `127.0.0.1` (or do not publish them at all), never `0.0.0.0`.
- **Restart Policy & Graceful Shutdown**: Use `restart: unless-stopped`, handle `SIGTERM` cleanly (avoid shell-form `CMD` that swallows signals; use JSON exec-form `["..."]` or an init wrapper like `tini`), and flush connections on exit.

## 3. Linux VPS Hardening & Operations
- **Reverse Proxy & TLS**: Terminate HTTPS at a reverse proxy (Caddy or Nginx) with automatic certificate renewal, HTTP/2+, security headers, and gzip/brotli compression.
- **Host Firewall**: Default-deny inbound traffic (`ufw` or `nftables`), allowing only SSH (key-only auth, root password login disabled) and required web ports (`80`, `443`). Note that Docker can bypass UFW unless bound to `127.0.0.1` or explicitly configured.
- **Disk & Memory Hygiene**: Account for VPS resource ceilings — configure modest swap on small instances if appropriate, schedule periodic safe cleanup of dangling images (`docker image prune`), and store stateful volumes on backed-up host paths.
- **Zero-Surprise Deployments**: Keep environment-specific values in untracked `.env` files outside version control, run database migrations idempotently before traffic cutover, and document the rollback command.
