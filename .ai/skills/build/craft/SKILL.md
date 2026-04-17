---
name: craft
description: "Review or guide code through the practical lens of Clean Code (Martin) and The Pragmatic Programmer (Hunt & Thomas). Catches real problems — naming, coupling, hidden side effects, stale closures, leaky abstractions, DRY violations — not academic theory. Use after writing code to review it, or proactively while writing to make better decisions. Triggers on: /craft, 'review for code quality', 'clean code review', 'is this good code', 'pragmatic review', or when asking whether code follows best practices."
---

# Craft Review

Apply the lessons from Clean Code and The Pragmatic Programmer that actually matter in daily work. Not a book report — a practical review that catches real problems.

**Usage:** `/craft [scope]` — scope is a file path, PR, description of changes, or omit to review recent work.

## Core Philosophy

Two questions drive every check:

1. **"If I came back to this code in 3 months, would I understand it instantly?"** (Clean Code)
2. **"If requirements change tomorrow, how many files do I need to touch?"** (Pragmatic Programmer)

## Phase 1: Identify Scope

Determine which files to review:

1. **PR number** — `gh pr diff <number>` to get changed files
2. **File/directory path** — review those files directly
3. **Branch name** — `git diff main...<branch> --name-only`
4. **Description** — Grep/Glob to find relevant files
5. **No scope** — `git diff --name-only HEAD~1` or `git diff --name-only main`

Read all files in scope. Read what they import if boundaries are involved.

## Phase 2: Principles Review

Work through these in order. Each is a concrete check, not a vague ideal.

### Naming — "The code should read like well-written prose"
Scan every function, variable, type, and component name. Flag any that require reading the implementation to understand. See `references/checklist.md` → Naming section.

### Functions — "Do one thing. Do it well. Do it only."
Check each function: one level of abstraction, no hidden side effects, ≤3 params. If a function name needs "and" to describe it, it's doing two things.

### DRY — "Every piece of knowledge has a single, unambiguous representation"
Look for duplicated knowledge (not duplicated code — those are different). If changing a business rule requires editing multiple files, flag it.

### Orthogonality — "Eliminate effects between unrelated things"
Check coupling: can you change one module without rippling into others? Are components free of direct API calls? Do services hide their transport mechanism?

### Error Handling — "Use exceptions for exceptional things"
Every API call, every async operation: what happens when it fails? Is the error surfaced to the user with an action they can take? Empty catch blocks are almost always bugs.

### Reversibility — "There are no final decisions"
Are key decisions (API provider, auth, data store) behind abstractions? Could you swap implementations by changing one file?

### Comments — "Don't comment bad code, rewrite it"
Comments explaining *what* → delete and rename. Comments explaining *why* → keep. Commented-out code → delete.

## Phase 3: Anti-Pattern Scan

Check for patterns in `references/antipatterns.md`:
- God components (>150 lines, >5 useState)
- Prop drilling (3+ levels)
- Stringly typed (string where union works)
- Hidden side effects
- Catch-all error handling
- Temporal coupling
- Premature abstraction (abstracted after 1 occurrence)
- Boolean blindness
- Stale closures (React async callbacks over state)
- Magic numbers
- Mutable default arguments (Python)
- Async context leaks (Python — unclosed clients, missing `async with`)
- N+1 query patterns (loop of individual queries instead of batch)
- Over-mocking in tests (testing implementation details instead of behaviour)

## Phase 4: The Pragmatic Programmer's Big Questions

These are higher-level checks — not line-by-line, but architectural:

1. **Tracer Bullet:** Does the implementation trace a complete path from user action to result? Or are layers built in isolation?
2. **Broken Windows:** Is there anything obviously messy that signals "nobody cares about quality here"? Fix it or flag it.
3. **Good Enough Software:** Is this over-engineered for what it needs to do? Is it under-engineered for what users will encounter?
4. **Stone Soup:** Does this change make the next change easier? Or does it paint into a corner?

## Phase 5: Report

### Principles Violations

For each issue:
- **Principle:** Which principle is violated (naming, DRY, coupling, etc.)
- **File:line:** Where
- **Problem:** What's wrong, concretely
- **Fix:** Specific change — rename to X, extract Y, inline Z

### Anti-Patterns Found

Reference the specific pattern from the anti-patterns list with the concrete instance.

### What's Done Well

Briefly note good craft — well-named functions, clean abstractions, good separation of concerns. Reinforce good patterns.

### Craft Score

Rate 1-5 on each dimension:

| Dimension | Score | Note |
|-----------|-------|------|
| Readability | /5 | Could a new dev understand this? |
| Changeability | /5 | How many files to change a requirement? |
| Reliability | /5 | Are failure modes handled? |
| Simplicity | /5 | Is complexity justified? |

**Escalation:** For correctness and test execution, use `/code-review`. For adversarial bug-hunting before merge, use `/code-review-critical`.

**Scope:** $ARGUMENTS
