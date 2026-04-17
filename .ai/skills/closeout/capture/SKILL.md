---
name: capture
description: "Extract learnings from the current session and persist them for future sessions. Use after solving non-obvious problems, discovering undocumented patterns, hitting gotchas, or when something took longer than it should have because context was missing."
---

# Capture Learnings

Extract insights from the current session and persist them to memory files so future sessions benefit.

**Usage:** `/capture [topic]` — optionally specify what to capture. Default: review the current session and extract all learnings.

## When to Use

- After debugging something non-obvious
- After discovering a pattern or constraint not in CLAUDE.md
- After hitting a gotcha that would trip up the next session
- After finding that existing documentation is wrong or misleading
- When a session produced insights that shouldn't be lost to context compression
- At the end of a productive session with multiple discoveries

## Phase 1: Review the Session

Scan the current conversation for:

1. **Bugs fixed** — what was the root cause? Was it non-obvious?
2. **Patterns discovered** — how does this codebase actually work vs. how docs say it works?
3. **Gotchas encountered** — what surprised you? What took multiple attempts?
4. **Decisions made** — architectural choices, trade-offs, rejected alternatives
5. **Workarounds applied** — things that shouldn't be necessary but are
6. **Contradictions found** — where docs/CLAUDE.md disagree with reality

## Phase 2: Evaluate What's Worth Capturing

Not everything is worth persisting. Apply these filters:

**Capture if:**
- It would save 5+ minutes in a future session
- It's a pattern that applies to more than one file/feature
- It contradicts or supplements existing documentation
- It's a constraint that's not obvious from reading the code
- The user explicitly asked to remember something

**Skip if:**
- It's session-specific context (current task details, temp state)
- It duplicates what's already in CLAUDE.md
- It's speculative or unverified
- It's about a one-off problem that won't recur

## Phase 3: Write to Memory

1. Read the current memory index (typically `~/.claude/projects/<project-slug>/memory/MEMORY.md`, or the equivalent path surfaced by your harness)
2. Check for existing entries that should be **updated** rather than duplicated
3. For substantial topics, create or update a dedicated file (e.g. `debugging.md`, `patterns.md`, `gotchas.md`)
4. Link new files from MEMORY.md

### Memory Format

Keep entries concise and actionable:

```markdown
## [Topic]
- **Context:** When does this apply?
- **Learning:** What's the insight?
- **Example:** Concrete code/command/scenario (if helpful)
```

### MEMORY.md Rules
- Keep under 200 lines (truncated after that)
- Organise by topic, not chronologically
- Each entry should be independently useful — no "see above" references
- Remove entries that turn out to be wrong

## Phase 4: Suggest CLAUDE.md Updates

If any learnings are important enough to be project-level conventions (not just personal memory), suggest additions to CLAUDE.md:

- New coding conventions discovered
- Architectural constraints not yet documented
- Common pitfalls that every session should know about

Present these as suggestions — the user decides whether to add them.

## Output

1. **Learnings captured** — list what was written to memory, with file paths
2. **CLAUDE.md suggestions** — any proposed additions (if applicable)
3. **Entries updated** — any existing memories that were revised
4. **Entries skipped** — things considered but not worth capturing (brief explanation)

**Topic:** $ARGUMENTS
