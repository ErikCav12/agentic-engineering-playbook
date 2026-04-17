# Phase 1A: Discovery — Empathise & Define

IDEO's first two stages. V-diagram left side: requirements capture and decomposition.

## Brainstorm Session (Gate 0)

Before any deliverable is created, run a structured brainstorm to understand the idea. This replaces the `/brainstorming` skill's workflow with launch-specific questions.

### Question Sequence (one at a time)

1. **The elevator pitch** — "Describe what you're building in one sentence. Who is it for and what problem does it solve?"
2. **The pain** — "What are people doing today instead? How bad is that experience, specifically?"
3. **The user** — "Describe your primary user. What's their day like? When does this pain hit them?"
4. **The trigger** — "Why now? What changed that makes this possible or urgent?"
5. **The outcome** — "If this works perfectly, what does the user's life look like? What metric proves it?"
6. **The week** — "You have one week. What does 'launched' look like to you? A landing page? A working prototype? Paying users?"
7. **The moat** — "What will you know or have after this week that nobody else does?"

### Output: Idea Brief

After brainstorming, produce a structured brief:

```markdown
# Idea Brief — [Name]

## One-liner
[What it is in one sentence]

## Problem
[The specific pain, who feels it, how they cope today]

## User
[Primary persona — demographics, context, triggers, fears]

## Why Now
[What changed — technology, market, regulation, cultural shift]

## Week 1 Definition of Done
[What "launched" means by end of week]

## Success Signal
[The one metric or observation that proves this is working]

## Moat
[What compounds — data, relationships, knowledge, brand]
```

Save to `docs/idea-brief.md`. This feeds every subsequent deliverable.

---

## Deliverable: Personas (Day 1)

### Format

For each persona (2-3 primary, 3-5 secondary):

```markdown
### [Name] — "[Archetype Title]"

> "[Quote that captures their mindset]"

- **Who**: Age, role, context
- **Goal**: What they're trying to accomplish
- **Fear**: What stops them or makes them anxious
- **Current behaviour**: How they solve this today
- **Trigger**: The moment they'd search for your product
- **Budget/willingness to pay**: Price sensitivity
- **Success looks like**: What makes them come back
```

### Tier Structure

- **Tier 1** (2-3 personas): Drive core design decisions. Every feature must work for these users.
- **Tier 2** (3-5 personas): Inform feature flexibility. Don't design around them, but don't block them.
- **Tier 3** (contextual): Accessibility, mobile-first, trust-averse, power users. Cross-cutting concerns.

---

## Deliverable: Problem Validation

Not a formal survey — a quick-and-dirty signal check:

- **3-5 conversations** with people who match Tier 1 personas (friends, colleagues, online communities)
- **Format**: "I'm building [one-liner]. Does this sound like something you'd use? What would you expect it to do?"
- **Capture**: Direct quotes, surprises, objections, "I wish it also..." moments
- **Output**: `docs/validation-notes.md` — raw notes, not a polished report

---

## Deliverable: Competitive Landscape (1 page)

| Competitor | What They Do | Pricing | Strengths | Weaknesses | Our Differentiation |
|-----------|-------------|---------|-----------|------------|-------------------|
| [Name] | [One-liner] | [Model] | [2-3 bullets] | [2-3 bullets] | [Why we're different] |

5-6 competitors. Include indirect competitors (the spreadsheet, the group chat, the manual process). Save to `docs/competitive-landscape.md`.
