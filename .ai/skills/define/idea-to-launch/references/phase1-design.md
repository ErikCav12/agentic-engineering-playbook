# Phase 1B: Design — Ideate & Prototype

IDEO stages 3-4. V-diagram: high-level design → detailed design.

## Deliverable: PRD (Day 1-2)

The PRD is the single source of truth for what you're building and why. Not a novel — a working document that prevents scope drift.

### Structure

```markdown
# [Product Name] — PRD

## Problem Statement
[3-4 paragraphs: the pain, who feels it, why it matters, what success looks like]

## High-Level Overview
[What the product is. What it is NOT. How it works (numbered steps)]

## Tech Approach
[Table: Technology | Application — what's novel about this build]

## Target Audience
[Primary personas with quotes, goals, fears — from persona work]
[Secondary personas acknowledged]

## Scope
### In Scope
[Table: Feature | Description | Priority (Must/Should/Could) | Phase]

### Stretch Scope
[Features acknowledged but explicitly deferred]

### Out of Scope
[What you're deliberately NOT building and why]

## User Journeys
[As-Is vs To-Be for each Tier 1 persona — show the transformation]

## Architecture Overview
[Table: Layer | Technology | Purpose]
[Architectural principles — 5-10 locked decisions with rationale]

## Constraints
[Each constraint: what it is, impact, mitigation]

## Success Criteria
[Milestones with specific, measurable deliverables and criteria]
```

Save to project root as `PRD` or `PRD.md`.

---

## Deliverable: CLAUDE.md (Day 1-2)

Project-level instructions that persist across sessions. This is your project's constitution.

### Must Include

- **One-liner**: What this project is
- **Architecture decisions (locked)**: Tech stack choices with rationale. Mark as locked — no re-debating
- **Stack table**: Layer | Tech | Purpose
- **Project structure**: Directory tree with purpose annotations
- **Design principles**: 8-12 numbered principles. These are your engineering culture
- **UX principles**: How the product should feel. Interaction patterns. What to avoid
- **Coding conventions**: Formatting, naming, testing, commits
- **Personas**: Summary with link to full persona set
- **Workflow**: How features get built (research → plan → implement)
- **Available commands**: Table of slash commands with purpose and trigger
- **Scope**: In scope, stretch, out of scope — with clear boundaries
- **Cost targets**: Per-unit economics if applicable
- **Lessons learned**: Empty section that grows over the week

### CLAUDE.md Anti-Patterns

- Don't duplicate the PRD — reference it
- Don't include implementation details that change daily
- Don't add anything you wouldn't want enforced in every session

---

## Deliverable: Brand System (Day 1)

Establish visual identity before building any UI. Every component should be branded from the first commit.

### Minimum Viable Brand

1. **Name and tagline** — already decided from brainstorm
2. **Colour palette** — primary, secondary, accent, warm/neutral. Define as hex codes + CSS custom properties + Tailwind tokens
3. **Typography** — heading font (personality) + body font (readability). Max two typefaces
4. **Logo** — even a text-only wordmark. Variants: full, icon, monochrome
5. **Photography/imagery direction** — what style of images. What to avoid
6. **Tone of voice** — 3-5 adjectives. What the brand sounds like. What it never sounds like
7. **Copy patterns** — CTAs, error messages, empty states. Consistent voice

### Implementation

Create a `/brand` skill or `brand-guide.md` that Claude can reference for every UI decision. Include Tailwind tokens so code is branded from line one.

---

## Deliverable: Architecture Decisions (Day 1)

Lock these decisions early. Changing them mid-week kills momentum.

### Decision Template

For each major choice:

```markdown
### [Decision]: [Choice Made]
- **Alternatives considered**: [what else was on the table]
- **Why this**: [specific rationale — speed, simplicity, cost, familiarity]
- **Trade-off accepted**: [what you're giving up]
- **Locked**: Yes — do not re-debate this week
```

### Common Decisions to Lock

- Frontend framework
- Backend framework
- Database
- Hosting/deployment
- Auth approach
- AI/LLM provider and SDK
- CSS approach (Tailwind, CSS modules, etc.)
- Monorepo vs separate repos

---

## Deliverable: Build Plan (Day 1)

Day-by-day breakdown of what gets built. Frontend-first strategy recommended.

### Structure

```markdown
# Build Plan — [Product Name] ([N]-Day Sprint)

**Strategy:** [e.g., Frontend-first. Users see something real on Day 1.]

## Guiding Principles
[5-6 rules for the week — scope control, brand-first, demo flow priority]

## Day 0 (Evening Before): Environment Setup
[Zero-to-running. Tomorrow starts with code, not config]

## Day 1: [Theme]
### Morning: [Deliverable]
### Afternoon: [Deliverable]
### Evening: [Deliverable]
**Deliverable:** [What exists at end of day]

[Repeat for each day]

## What's Explicitly Cut
[Table: Feature | Why Cut | When to Add]

## Daily Rhythm
[Table: Time | Activity]

## Risk Mitigations
[Table: Risk | Mitigation]

## Success Criteria
[Numbered list: what a user can do after the sprint]
```

### Principles

- **Frontend-first**: Build every screen against mock data. Wire real backend behind it
- **Brand from the start**: Use design tokens from day one. No grey placeholder boxes
- **One demo flow end-to-end**: Pick the primary persona path. Secondary paths are stretch
- **Cut scope ruthlessly**: Auth, sharing, advanced features — post-launch unless critical to demo
- **The conveyor belt**: Every screen moves the user forward

---

## Deliverable: Deliverables Tracker (Day 1)

A master list of everything the week must produce — not just code.

### Categories

| Category | Example Deliverables |
|----------|---------------------|
| **Product** | Working MVP, demo flow, landing page |
| **Commercial** | Pricing hypothesis, competitive landscape, partner shortlist |
| **Marketing** | Waitlist page, social presence, digital strategy, SEO/GEO plan |
| **Pitch** | Investor deck, partner deck, one-pager, demo video |
| **Validation** | User conversations, persona feedback |
| **Operations** | Domain, branded email, legal checklist |

Map each deliverable to a day. Save as `DELIVERABLES.md` in project root.
