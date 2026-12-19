---
name: git-conventional-commit
description: Inspect staged and unstaged git changes, check for accidental secrets or mixed scopes, and create clean Conventional Commits messages.
---

# Git Conventional Commit

Use this workflow to audit pending changes and craft accurate, atomic Conventional Commits messages.

## Pre-Flight Checks

### 1. Inspect Repository State
Run read-only git checks to understand the current diff and repository history:
- `git status --short`
- `git diff --staged --stat` and `git diff --staged`
- `git log -n 10 --oneline` (to match existing scope naming and commit conventions)

If nothing is staged yet, inspect unstaged changes (`git diff --stat`) and ask or confirm which files belong in this commit before staging.

### 2. Safety & Scope Audit
Before drafting the commit message, verify:
- **No Secrets**: Scan the staged diff for API keys, tokens, passwords, `.env` files, or private keys. Abort and warn the user immediately if any are present.
- **No Leftover Debug Noise**: Flag stray `console.log`, `print()`, commented-out code, or temporary files.
- **Atomic Scope**: If staged changes mix unrelated concerns (e.g. a bug fix plus an unrelated formatting sweep or new feature), recommend splitting them into separate atomic commits.

## Drafting the Commit Message

### 3. Follow the Conventional Commits 1.0.0 Spec
Format:
```text
<type>(<optional-scope>): <short imperative summary>

<optional body explaining WHY the change was made and key trade-offs>

<optional footer: BREAKING CHANGE: ... or Refs: #123>
```

Allowed `<type>` values:
- `feat`: new user-facing capability or API
- `fix`: bug fix
- `refactor`: structural code change without altering external behavior
- `perf`: measurable performance improvement
- `test`: adding or updating tests only
- `docs`: documentation-only changes
- `build`: build system, bundler, or dependency changes
- `ci`: CI/CD workflow or pipeline changes
- `chore`: routine maintenance not modifying `src` or `test`

Style rules:
- Use lowercase imperative mood in the subject (`add`, `fix`, `remove`, not `added` or `fixes`).
- Keep the header line at or under 72 characters with no trailing period.
- Add `!` after `<type>(<scope>)` and a `BREAKING CHANGE:` footer if public contracts break.
- Use the body to explain *why* and any non-obvious constraints, not to restate line-by-line diffs.

## Execution

### 4. Commit & Verify
- Present the proposed commit message and staged file list.
- Commit with `git commit -m "<header>" -m "<body>"` (or a commit message file for multi-line messages).
- Run `git log -n 1 --stat` to confirm the commit succeeded cleanly.
- Never run `git push`, `git commit --amend`, or `--no-verify` unless the user explicitly asks.
