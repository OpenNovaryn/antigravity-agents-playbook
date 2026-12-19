#!/usr/bin/env bash
set -euo pipefail

# Antigravity Agents Playbook Installer (Linux / macOS / WSL)
# Installs .agents rules and workflows into a target project directory.

REPO_URL="${PLAYBOOK_REPO_URL:-https://github.com/OpenNovaryn/antigravity-agents-playbook.git}"
REPO_BRANCH="${PLAYBOOK_REPO_BRANCH:-main}"

# Terminal colors (disabled when stdout is not a TTY or NO_COLOR is set)
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  C_RESET=$'\033[0m'
  C_BOLD=$'\033[1m'
  C_GREEN=$'\033[0;32m'
  C_YELLOW=$'\033[0;33m'
  C_RED=$'\033[0;31m'
  C_CYAN=$'\033[0;36m'
else
  C_RESET=""
  C_BOLD=""
  C_GREEN=""
  C_YELLOW=""
  C_RED=""
  C_CYAN=""
fi

info()    { printf "%s[info]%s %s\n" "$C_CYAN" "$C_RESET" "$*"; }
success() { printf "%s[ok]%s   %s\n" "$C_GREEN" "$C_RESET" "$*"; }
warn()    { printf "%s[skip]%s %s\n" "$C_YELLOW" "$C_RESET" "$*"; }
error()   { printf "%s[err]%s  %s\n" "$C_RED" "$C_RESET" "$*" >&2; }

usage() {
  cat <<EOF
${C_BOLD}Antigravity Agents Playbook Installer${C_RESET}

Usage:
  ./scripts/install.sh [OPTIONS]

Options:
  --rule <name>       Install a specific rule (repeatable, .md optional)
  --workflow <name>   Install a specific workflow (repeatable, .md optional)
  --all               Install all rules and workflows
  --all-rules         Install all rules
  --all-workflows     Install all workflows
  --target <path>     Target project root directory (default: current directory)
  --force             Overwrite existing files without prompting
  --dry-run           Preview actions without modifying any files
  --list              List all available rules and workflows
  -h, --help          Show this help message

Examples:
  ./scripts/install.sh --all --target /path/to/my-app
  ./scripts/install.sh --rule 02-security-and-secrets-guard --workflow pr-security-review
  ./scripts/install.sh --all --force
  ./scripts/install.sh --list
EOF
}

RULES=()
WORKFLOWS=()
INSTALL_ALL=0
INSTALL_ALL_RULES=0
INSTALL_ALL_WORKFLOWS=0
TARGET_DIR="."
FORCE=0
DRY_RUN=0
LIST_ONLY=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --rule)
      [[ $# -ge 2 ]] || { error "--rule requires a value"; exit 1; }
      RULES+=("$2")
      shift 2
      ;;
    --workflow)
      [[ $# -ge 2 ]] || { error "--workflow requires a value"; exit 1; }
      WORKFLOWS+=("$2")
      shift 2
      ;;
    --all)
      INSTALL_ALL=1
      shift
      ;;
    --all-rules)
      INSTALL_ALL_RULES=1
      shift
      ;;
    --all-workflows)
      INSTALL_ALL_WORKFLOWS=1
      shift
      ;;
    --target)
      [[ $# -ge 2 ]] || { error "--target requires a path"; exit 1; }
      TARGET_DIR="$2"
      shift 2
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --list)
      LIST_ONLY=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      error "Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

if [[ $LIST_ONLY -eq 0 && $INSTALL_ALL -eq 0 && $INSTALL_ALL_RULES -eq 0 && $INSTALL_ALL_WORKFLOWS -eq 0 && ${#RULES[@]} -eq 0 && ${#WORKFLOWS[@]} -eq 0 ]]; then
  error "No playbook selected. Pass --all, --rule <name>, --workflow <name>, or --list."
  usage
  exit 1
fi

TMP_DIR=""
cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

# Resolve playbook source: local clone if available, otherwise shallow clone into temp dir
SOURCE_ROOT=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  CANDIDATE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
  if [[ -d "$CANDIDATE_ROOT/.agents/rules" && -d "$CANDIDATE_ROOT/.agents/workflows" ]]; then
    SOURCE_ROOT="$CANDIDATE_ROOT"
  fi
fi

if [[ -z "$SOURCE_ROOT" ]]; then
  command -v git >/dev/null 2>&1 || { error "git is required when running outside a cloned repository."; exit 1; }
  TMP_DIR="$(mktemp -d)"
  info "Fetching playbooks from $REPO_URL ($REPO_BRANCH)..."
  git clone --depth 1 --branch "$REPO_BRANCH" --quiet "$REPO_URL" "$TMP_DIR/repo"
  SOURCE_ROOT="$TMP_DIR/repo"
fi

list_playbooks() {
  printf "%sAvailable Rules (.agents/rules/):%s\n" "$C_BOLD" "$C_RESET"
  for f in "$SOURCE_ROOT/.agents/rules"/*.md; do
    [[ -f "$f" ]] && printf "  - %s\n" "$(basename "$f" .md)"
  done
  printf "\n%sAvailable Workflows (.agents/workflows/):%s\n" "$C_BOLD" "$C_RESET"
  for f in "$SOURCE_ROOT/.agents/workflows"/*.md; do
    [[ -f "$f" ]] && printf "  - %s\n" "$(basename "$f" .md)"
  done
}

if [[ $LIST_ONLY -eq 1 ]]; then
  list_playbooks
  exit 0
fi

validate_name() {
  local name="$1"
  if [[ "$name" == *".."* || "$name" == *"/"* || "$name" == *"\\"* ]]; then
    error "Invalid playbook name (path separators not allowed): $name"
    exit 1
  fi
}

INSTALLED=0
SKIPPED=0
FAILED=0

copy_playbook() {
  local kind="$1"
  local raw_name="$2"
  validate_name "$raw_name"

  local filename="${raw_name%.md}.md"
  local src="$SOURCE_ROOT/.agents/$kind/$filename"
  local dst_dir="$TARGET_DIR/.agents/$kind"
  local dst="$dst_dir/$filename"

  if [[ ! -f "$src" ]]; then
    error "Not found in $kind: $raw_name (expected $filename)"
    FAILED=$((FAILED + 1))
    return
  fi

  if [[ -f "$dst" && $FORCE -eq 0 ]]; then
    if [[ $DRY_RUN -eq 1 ]]; then
      warn "[dry-run] Exists, would skip (use --force to overwrite): $dst"
      SKIPPED=$((SKIPPED + 1))
      return
    fi

    if [[ -t 0 ]]; then
      printf "%s[exists]%s %s already exists. Overwrite? [y/N] " "$C_YELLOW" "$C_RESET" "$dst"
      read -r reply
      case "$reply" in
        [yY]|[yY][eE][sS]) ;;
        *)
          warn "Kept existing file: $dst"
          SKIPPED=$((SKIPPED + 1))
          return
          ;;
      esac
    else
      warn "Exists, skipping (pass --force to overwrite): $dst"
      SKIPPED=$((SKIPPED + 1))
      return
    fi
  fi

  if [[ $DRY_RUN -eq 1 ]]; then
    info "[dry-run] Would install $kind/$filename -> $dst"
    INSTALLED=$((INSTALLED + 1))
    return
  fi

  mkdir -p "$dst_dir"
  cp "$src" "$dst"
  success "Installed $kind/$filename -> $dst"
  INSTALLED=$((INSTALLED + 1))
}

if [[ $INSTALL_ALL -eq 1 || $INSTALL_ALL_RULES -eq 1 ]]; then
  for f in "$SOURCE_ROOT/.agents/rules"/*.md; do
    [[ -f "$f" ]] && RULES+=("$(basename "$f" .md)")
  done
fi

if [[ $INSTALL_ALL -eq 1 || $INSTALL_ALL_WORKFLOWS -eq 1 ]]; then
  for f in "$SOURCE_ROOT/.agents/workflows"/*.md; do
    [[ -f "$f" ]] && WORKFLOWS+=("$(basename "$f" .md)")
  done
fi

# Deduplicate while preserving order
dedup_and_install() {
  local kind="$1"
  shift
  local seen=""
  local item
  for item in "$@"; do
    local key="|${item%.md}|"
    if [[ "$seen" != *"$key"* ]]; then
      seen="${seen}${key}"
      copy_playbook "$kind" "$item"
    fi
  done
}

if [[ ${#RULES[@]} -gt 0 ]]; then
  dedup_and_install "rules" "${RULES[@]}"
fi

if [[ ${#WORKFLOWS[@]} -gt 0 ]]; then
  dedup_and_install "workflows" "${WORKFLOWS[@]}"
fi

printf "\n%sSummary:%s %d installed, %d skipped, %d failed (target: %s)\n" \
  "$C_BOLD" "$C_RESET" "$INSTALLED" "$SKIPPED" "$FAILED" "$TARGET_DIR"

if [[ $FAILED -gt 0 ]]; then
  exit 1
fi
