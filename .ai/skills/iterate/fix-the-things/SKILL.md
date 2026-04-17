---
name: fix-the-things
description: "Eliminate all lint, type, and test failures. Use when the codebase is messy — red CI, TypeScript errors, lint warnings, failing tests. Systematically finds and fixes every issue until everything passes clean."
---

# Fix the Things

Systematically eliminate every lint, type, and test failure until the codebase is clean.

**Usage:** `/fix-the-things [scope]` — optionally scope to "frontend", "backend", or a specific directory. Default: fix everything.

## Approach

Fix in dependency order — types first (they cause cascading errors), then lint, then tests. Each round may reveal new issues as earlier fixes change the code.

## Phase 1: Survey the Damage

Run all checks and capture the full output. Do NOT try to fix anything yet — just understand the scope.

### Frontend
```bash
cd frontend

# TypeScript
npx tsc --noEmit 2>&1

# Lint
npx eslint . --ext .ts,.tsx 2>&1 || true

# Build
npx vite build 2>&1

# Tests
npm test 2>&1 || npx vitest run 2>&1 || true
```

### Backend
```bash
cd backend  # or project root if no separate backend dir

# Python type check
python -m mypy . 2>&1 || true

# Lint
ruff check . 2>&1 || true

# Tests
python -m pytest 2>&1 || true
```

Tally the results:
- X TypeScript errors
- X lint errors / Y warnings
- Build: pass/fail
- X test failures out of Y total

## Phase 2: Fix TypeScript / Type Errors

These are highest priority — type errors cascade and may cause other failures.

1. Read the full `tsc --noEmit` output
2. Group errors by root cause (a missing export causes 10 downstream errors — fix the root)
3. Fix in dependency order: types → services → components → pages
4. Re-run `tsc --noEmit` after each batch of fixes
5. Repeat until zero errors

**Rules:**
- Never use `any` to silence an error. Fix the actual type.
- Never use `@ts-ignore` or `@ts-expect-error` unless the error is genuinely a false positive from a third-party type definition.
- If a type is wrong, fix the type — don't reshape the code around a broken type.

## Phase 3: Fix Lint Errors

1. Run the linter
2. Auto-fix what can be auto-fixed: `npx eslint . --fix` / `ruff check . --fix`
3. Manually fix remaining errors
4. Re-run and confirm zero errors

**Rules:**
- Don't disable lint rules unless the rule is genuinely wrong for this codebase
- If a rule is disabled project-wide in config, respect that decision
- Fix warnings too — they become errors eventually

## Phase 4: Fix Build Errors

If the build fails after type/lint fixes:
1. Read the build error output
2. Fix the issue (usually an import that tsc doesn't catch, or a vite-specific issue)
3. Rebuild and confirm success

## Phase 5: Fix Test Failures

1. Run the test suite
2. For each failure, determine: is the test wrong, or is the code wrong?
   - If the test asserts old behaviour that was intentionally changed → update the test
   - If the test catches a real bug → fix the code
3. Re-run and confirm all pass

**Rules:**
- Never delete a failing test to make the suite pass
- Never change assertions to match broken behaviour
- If a test is genuinely obsolete (tests removed functionality), delete it with a comment in the commit

## Phase 6: Final Verification

Run everything one more time to confirm zero issues:

```bash
# Frontend
npx tsc --noEmit && npx vite build && npm test

# Backend
ruff check . && python -m pytest
```

## Report

Output a summary:

| Check | Before | After |
|-------|--------|-------|
| TypeScript errors | X | 0 |
| Lint errors | X | 0 |
| Build | Fail/Pass | Pass |
| Test failures | X/Y | 0/Y |

Then list every fix made, grouped by category, with file:line references.

**Scope:** $ARGUMENTS
