---
name: research
description: "ACE Phase 1 — Explore the codebase and problem space, then output structured findings for the planning phase. Use when starting any new feature, investigating unfamiliar code, or needing to understand how something works before changing it."
---

# Research (ACE Phase 1)

Explore the codebase and problem space thoroughly. Output structured findings that feed directly into planning.

**Usage:** `/research [topic]` — where topic describes what to investigate (e.g. "how auth works", "the SSE streaming pipeline", "what happens when a user shares an itinerary")

## Principles

- **Read before you assume.** Follow imports, trace data flow, read the actual code.
- **Breadth first, then depth.** Understand the landscape before diving into details.
- **Document what matters for the next phase.** Research feeds planning — capture what a planner needs to know.
- **Flag contradictions.** If CLAUDE.md says one thing and the code does another, call it out.

## Phase 1: Scope the Investigation

1. Parse the research topic from `$ARGUMENTS`
2. Identify what needs to be understood:
   - Which files/modules are involved?
   - What are the boundaries of this area? (API routes, components, services, types)
   - What adjacent systems might be affected?

## Phase 2: Explore

Use Glob, Grep, and Read systematically:

1. **Find the entry points** — routes, page components, exported functions related to the topic
2. **Trace the data flow** — follow imports and function calls from entry to side effect
3. **Map the types** — what data shapes flow through this area? Where are they defined?
4. **Identify the boundaries** — where does this code touch other systems? (APIs, databases, external services, other modules)
5. **Read related tests** — what scenarios are already covered? What's the expected behaviour?
6. **Check CLAUDE.md and memory** — are there documented decisions, conventions, or constraints?

## Phase 3: Document Findings

Output a structured research document with these sections:

### Summary
2-3 sentences: what this area does and how it fits into the system.

### Architecture
- Key files and their roles (with paths)
- Data flow diagram (text-based)
- Types and interfaces involved

### Current Behaviour
- How it works today, step by step
- What works well
- Known limitations or tech debt

### Relevant Conventions & Constraints
- From CLAUDE.md, existing patterns, or discovered conventions
- Locked architectural decisions that affect this area

### Key Findings
- Surprises, contradictions, or non-obvious details
- Things that would trip someone up if they didn't know

### Dependencies & Impact
- What other systems depend on this code?
- What would break if this area changed?

### Open Questions
- Things that couldn't be determined from the code alone
- Decisions that need human input before planning

## Rules

- **Do NOT write code.** Research only — no edits, no new files.
- **Do NOT propose solutions.** That's planning (Phase 2). Research identifies the landscape.
- **Do NOT skip reading files.** If a file is relevant, read it. Don't guess from the filename.
- **DO flag risks.** If you see something fragile, undocumented, or surprising, call it out.
- **DO be specific.** File paths, line numbers, exact function names. Not "somewhere in the auth module."

**Topic:** $ARGUMENTS
