---
name: implement
description: "Execute an approved plan file step by step. Reads the plan, creates tasks, builds vertical slices, runs tests, and commits. Use when the user says /implement, 'build this', 'execute the plan', 'start implementing', 'let's go /implementation', or after a plan has been approved and the user wants to begin coding. Expects a plan file to exist (from /plan or EnterPlanMode)."
---

# Implement

Execute an approved plan by working through it step by step with task tracking, vertical slices, and verification.

## Process

### 1. Find the plan

Look for the plan in this order:
1. Active plan file referenced in the system prompt (`.claude/plans/*.md`)
2. Most recent brainstorm in `docs/brainstorms/`
3. If no plan exists, ask the user what to build

Read the plan file. Confirm you understand the scope and steps.

### 2. Create tasks

Break the plan into discrete tasks using TaskCreate. Each task maps to one implementation step from the plan. Set dependencies where steps depend on prior work.

Mark each task `in_progress` before starting, `completed` when done.

### 3. Create a branch

If not already on a feature branch:
```
git checkout -b feat/<short-description>
```
Keep it lowercase, hyphenated, under 60 chars.

### 4. Execute each step

For each task in order:

1. **Read before writing.** Read every file the plan says to modify. Understand what exists before changing it.
2. **Build vertical slices.** Deliver working end-to-end paths, not horizontal layers. Don't write all types, then all logic, then all UI. Write one complete feature slice, verify it works, then expand.
3. **Follow the plan.** Implement what the plan specifies. Do not add features, refactor surrounding code, or "improve" things the plan doesn't mention.
4. **Write tests when the plan includes them.** If the plan specifies TDD, write failing tests first (RED), then implement (GREEN). Run tests after each step.
5. **Type check after each file change.** Run `tsc --noEmit` (TypeScript) or equivalent. Fix errors before moving on.
6. **Mark task complete** only after the step verifiably works.

### 5. Verify

Run every verification step from the plan's verification section. Show actual command output. Do not summarize or skip.

Common checks:
- `npx tsc --noEmit` — zero type errors
- `npx vitest run` or `pytest` — all tests pass
- `ruff check` / `oxlint` — no lint errors
- Manual verification steps from the plan

### 6. Commit

Stage specific files (never `git add .`). Write a conventional commit:
```
feat(scope): what changed

Why it changed, referencing the plan.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
```

## Rules

- One plan at a time. Do not mix work from different plans.
- If a step is blocked or ambiguous, stop and ask. Do not guess.
- If the plan is too large for one session, implement as far as possible, commit, and tell the user what remains.
- Do not mark a task complete if tests are failing or type errors exist.
- Keep changes focused. Only touch files the plan references.
- If you discover the plan has a gap (missing step, wrong assumption), flag it and propose a fix before proceeding.

## Anti-patterns

- Implementing the entire plan then running tests at the end
- Skipping the "read before writing" step
- Adding improvements not in the plan
- Committing with failing tests
- Building all models first, then all routes, then all UI (horizontal slicing)
