---
name: sync-docs
description: "Synchronize upstream project documents (CLAUDE.md, sprint plan, system diagram, brainstorm docs) to reflect the latest decisions, architecture, and learnings. Use when the user says /sync-docs, 'sync the docs', 'update the docs', 'keep docs in sync', 'propagate changes', or after making significant decisions during brainstorming, planning, or implementation that should be reflected across project documentation. Also trigger proactively when a brainstorm session produces locked decisions that haven't been propagated to CLAUDE.md or the sprint plan."
---

# Sync Docs

Propagate decisions, architecture changes, and learnings across project documentation so all documents reflect the current understanding.

## Sync Direction

```
brainstorms (decisions locked) ──► CLAUDE.md (source of truth)
CLAUDE.md ──► sprint plan (scope, timeline, architecture)
CLAUDE.md ──► system diagram (architecture, models, API, data flow)
```

Never sync laterally. All changes flow through CLAUDE.md.

## Procedure

### 1. Identify what changed

Read CLAUDE.md first. Then read the most recent brainstorm doc (glob `docs/brainstorms/*.md`, sort by date). Compare and list each delta as a one-line item:
- New locked decisions not yet in CLAUDE.md
- Architecture changes (models, API, data flow)
- Scope changes (features added, deferred, or removed)
- Scoring/algorithm changes
- UX/design decisions
- Resolved open questions

If no deltas found, report "All documents are in sync" and stop.

### 2. Update CLAUDE.md (source of truth)

For each delta, add to the appropriate section. Preserve existing structure — add, don't reorganize. Remove or mark resolved any open questions that are now answered.

### 3. Update sprint plan

Read the sprint plan HTML. For each delta that affects it:
- Scope tab: add/remove/move items between in-scope, deferred, out-of-scope
- Decisions tab: move items from "open" to "decided"
- Timeline tab: adjust if task ordering or effort changed
- Architecture tab: update models, API, or data flow
- Gap Analysis tab: revise effort estimates
- Wizard/Dashboard tabs: update if UX changed

Edit inline with targeted replacements. Do not rewrite the full file.

### 4. Update system diagram

The system diagram has 8 tabs. Each must stay accurate:
- **System Overview**: architecture layers, status badges, data flow summary
- **Assessment Flow**: 5-step wizard fields, input types, dimension mappings
- **Scoring Engine**: 7 dimensions, formulas, stage mappings, opportunity ranking
- **API & Endpoints**: all Django + Next.js endpoints
- **ERD & JSON Schemas**: table fields, relationships, JSON field shapes
- **Open Questions**: decisions pending from stakeholder feedback
- **File Structure**: actual directory tree of the codebase

For each delta, check which tabs are affected:
- Architecture/stack changes → System Overview
- Wizard field changes → Assessment Flow
- Scoring formula changes → Scoring Engine
- New/changed endpoints → API & Endpoints
- Model field changes → ERD & JSON Schemas
- New decisions/feedback → Open Questions
- New/moved/deleted files → File Structure

Edit inline. If a tab is significantly stale (more than 5 deltas), flag it for a full rebuild rather than patching.

### 5. Check user flow impact

Read `user-flows.html`. For each delta, check whether it affects any persona's workflow:
- **GSA (John):** login → dashboard overview → pipeline scan → client detail → take action → generate invite
- **Client (Sarah):** receive link → 5-step wizard → AI results → download PDF
- **Admin (Abhishek):** portfolio health → identify opportunities → deep dive → aggregate analytics

If a change impacts a user flow:
1. **Surface it explicitly:** "This change affects the [persona] flow at step [X]: [description]"
2. **Ask the user** whether the user-flows.html should be updated to reflect the change
3. If yes, update the relevant step card in user-flows.html (step description, tags, gap status)
4. If a gap is resolved (e.g., detail drawer built), change the `tag-gap` to `tag-sees` and update the step text

If no user flows are affected, skip this step.

### 6. Report

```
Synced N changes across M documents:
- CLAUDE.md: [what changed]
- sprint plan: [what changed]
- system diagram: [what changed, or "no update needed"]
- user flows: [what changed, or "no flows affected"]
```

## When to skip documents

- **System diagram**: Do NOT casually skip. Check each of the 8 tabs against the deltas. Skip only if zero tabs are affected. If more than 5 deltas affect a single tab, flag it for a full rebuild rather than patching.
- **Sprint plan**: Skip unless scope, timeline, architecture, or decisions changed
- **User flows**: Skip unless a change adds, removes, or modifies a step in a persona's workflow
- **CLAUDE.md**: Never skip — always update first if any delta exists

## Anti-patterns

- Rewriting entire documents instead of targeted edits
- Syncing plan → diagram directly without going through CLAUDE.md
- Adding speculative/unconfirmed decisions
- Duplicating brainstorm rationale into CLAUDE.md (keep decisions, not discussion)
- Updating with stale info when a newer brainstorm exists
