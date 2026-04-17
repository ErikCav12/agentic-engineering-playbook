---
name: sprint-wrap
description: "Sprint retrospective and learning capture. Use at the end of a sprint or work cycle to review what was accomplished, extract lessons, update documentation, and set context for the next sprint."
---

# Sprint Wrap

Review the sprint, extract lessons, update docs, set up the next sprint.

**Usage:** `/sprint-wrap [sprint name or date range]` — e.g. "/sprint-wrap Phase A1" or "/sprint-wrap this week"

## Phase 1: Inventory What Was Done

Gather evidence of work completed:

1. **Git log** — `git log --oneline --since="1 week ago"` (or appropriate range)
2. **PRs merged** — `gh pr list --state merged --limit 20`
3. **PRs open** — `gh pr list --state open`
4. **Issues closed** — `gh issue list --state closed --limit 20`
5. **Files changed** — `git diff --stat main` or appropriate base

Summarise into categories:
- Features shipped
- Bugs fixed
- Infrastructure/tooling changes
- Documentation updates

## Phase 2: Assess Quality

For each major piece of work:

1. **Does it have tests?** Run the test suite, note coverage gaps
2. **Does it build?** Run `tsc --noEmit` and `vite build`
3. **Are there known issues?** Check for TODOs, FIXMEs, or deferred bugs
4. **Technical debt introduced?** Shortcuts taken that need future cleanup

## Phase 3: Retrospective

### What went well
- Patterns that worked efficiently
- Good decisions that paid off
- Tools or approaches that saved time

### What didn't go well
- Where did we get stuck? Why?
- What took longer than expected?
- What broke unexpectedly?

### What to change
- Process improvements for next sprint
- Technical approaches to try differently
- Knowledge gaps to fill

## Phase 4: Capture Learnings

Using the `/capture` skill's approach:

1. Read current memory files
2. Persist durable learnings (patterns, gotchas, conventions)
3. Update MEMORY.md with sprint-level insights
4. Suggest CLAUDE.md updates if conventions emerged

## Phase 5: Set Up Next Sprint

### Loose ends
- Open PRs that need review/merge
- Known bugs or issues deferred from this sprint
- Technical debt that should be addressed soon

### Recommended priorities
Based on CLAUDE.md roadmap, what should come next? Consider:
- Dependencies between features
- Risk reduction (what's most likely to cause problems later?)
- User value (what would a user notice most?)

### Context for next session
Write a brief handoff note — if someone started a fresh session tomorrow, what do they need to know?

## Output

### Sprint Summary
| Metric | Value |
|--------|-------|
| Duration | [dates] |
| Commits | X |
| PRs merged | X |
| Files changed | X |
| Build status | Pass/Fail |
| Test status | X passing, Y failing |

### Accomplishments
Bulleted list of what shipped.

### Retrospective
What went well / what didn't / what to change.

### Learnings Captured
What was written to memory files.

### Next Sprint Setup
Loose ends, priorities, handoff context.

**Sprint:** $ARGUMENTS
