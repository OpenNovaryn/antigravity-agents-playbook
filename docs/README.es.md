# Antigravity Agents Playbook

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](../LICENSE)
[![IDE: Google Antigravity](https://img.shields.io/badge/IDE-Google%20Antigravity-4285F4.svg)](https://antigravity.google)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](../CONTRIBUTING.md)

[English](../README.md) | [Tiếng Việt](./README.vi.md) | [简体中文](./README.zh.md) | [日本語](./README.ja.md) | **Español**

Una colección práctica, ligera y lista para usar de reglas `.agents`, flujos de trabajo (workflows) y plantillas de configuración MCP diseñadas específicamente para **Google Antigravity IDE**.

Clona el repositorio y copia cualquier regla o flujo de trabajo dentro del directorio `.agents/` de tu proyecto para reforzar una arquitectura limpia, prevenir filtraciones de secretos, endurecer despliegues en Docker/VPS, diseñar interfaces en modo oscuro cuidadas y estandarizar las tareas de ingeniería diarias.

---

## Inicio Rápido

### Opción 1: Copiar toda la carpeta `.agents/` a tu proyecto

```bash
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git
cp -r antigravity-agents-playbook/.agents /ruta/a/tu-proyecto/
```

En Windows (PowerShell):

```powershell
git clone https://github.com/OpenNovaryn/antigravity-agents-playbook.git
Copy-Item -Recurse -Force .\antigravity-agents-playbook\.agents C:\ruta\a\tu-proyecto\
```

### Opción 2: Seleccionar reglas o workflows individuales

```bash
mkdir -p /ruta/a/tu-proyecto/.agents/rules
cp antigravity-agents-playbook/.agents/rules/02-security-and-secrets-guard.md \
   /ruta/a/tu-proyecto/.agents/rules/
```

### Opción 3: Configurar servidores MCP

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

### Flujos de Trabajo (`.agents/workflows/`)

| Archivo | Propósito |
| :--- | :--- |
| [auto-unit-test-generator.md](../.agents/workflows/auto-unit-test-generator.md) | Detecta el framework de pruebas del proyecto, genera tests unitarios deterministas (casos válidos, límites y errores) y verifica su ejecución |
| [git-conventional-commit.md](../.agents/workflows/git-conventional-commit.md) | Audita los cambios en stage en busca de secretos o alcances mezclados y redacta commits bajo Conventional Commits 1.0.0 |
| [bug-root-cause-analyzer.md](../.agents/workflows/bug-root-cause-analyzer.md) | Reproduce fallos, valida hipótesis falsables, aísla la causa raíz y aplica correcciones mínimas con test de regresión |
| [refactor-legacy-module.md](../.agents/workflows/refactor-legacy-module.md) | Bloquea el comportamiento actual con pruebas de caracterización y refactoriza en pasos pequeños verificables |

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

## Contribuciones y Licencia

¡Las contribuciones son bienvenidas! Lee [CONTRIBUTING.md](../CONTRIBUTING.md) o propón un nuevo playbook mediante la plantilla [Submit New Playbook](../.github/ISSUE_TEMPLATE/submit-new-playbook.md).

Distribuido bajo la [Licencia MIT](../LICENSE) (2026).
