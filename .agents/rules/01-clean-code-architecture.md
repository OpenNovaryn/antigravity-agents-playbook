---
trigger: always_on
description: Enforce clean, modular architecture, strict typing, explicit error handling, and surgical edits across all codebases.
---

# Clean Code & Architecture Guardrails

Follow these engineering standards whenever writing, modifying, or reviewing code.

## 1. Architectural Discipline
- **Single Responsibility**: Keep modules, classes, and functions focused on one clear job. Split files when they accumulate unrelated responsibilities rather than letting god-modules grow.
- **Composition Over Inheritance**: Prefer small composable functions, interfaces, or dependency injection over deep class hierarchies.
- **Explicit Boundaries**: Separate domain/business logic from transport (HTTP, CLI, UI) and persistence (DB, filesystem, network). Core logic should be testable without mocking an entire framework.
- **No Speculative Abstractions**: Do not create factories, wrappers, or generic base classes for a single call site. Wait until a real second use case exists.

## 2. Readability & Maintainability
- **Intent-Revealing Names**: Name variables, functions, and types after their domain meaning, not implementation artifacts (`invoiceTotalCents`, not `data2` or `temp`).
- **Flat Control Flow**: Use guard clauses and early returns to keep nesting depth at or below 3 levels.
- **Small Functions**: Prefer concise functions whose full logic fits in a single screen. Extract helpers only when they clarify intent or eliminate non-trivial duplication.
- **Signal-Only Comments**: Write comments to explain *why* (invariants, protocol quirks, workarounds, performance constraints), never *what* the code obviously does.

## 3. Types, State & Error Handling
- **Strict Typing**: Avoid `any`, untyped dicts/maps, or unchecked casts when a concrete type or schema can be defined.
- **Validate at Boundaries**: Validate and normalize untrusted inputs (user input, API payloads, files, environment variables) at the entry point, then pass typed, valid values inward.
- **Fail Loudly & Explicitly**: Never swallow exceptions with empty `catch`/`except` blocks. Propagate structured errors with actionable context, or handle specific expected failure cases cleanly.
- **Resource Safety**: Guarantee cleanup of files, sockets, database transactions, locks, and timers using language idioms (`try/finally`, `using`, `defer`, RAII, context managers).

## 4. Surgical Editing
- **Respect Existing Conventions**: Match the repository's formatter, naming style, folder layout, and dependency choices.
- **Minimal Diffs**: Change only what is needed to fulfill the task. Do not reformat unrelated code or opportunistically refactor untouched modules unless asked.
- **Leave No Dead Code**: Remove unused imports, variables, commented-out code blocks, and temporary debug logs before finishing.

## 5. Pre-Completion Verification
Before reporting a task complete:
1. Confirm the code compiles or type-checks cleanly.
2. Run relevant unit/integration tests and verify real exit codes.
3. Review the diff to ensure no unintended side effects, stubs, or TODO placeholders remain.
