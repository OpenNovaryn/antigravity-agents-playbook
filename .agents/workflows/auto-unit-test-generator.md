---
name: auto-unit-test-generator
description: Analyze a target file or module, generate deterministic unit tests matching the repository's test framework, and verify all tests pass.
---

# Auto Unit Test Generator

Use this workflow to generate high-signal, deterministic unit tests for a target module, function, or recently modified diff.

## Inputs
- Target file path(s), symbol name(s), or `git diff` scope provided by the user.

## Step-by-Step Execution

### 1. Discover Test Setup & Conventions
- Inspect the repository's manifest (`package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `CMakeLists.txt`, etc.) to identify the existing test runner and assertion library (`vitest`, `jest`, `pytest`, `go test`, `cargo test`, etc.).
- Read 1–2 existing test files in the project to match file placement (`__tests__/`, `*.test.*`, `tests/`), naming conventions, fixtures, and mocking patterns.
- Do not install a new test framework when one is already configured.

### 2. Inspect Target Behavior & Boundaries
- Read the target module thoroughly, including its imports, types, invariants, error paths, and side effects.
- List all public functions/methods and build a concise test matrix covering:
  1. **Happy paths**: representative valid inputs and expected return values/state transitions.
  2. **Boundary conditions**: empty collections, zero/negative numbers, max limits, off-by-one edges, `null`/`undefined`/`None`.
  3. **Error & failure paths**: invalid input rejection, thrown exceptions, non-OK responses, timeout/retry handling.
  4. **State & idempotency**: repeated calls, ordering sensitivity, cleanup guarantees.

### 3. Write Deterministic, Isolated Tests
- Follow Arrange–Act–Assert structure with descriptive test names explaining the behavior under test.
- Mock or stub external boundaries (network calls, clocks, randomness, filesystem I/O) so tests are fast, offline, and never flaky.
- Test observable behavior and contracts rather than brittle private implementation details.
- Never silently weaken assertions or add `skip` just to make a failing test pass.

### 4. Run & Verify
- Execute the repository's test command targeting the new/updated test file first, then run the full relevant test suite to confirm no regressions.
- If a test fails:
  - Determine whether the bug is in the test setup or in the production code.
  - Fix test setup issues immediately; if a genuine production bug is uncovered, report it clearly with the failing test case instead of hiding it.

## Expected Output
Provide a concise summary containing:
1. Test file(s) created or updated.
2. Scenarios covered (happy, boundary, error paths).
3. Exact test command run and real exit code / pass count.
4. Any uncovered production bugs or untestable seams requiring refactoring.
