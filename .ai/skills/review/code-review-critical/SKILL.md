---
name: code-review-critical
description: Adversarial code review — find what will break. Use when reviewing critical code before merging, after significant changes, or when you need confidence that a feature won't break in production. Goes beyond standard review to actively hunt for bugs, race conditions, contract mismatches, and failure modes.
---

# Adversarial Code Review

Find what WILL break — not style nits, not "could be improved" suggestions, but real bugs, race conditions, edge cases, and failures.

**Usage:** `/code-review-critical [scope]` — where scope describes what to review (e.g. "Phase A1 changes", "the new auth flow", "PR #42", a specific file path, or omit for auto-detection of recent changes)

## Phase 1: Identify Scope

Determine which files to review:

1. **If scope is a PR number** — use `gh pr diff <number>` to get changed files
2. **If scope is a file/directory path** — review those files directly
3. **If scope is a description** (e.g. "the SSE streaming code") — use Grep/Glob to find relevant files
4. **If no scope provided** — run `git diff --name-only HEAD~1` or `git diff --name-only main` to find recent changes

Read ALL files in scope. Also read files they import/depend on — contract mismatches live at boundaries.

## Phase 2: Run Automated Checks

Before manual analysis, run the toolchain to catch obvious issues:

**Detect stack and run:**

**Python (if `pyproject.toml` or `setup.py` exists):**
```
ruff check . 2>/dev/null || true
python -m pytest tests/ -x 2>/dev/null || true
```

**JavaScript/TypeScript (if `package.json` exists):**
```
npx tsc --noEmit 2>/dev/null || true
npm test 2>/dev/null || npx vitest run 2>/dev/null || true
```

**Dependency vulnerabilities (if applicable):**
```
pip audit 2>/dev/null || npm audit 2>/dev/null || true
```

Report any failures — they often reveal real bugs before manual analysis begins.

## Phase 3: Identify Attack Surface

For each file, classify the risk areas:

- **API boundaries** — request/response contracts, serialisation, status codes
- **Async operations** — race conditions, stale closures, cleanup on unmount
- **State management** — null/undefined paths, stale state, cross-component sync
- **Streaming/realtime** — partial data, reconnection, buffer overflow, protocol parsing
- **Error paths** — what happens when each external call fails?
- **Security** — injection, auth bypass, data exposure, OWASP top 10
- **Data integrity** — type coercion, schema drift, migration gaps
- **Dependencies** — new packages with known CVEs, pinned vs unpinned versions

## Phase 4: Adversarial Analysis

For each risk area, actively try to break it:

1. **Trace the data flow end-to-end** — from user action through every function to side effect. Does each boundary handle the actual shape of data it receives?
2. **Enumerate failure modes** — network down, 4xx, 5xx, timeout, malformed response, empty response, partial response. Is each handled?
3. **Check timing** — what if two things happen simultaneously? What if something happens faster/slower than expected? What if the user double-clicks?
4. **Check state transitions** — can the system reach an impossible state? Can it get stuck? Can a guard be bypassed by direct navigation?
5. **Read the backend contracts** — if reviewing frontend, read the actual backend route handlers and schemas. If reviewing backend, read the frontend calls. Mismatches are the #1 source of production bugs.
6. **Check idempotency** — what happens if this endpoint/operation runs twice? Could a retry cause duplicate records, double charges, or corrupted state?

## Phase 5: Report

For each issue found, report:

| Field | Description |
|-------|-------------|
| **Severity** | `CRITICAL` (will crash/break in normal use), `HIGH` (will cause bad UX or data loss), `MEDIUM` (edge case that will bite someone) |
| **File:line** | Exact location of the bug |
| **What happens** | Concrete scenario — "User does X, then Y happens because Z" |
| **Fix** | Specific code change, not "consider handling this" |

### Severity Guidelines

- **CRITICAL** — Will crash, corrupt data, or completely break a feature in normal usage. Must fix before merge.
- **HIGH** — Will cause visible bad UX, memory leaks, security issues, or data inconsistency. Should fix before merge.
- **MEDIUM** — Edge case that will affect some users or degrade experience in specific scenarios. Fix soon after merge.

### What to Report

- Null/undefined dereferences
- Race conditions and stale closures
- Contract mismatches (frontend sends X, backend expects Y)
- Missing error handling that leads to stuck states
- Security vulnerabilities
- Resource leaks (listeners, timers, connections, memory)
- State bugs (impossible states, guards that don't guard)

### What NOT to Report

- Style preferences or formatting
- Missing tests (note: suggest test cases in a separate section if useful)
- "Could be improved" / "consider using" suggestions
- Performance optimisation opportunities (unless it's a real bottleneck)
- Missing documentation or comments

## Phase 6: Summary Table

End with a summary table sorted by severity:

```
| # | Severity | File | Bug (one-line) |
|---|----------|------|----------------|
```

Then a recommended fix order — what to fix first based on severity and dependency between fixes.

**Escalation:** For code quality and design principles, use `/craft`. For standard correctness review with test execution, use `/code-review`.

**Scope:** $ARGUMENTS
