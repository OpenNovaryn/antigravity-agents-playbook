---
name: bug-root-cause-analyzer
description: Perform systematic, evidence-backed root cause analysis for bugs, crashes, or regressions before proposing a minimal fix and regression test.
---

# Bug Root Cause Analyzer

Use this workflow when investigating an unexpected bug, test failure, crash, or production regression. Do not jump straight to patching symptoms.

## Step-by-Step Investigation

### 1. Capture & Reproduce
- Collect the exact error message, stack trace, log lines, input payload, and environment details (OS, runtime version, branch/commit).
- Reproduce the failure deterministically with the smallest possible command or test case.
- If the bug cannot be reproduced locally, state what is missing (data, env var, timing condition) and inspect logs/code paths systematically.

### 2. Narrow the Blast Radius
- Check recent commits touching the failing area (`git log -n 10 --oneline -- <path>`).
- Trace execution backward from the failure point to where invalid state first enters the system.
- Identify the boundary where actual behavior diverges from expected behavior.

### 3. Form & Test Falsifiable Hypotheses
- List 2–3 concrete hypotheses explaining the observed failure.
- For each hypothesis, name the specific evidence (code inspection, log output, targeted test, or debugger/print check) that confirms or refutes it.
- Distinguish clearly between:
  - **Trigger**: the input or sequence that exposes the issue.
  - **Symptom**: the visible crash, wrong output, or error code.
  - **Root Cause**: the underlying defect in logic, state management, concurrency, or contract assumptions.

### 4. Design a Minimal Fix & Regression Test
- Propose the smallest change that eliminates the root cause without breaking callers or hiding errors.
- Check sibling code paths for the exact same defect pattern.
- Write a regression test that **fails before the fix** and **passes after the fix**.

### 5. Verify Fix End-to-End
- Apply the fix and run both the new regression test and the surrounding test suite.
- Verify no temporary debug instrumentation remains in the working tree.

## Output Format (RCA Report)
Present findings in this structure:
1. **Summary**: One-sentence statement of the bug and its confirmed root cause.
2. **Evidence**: Exact file paths, line references, commands, and observed outputs that proved the root cause.
3. **Fix Applied (or Proposed)**: Minimal code change and why it solves the underlying issue.
4. **Verification**: Regression test added, test commands executed, and actual exit codes.
5. **Follow-Up Hardening** *(optional)*: Systemic improvements (e.g. stricter types, input validation, monitoring) kept separate from the minimal fix.
