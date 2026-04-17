---
name: onboard
description: "Rebuild full project understanding for a fresh Claude session. Use after /clear, context compaction, starting a new session, or when Claude suggests something that contradicts locked architecture decisions. Reads CLAUDE.md, spec/PRD, and memory files, then explores the live codebase to produce a structured briefing. Supports an optional focus area, e.g. /onboard frontend, /onboard backend."
---

# Onboard

Initialise a fresh Claude session with full project understanding.

## Phase 1: Load foundational documents

Read in parallel (skip any that don't exist — not every project has all of them):

1. `CLAUDE.md` at the project root — architecture, stack, conventions, workflow, scope, lessons learned. Single most important file.
2. `PRD.md`, `spec.md`, or equivalent — problem statement, product vision, how the product works.
3. `.ai/context/` or `docs/` — any brand/style guides, design system tokens, ADRs.
4. The user's memory file (e.g. `~/.claude/.../MEMORY.md`) — cross-session learnings, gotchas, patterns.
5. `references/locked-decisions.md` in this skill *if the project ships one* — hard constraints on what to use and what never to suggest.

## Phase 2: Explore current codebase

If `$ARGUMENTS` specifies a subsystem (e.g. `frontend`, `backend`, `agent`, `mobile`), go deep on that area. Otherwise do a broad survey.

### Broad survey (no argument)

Run in parallel:
- `ls` on project root and top-level source folders
- `git log --oneline -15`
- `git status` and `git branch`
- First 30-50 lines of the main entry points (e.g. `main.py`, `src/App.tsx`, `cmd/server/main.go`)

### Focused survey (argument provided)

Match `$ARGUMENTS` to a subsystem and read its primary files in full:
- Entry point and router/config
- Core domain modules
- Shared utilities the subsystem depends on
- Any recent changes (`git log --oneline -10 -- <path>`)

## Phase 3: Produce briefing

After reading, produce a concise internal summary (for your working reference, not the user):

```
ARCHITECTURE: [stack summary, one line per layer]
LOCKED: [non-negotiable decisions — what to use, what's banned]
EXISTS: [primary modules, routes, pages, tools found]
STATE: [branch, last 5 commits, uncommitted changes]
CONVENTIONS: [naming, formatting, testing, style rules from CLAUDE.md]
GOTCHAS: [from CLAUDE.md lessons learned + memory files]
WORKFLOW: [how work flows — e.g. plan → implement → review]
```

Then tell the user: "Onboarded. Ready to work." and briefly note the current branch and any uncommitted changes.

**Context:** $ARGUMENTS
