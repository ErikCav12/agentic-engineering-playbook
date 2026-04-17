---
name: systematic-debug
description: "Systematic four-phase debugging methodology. Investigate root cause before writing any fix. Use when the user says /systematic-debug, 'debug this', 'why is this broken', 'find the bug', 'this isn't working', 'help me debug', 'investigate this error', 'root cause', or any request to diagnose and fix a code issue. Also triggers on error messages, stack traces, or 'it works locally but not in production'. Enforces: no fixes without root cause investigation first."
---

# Systematic Debug

Four-phase debugging: investigate root cause before writing any fix.

```
1. INVESTIGATE ──→ 2. COMPARE ──→ 3. HYPOTHESISE ──→ 4. FIX
│                   │               │                   │
│ Reproduce &       │ Find working  │ One variable      │ Test captures
│ trace backward    │ code, diff    │ at a time         │ bug, then fix
```

**Rule: No fixes without root cause investigation first.**

## Phase 1: Investigate Root Cause

1. **Read the full error** — stack trace, error message, logs. Identify the exact line where the error originates, not where the symptom appears
2. **Reproduce consistently** — find the minimal steps that trigger the bug every time. If it can't be reproduced, gather more data before proceeding
3. **Trace backward** — from the error site, walk up the call stack. At each frame ask: "Is the input to this function what I expect?"
4. **Check recent changes** — `git log --oneline -20` and `git diff HEAD~5` to see what changed recently. Most bugs live in recent commits
5. **Narrow the scope** — use binary search (comment out half the code, bisect commits) to isolate the fault to the smallest possible area

### Investigation Checklist

```
□ Can I reproduce the bug reliably?
□ Do I know the exact line where behaviour diverges from expectation?
□ Have I checked recent changes (git log/diff)?
□ Have I read the actual error message (not just the summary)?
□ Have I checked the inputs to the failing function?
```

Do not proceed to Phase 2 until at least 3 of 5 are checked.

## Phase 2: Pattern Analysis

1. **Find working code** — locate a similar feature, endpoint, or component that works correctly
2. **Diff systematically** — compare the working and broken code side by side. Focus on:
   - Import differences
   - Configuration differences
   - Order of operations
   - Error handling differences
   - Type mismatches
3. **Check dependencies** — version mismatches, missing peer dependencies, environment variables not set

## Phase 3: Hypothesise and Test

Apply scientific method — one variable at a time:

1. **State the hypothesis** clearly: "The bug occurs because X is null when Y expects a string"
2. **Predict the outcome** of a specific change before making it
3. **Make one change** — never change multiple things simultaneously
4. **Verify the prediction** — did the result match? If not, revert and form a new hypothesis
5. **If stuck after 3 failed hypotheses** — re-examine Phase 1 findings. The root cause analysis may be wrong

### Hypothesis Log

Track each attempt:

```
Hypothesis: [what you think is wrong]
Test: [what you'll change]
Prediction: [expected result]
Result: [actual result]
Verdict: [confirmed / refuted]
```

## Phase 4: Implement Fix

1. **Write a test that captures the bug** — this test must fail before the fix and pass after
2. **Implement the minimal fix** — change only what is necessary to address the root cause
3. **Run the failing test** — confirm it now passes
4. **Run the full test suite** — confirm no regressions
5. **Document the root cause** in the commit message — future readers need to know *why*, not just *what*

## Escalation Signals

Stop and reassess if you see these patterns — they indicate the problem may be architectural, not a simple bug:

- Fix in one place breaks something in another (action at a distance)
- The same bug keeps recurring in different forms
- The fix requires modifying more than 3 files
- You can't explain the root cause in one sentence
- The bug only appears under specific timing/ordering conditions (likely a race condition)

## Anti-Patterns

- "Quick fix now, investigate later" — the investigation never happens
- Changing multiple things at once and hoping one of them works
- Fixing the symptom location instead of the root cause
- Assuming the bug is in the code you just wrote (it might be in the code you're calling)
- Debugging by adding print statements everywhere instead of reading the stack trace
- Reverting to a known-good state without understanding what broke
