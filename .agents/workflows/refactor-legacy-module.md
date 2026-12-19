---
name: refactor-legacy-module
description: Safely refactor a complex or legacy module in small, behavior-preserving steps backed by characterization tests.
---

# Refactor Legacy Module

Use this workflow to clean up tangled, high-complexity, or legacy code without breaking existing callers or introducing silent regressions.

## Guardrails
- **Behavior-Preserving First**: Do not mix feature additions or bug-behavior changes into a structural refactor unless the user explicitly approves changing behavior.
- **Small Verifiable Steps**: Never rewrite an entire legacy module in one giant unverified edit.

## Step-by-Step Execution

### 1. Map the Blast Radius & Public Contract
- Read the target module completely and search the codebase for every caller, import, and dependency.
- Document the module's external contract: exported symbols, function signatures, return shapes, thrown error types, and observable side effects (DB writes, events, global state).
- Flag any hidden coupling (shared mutable globals, implicit ordering, reflection/dynamic calls).

### 2. Lock Current Behavior (Safety Net)
- Run the existing test suite, type-checker, and linter to capture a clean baseline.
- If the target module lacks test coverage, write **characterization tests** covering its current inputs, outputs, and edge cases *before* changing production code.
- Confirm the baseline suite passes cleanly.

### 3. Plan Incremental Refactoring Seams
Identify concrete structural issues and order the steps from lowest risk to highest leverage:
- Extract pure helper functions from deeply nested or mixed-concern blocks.
- Separate I/O and persistence from domain calculations.
- Replace magic constants, duplicated branches, and unclear names with explicit types and domain identifiers.
- Eliminate dead code and unreachable branches.

### 4. Execute One Seam at a Time
For each planned step:
1. Make one focused, surgical edit.
2. Run type-checking, linting, and unit/characterization tests immediately.
3. Fix any regression before starting the next step.

### 5. Final Review & Handover
- Inspect `git diff --stat` and review every changed hunk to confirm public APIs remain intact and readability actually improved.
- Run the full relevant test suite and build command one final time.

## Expected Output
Deliver a concise refactoring report:
1. **Baseline & Safety Net**: Existing or newly added characterization tests confirming pre-refactor behavior.
2. **Structural Improvements**: What seams were extracted, simplified, or decoupled.
3. **Verification**: Exact build/lint/test commands run and their real exit codes.
4. **Deferred Follow-Ups**: Potential API improvements or bug fixes discovered during reading that were intentionally kept out of scope.
