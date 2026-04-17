---
name: code-review
description: "Standard code review with test execution. Use after implementation to verify correctness, check for common issues, run tests, and ensure code meets project conventions. Lighter than code-review-critical — covers quality, not adversarial attack."
---

# Code Review

Standard code review — verify correctness, run tests, check conventions.

**Usage:** `/code-review [scope]` — where scope is a PR number, file path, branch name, description of changes, or omit for auto-detection of recent changes.

## Phase 1: Identify Scope

Determine which files to review:

1. **PR number** — `gh pr diff <number>` to get changed files
2. **File/directory path** — review those files directly
3. **Branch name** — `git diff main...<branch> --name-only`
4. **Description** — Grep/Glob to find relevant files
5. **No scope** — `git diff --name-only HEAD~1` or `git diff --name-only main`

Read all changed files in full. Skim files they import if needed for context.

## Phase 2: Static Analysis

Detect the project stack and run the appropriate checks:

**If `pyproject.toml` or `setup.py` exists (Python):**
```
ruff check . 2>/dev/null || python -m flake8 . 2>/dev/null || true
python -m mypy . 2>/dev/null || true
```

**If `package.json` exists (JavaScript/TypeScript):**
```
npx tsc --noEmit 2>/dev/null || true
npx eslint . --ext .ts,.tsx 2>/dev/null || true
npx vite build 2>/dev/null || npm run build 2>/dev/null || true
```

**If both exist (fullstack):** run both sets from their respective directories.

Report any failures with exact error messages.

## Phase 3: Test Execution

Run relevant tests based on detected stack:

**Python:**
```
python -m pytest tests/ 2>/dev/null || true
```

**JavaScript/TypeScript:**
```
npm test 2>/dev/null || npx vitest run 2>/dev/null || true
```

If no tests exist for the changed code, note this as a gap (but don't block on it).

## Phase 4: Code Review

Review each changed file for:

### Correctness
- Does the code do what it claims to do?
- Are edge cases handled? (null, empty, undefined, zero, negative)
- Do types match across boundaries?

### Project Conventions
Check CLAUDE.md for project-specific conventions. Common checks:
- Response models use expected serialisation format (e.g. camelCase aliases)?
- Type hints present on function signatures?
- Async used for I/O operations?
- Error handling follows project patterns?
- No hardcoded env vars or secrets?

### Code Quality
- Clear naming — can you understand the code without comments?
- Appropriate abstraction level — not over-engineered, not copy-pasted
- No dead code, unused imports, or commented-out blocks
- No TODO/FIXME without a linked issue or explanation

### Security
- No injection vulnerabilities (SQL, XSS, command)
- No secrets in code
- Input validation at system boundaries
- Auth checks where needed

## Phase 5: Report

### Results Summary

| Check | Status |
|-------|--------|
| TypeScript | Pass/Fail |
| Lint | Pass/Fail/Not configured |
| Build | Pass/Fail |
| Tests | Pass/Fail/None found |

### Issues Found

For each issue:
- **Severity**: High (blocks merge) / Medium (should fix) / Low (nice to have)
- **Category**: Correctness / Convention / Quality / Security
- **File:line**: Location
- **Issue**: What's wrong
- **Suggestion**: How to fix

### What Looks Good
Briefly note things done well — positive reinforcement for good patterns.

### Suggested Test Cases
If the code lacks tests, suggest 3-5 concrete test scenarios that would add the most value.

**Escalation:** For code quality and design principles, use `/craft`. For adversarial bug-hunting before critical merges, use `/code-review-critical`.

**Scope:** $ARGUMENTS
