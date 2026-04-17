---
name: ai-strategy-deliverable
description: Create and refine a complete AI strategy deliverable package (executive memo, PRD, roadmap, presentation) for client engagements. Use when the user says /ai-strategy-deliverable, 'create a PRD', 'write a memo', 'build a strategy', 'plan the engagement', or when producing multi-document deliverables for a client pitch, take-home exercise, or scoping engagement. Covers the full workflow from problem framing through cross-document consistency checks.
---

# AI Strategy Deliverable

Produce a complete, cross-referenced set of deliverables for an AI engagement: executive memo (CEO/CFO), PRD (engineering), roadmap (product), and presentation (stakeholders).

## Workflow

### 1. Understand the brief

Read the brief. Identify the audience for each deliverable. Build review personas (who reads each document, what they care about, what they hate). See `references/review-personas.md`.

### 2. Create the PRD

The PRD is the foundation. Build it first, then derive the memo and roadmap from it.

Required sections: business context, goals, scope (in-scope + backlog + design principles + engagement structure), users and pain points, user experience, features and acceptance criteria (database), success metrics (baseline vs target + eval-driven development + adoption), constraints/dependencies/assumptions, risks (summary + register), open questions (ranked by timing), milestones, cost strategy.

Feature requirements database schema: Acceptance Criteria (title, bullet list), Feature (select with v0/v1 naming), Priority (MoSCoW), Assumptions to validate, ID.

See `references/prd-structure.md` for section-by-section guidance.

### 3. Create the executive memo

One page. CEO/CFO audience. Three sections: problem + ROI, risks + mitigations, next steps. Every claim must trace to a PRD number. See `references/memo-checklist.md`.

### 4. Create the roadmap

Notion database with: Name, Story Points (Fibonacci-adjacent: 1, 2, 3, 5, 8, 13), Owner, Phase, Type, Status, Start Date, End Date, Blocked By. Run acid tests from /roadmap-review skill. See `references/roadmap-guide.md`.

### 5. Create the presentation

HTML slide deck matching the engagement's design system. Structure: aims, opportunity + investment, principles, what we'd build, architecture + trust, how we'd work together, next steps.

### 6. Cross-check all documents

Every claim in the memo must match the PRD. Every roadmap item must map to a feature. Every number must be consistent. See `references/cross-check.md`.

### 7. Quality check

Run /ai-writing-check on all text. Zero em dashes. Zero AI tells. Plain English. Sentence case. No "leverage", "utilize", "comprehensive", "robust". No "not just X but Y" constructions.

## v0/v1 delivery model

Split each feature into two passes:
- v0 (Phase 1): skeleton that proves the pipeline works end-to-end. Unblocks parallel work.
- v1 (Phase 2-3): production quality meeting full acceptance criteria.

This lets both engineers work in parallel from week 5 instead of one waiting for the other.

## Anti-patterns

- Writing the memo before the PRD (the PRD is the source of truth)
- Separate acceptance criteria rows per atomic requirement (combine into bullet lists per feature v0/v1)
- Story points not on the Fibonacci-adjacent scale (1, 2, 3, 5, 8, 13)
- Buffer hidden inside estimates instead of explicit in a capacity table
- Cut list created under pressure instead of pre-agreed
- Feature names in the PRD that don't match the roadmap
- Numbers in the memo that contradict the PRD appendix
- Em dashes, smart quotes, or curly quotes anywhere
