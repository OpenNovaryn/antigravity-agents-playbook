# Antigravity Agents Playbook

[![Validate Playbook Repository](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml/badge.svg)](https://github.com/OpenNovaryn/antigravity-agents-playbook/actions/workflows/validate-repo.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](../LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](../CONTRIBUTING.md)

[English](../README.md) | [Tiếng Việt](./README.vi.md) | [简体中文](./README.zh.md) | [日本語](./README.ja.md) | **Español**

Una colección práctica, ligera y lista para usar de reglas `.agents`, flujos de trabajo (workflows) y plantillas de configuración MCP diseñadas específicamente para **Google Antigravity IDE**.

Clona el repositorio y copia cualquier regla o flujo de trabajo dentro del directorio `.agents/` de tu proyecto para reforzar una arquitectura limpia, prevenir filtraciones de secretos, endurecer despliegues en Docker/VPS, diseñar interfaces en modo oscuro cuidadas y estandarizar las tareas de ingeniería diarias.

---

## Instalación Rápida en Una Línea (One-Line Quick Install)

Instala cualquier regla, workflow o la colección completa en segundos usando los scripts sin dependencias en [`scripts/`](../scripts/install.sh). Los archivos existentes se omiten de forma segura (o piden confirmación) a menos que pases `--force` / `-Force`.

### Linux / macOS / WSL (Bash)

```bash
# Clonar e instalar todo el catálogo en tu proyecto
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git && ./antigravity-agents-playbook/scripts/install.sh --all --target /ruta/a/tu-proyecto

# O elegir reglas y workflows específicos
./antigravity-agents-playbook/scripts/install.sh \
  --rule 02-security-and-secrets-guard \
  --rule 06-database-and-migration-safety \
  --workflow pr-security-review \
  --target /ruta/a/tu-proyecto

# O instalar directamente sin conservar un clon local
curl -fsSL https://raw.githubusercontent.com/OpenNovaryn/antigravity-agents-playbook/main/scripts/install.sh | bash -s -- --all --target .
```

### Windows (PowerShell)

```powershell
# Clonar e instalar todo el catálogo en tu proyecto
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git; .\antigravity-agents-playbook\scripts\install.ps1 -All -Target C:\ruta\a\tu-proyecto

# O elegir reglas y workflows específicos
.\antigravity-agents-playbook\scripts\install.ps1 `
  -Rule 02-security-and-secrets-guard,06-database-and-migration-safety `
  -Workflow pr-security-review `
  -Target C:\ruta\a\tu-proyecto

# Previsualizar sin escribir (-DryRun) o sobrescribir (-Force)
.\antigravity-agents-playbook\scripts\install.ps1 -All -Target . -DryRun
```

### Configurar servidores MCP

Consulta [mcp-examples/README.md](../mcp-examples/README.md) y combina los servidores que necesites desde [mcp-examples/mcp_config.example.json](../mcp-examples/mcp_config.example.json) en tu archivo global de Antigravity (`~/.gemini/config/mcp_config.json` en macOS/Linux o `%USERPROFILE%\.gemini\config\mcp_config.json` en Windows).

---

## Catálogo de Playbooks

### Reglas (`.agents/rules/`)

| Archivo | Modo de Activación | Propósito |
| :--- | :--- | :--- |
| [01-clean-code-architecture.md](../.agents/rules/01-clean-code-architecture.md) | `always_on` | Arquitectura modular, tipado estricto, manejo explícito de errores y cambios quirúrgicos |
| [02-security-and-secrets-guard.md](../.agents/rules/02-security-and-secrets-guard.md) | `always_on` | Prevención de fugas de secretos, defensa contra inyección SQL/comandos/XSS y valores seguros por defecto |
| [03-docker-and-vps-optimization.md](../.agents/rules/03-docker-and-vps-optimization.md) | `model_decision` | Dockerfiles multi-etapa, contenedores sin root, límites de recursos, rotación de logs y endurecimiento de VPS Linux |
| [04-frontend-ui-darkmode.md](../.agents/rules/04-frontend-ui-darkmode.md) | `model_decision` | Tokens de diseño semánticos, paletas dark-mode conformes a WCAG AA, cambio de tema sin parpadeo (zero-FOUC) y estados accesibles |
| [05-api-rate-limit-and-error-handling.md](../.agents/rules/05-api-rate-limit-and-error-handling.md) | `model_decision` | Timeouts obligatorios, reintentos con backoff exponencial y jitter, respeto de `Retry-After` y respuestas de error estructuradas |
| [06-database-and-migration-safety.md](../.agents/rules/06-database-and-migration-safety.md) | `model_decision` | Consultas parametrizadas, notas obligatorias de backup/rollback ante migraciones destructivas, patrón expand-and-contract y revisión de índices |

### Flujos de Trabajo (`.agents/workflows/`)

| Archivo | Propósito |
| :--- | :--- |
| [auto-unit-test-generator.md](../.agents/workflows/auto-unit-test-generator.md) | Detecta el framework de pruebas del proyecto, genera tests unitarios deterministas (casos válidos, límites y errores) y verifica su ejecución |
| [git-conventional-commit.md](../.agents/workflows/git-conventional-commit.md) | Audita los cambios en stage en busca de secretos o alcances mezclados y redacta commits bajo Conventional Commits 1.0.0 |
| [bug-root-cause-analyzer.md](../.agents/workflows/bug-root-cause-analyzer.md) | Reproduce fallos, valida hipótesis falsables, aísla la causa raíz y aplica correcciones mínimas con test de regresión |
| [refactor-legacy-module.md](../.agents/workflows/refactor-legacy-module.md) | Bloquea el comportamiento actual con pruebas de caracterización y refactoriza en pasos pequeños verificables |
| [pr-security-review.md](../.agents/workflows/pr-security-review.md) | Auditoría paso a paso de un git diff o PR para detectar secretos, inyección, fallos de autenticación/autorización y riesgos de dependencias |
| [release-changelog-generator.md](../.agents/workflows/release-changelog-generator.md) | Analiza los commits desde la última etiqueta, calcula el salto SemVer y actualiza `CHANGELOG.md` con notas claras |

### Scripts de Instalación (`scripts/`)

| Archivo | Plataforma | Propósito |
| :--- | :--- | :--- |
| [install.sh](../scripts/install.sh) | Linux / macOS / WSL | Instalador Bash sin dependencias con `--rule`, `--workflow`, `--all`, `--target`, `--force`, `--dry-run` y `--list` |
| [install.ps1](../scripts/install.ps1) | Windows (PowerShell) | Instalador PowerShell nativo con `-Rule`, `-Workflow`, `-All`, `-Target`, `-Force`, `-DryRun` y `-List` |

### Ejemplos MCP (`mcp-examples/`)

| Archivo | Propósito |
| :--- | :--- |
| [mcp_config.example.json](../mcp-examples/mcp_config.example.json) | Plantilla válida de `mcp_config.json` para Stdio (`filesystem`, `github`, `postgres`, `sqlite`) y Streamable HTTP |
| [README.md](../mcp-examples/README.md) | Guía de instalación, reglas de transporte (Stdio frente a Streamable HTTP) y lista de seguridad de mínimo privilegio |

---

## Cómo carga Google Antigravity estos archivos

- **Descubrimiento automático del workspace**: Antigravity recorre desde tu directorio de trabajo actual hasta la raíz del repositorio Git y carga las reglas desde `.agents/rules/*.md` (junto con `GEMINI.md` / `AGENTS.md`).
- **Divulgación progresiva**: Las reglas con `trigger: always_on` se cargan siempre; las marcadas con `trigger: model_decision` solo se inyectan cuando la tarea las requiere, cuidando el presupuesto de contexto.
- **Control de tamaño**: Cada regla se mantiene compacta, muy por debajo del límite de `24 KB` por archivo y el presupuesto global de `20,000` tokens para reglas en Antigravity.
- **Compatibilidad con Skills**: Las versiones recientes de Antigravity también admiten skills multiarchivo en `.agents/skills/<name>/SKILL.md`. Cada workflow en `.agents/workflows/` incluye encabezados YAML estándar `name` y `description` para usarlo tal cual o migrarlo fácilmente a Skills.

---

## Contribuciones, Cambios y Licencia

¡Las contribuciones son bienvenidas! Lee [CONTRIBUTING.md](../CONTRIBUTING.md), reporta fallos mediante [Bug Report](../.github/ISSUE_TEMPLATE/bug-report.md), propón mejoras con [Submit New Playbook](../.github/ISSUE_TEMPLATE/submit-new-playbook.md) y consulta el historial en [CHANGELOG.md](../CHANGELOG.md).

Distribuido bajo la [Licencia MIT](../LICENSE) (2026).
