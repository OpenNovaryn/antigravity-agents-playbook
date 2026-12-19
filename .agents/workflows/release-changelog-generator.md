---
name: release-changelog-generator
description: Analyze git commit history since the last tag, determine the next SemVer version, and update CHANGELOG.md with clean release notes.
---

# Release Changelog Generator

Use this workflow to prepare accurate, human-readable release notes and update `CHANGELOG.md` from real git history.

## Inputs
- Target release version (e.g. `v2.0.0`) or let the workflow recommend a SemVer bump based on commits since the previous tag.
- Optional base tag / commit ref (defaults to the latest git tag).

## Step-by-Step Execution

### 1. Inspect Git Tags & Commit History
- Find the latest reachable tag: `git describe --tags --abbrev=0` (if no tag exists yet, inspect full commit history from root).
- List commits since the last tag:
  - `git log <last-tag>..HEAD --pretty=format:"%h %s"`
  - `git log <last-tag>..HEAD --stat`
- Read any existing `CHANGELOG.md` to match its exact heading format, date style (`YYYY-MM-DD`), and link footer conventions (Keep a Changelog format).

### 2. Determine SemVer Bump (If Not Explicitly Provided)
Analyze commits using Semantic Versioning 2.0.0:
- **MAJOR (`X.0.0`)**: Any commit with `!:` or a `BREAKING CHANGE:` footer, or documented incompatible API/layout change.
- **MINOR (`0.X.0`)**: New backwards-compatible features (`feat:`) without breaking changes.
- **PATCH (`0.0.X`)**: Backwards-compatible fixes, performance tweaks, or maintenance (`fix:`, `perf:`, `refactor:`, `docs:`).

If the commit history contains ambiguous or non-conventional messages, inspect the actual diffs before categorizing—never guess what changed.

### 3. Group & Edit Release Notes for Humans
Group entries under standard Keep a Changelog headings (omit empty sections):
- `### Breaking Changes` (always first if present, with migration notes)
- `### Added` (`feat`)
- `### Changed` (`refactor`, `perf`, behavioral updates)
- `### Fixed` (`fix`)
- `### Security` (security fixes and hardening)
- `### Documentation / CI` (notable doc, script, or tooling updates)

Writing standards:
- Rewrite raw commit noise into concise, outcome-focused bullet points describing impact for users/maintainers.
- Deduplicate revert pairs, merge commits, and trivial typo fixups.
- Reference PR numbers or short commit hashes when helpful.

### 4. Update `CHANGELOG.md` & Verify
- Insert the new release section (`## [X.Y.Z] - YYYY-MM-DD`) at the top of `CHANGELOG.md` (below `[Unreleased]` if present).
- Verify all file paths, version headers, and comparison links are accurate.
- Do **not** run `git tag` or `git push` automatically unless the user explicitly asks; instead present the exact release commands to review and run.

## Expected Output
Provide:
1. Recommended (or applied) SemVer version and rationale.
2. Summary of changes written to `CHANGELOG.md`.
3. Copy-pasteable Git commands to commit, create an annotated tag (`git tag -a vX.Y.Z -m "..."`), and push the release.
