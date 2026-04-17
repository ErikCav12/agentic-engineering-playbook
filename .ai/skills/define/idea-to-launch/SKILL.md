---
name: idea-to-launch
description: Take a product idea from zero to launched in one week, covering engineering, design, commercial, marketing, branding, and leadership. Follows IDEO methodology (Empathise → Define → Ideate → Prototype → Test) and V-diagram validation in Phase 1, then traction in Phase 2. Starts with a structured brainstorm to understand the idea before producing any deliverables. Use when the user says "I have an idea", "let's build something", "launch in a week", "new product", "hackathon", "0 to 1", "idea to launch", "startup sprint", or any request to go from concept to shipped product. Produces 15-20 deliverables across product, commercial, marketing, pitch, and operations.
---

# Idea to Launch

Take a product from idea to launched in one week. Not just code — the full stack of deliverables that turn a project into a business.

## How This Skill Works

**Always start with the brainstorm.** Never jump to deliverables before understanding the idea. The brainstorm output shapes every subsequent document.

### Phase 1: Build (Week 1) — IDEO + V-Diagram

Follows IDEO's five stages mapped to a week sprint, with V-diagram validation tracing requirements back through testing.

```
IDEO:     Empathise → Define → Ideate → Prototype → Test
V-Model:  Requirements ↘ Design ↘ Build ↗ Integration ↗ Validation
Day:          1          1-2       2-4       4-5         5
```

### Phase 2: Traction (Weeks 2-8)

Turn a launched product into a growing one. Feedback loops, distribution, partnerships, iteration.

---

## Gate 0: Brainstorm (before anything else)

Run 7 questions sequentially (one at a time, wait for response):

1. **Elevator pitch** — One sentence: who is it for, what does it solve?
2. **The pain** — What do people do today instead? How bad is it?
3. **The user** — Describe the primary user. When does this pain hit them?
4. **Why now** — What changed that makes this possible or urgent?
5. **The outcome** — If it works perfectly, what metric proves it?
6. **The week** — What does "launched" mean by end of week?
7. **The moat** — What compounds over time that nobody else will have?

**Output**: Idea Brief saved to `docs/idea-brief.md`. See [references/phase1-discovery.md](references/phase1-discovery.md) for template.

---

## Phase 1 Deliverables (20 items, 5 days)

### Day 0 (Evening Before): Operations
- [ ] Domain + branded email
- [ ] Dev environment: repo, dependencies, deploy pipeline
- [ ] Architecture decisions locked (framework, DB, hosting, auth, AI)

### Day 1: Discovery + Design
- [ ] **Personas** (2-3 primary, 3-5 secondary) — [references/phase1-discovery.md](references/phase1-discovery.md)
- [ ] **PRD** — problem, scope, architecture, success criteria — [references/phase1-design.md](references/phase1-design.md)
- [ ] **CLAUDE.md** — project constitution (stack, principles, conventions) — [references/phase1-design.md](references/phase1-design.md)
- [ ] **Brand system** — colours, typography, tokens, tone of voice — [references/phase1-design.md](references/phase1-design.md)
- [ ] **Build plan** — day-by-day breakdown — [references/phase1-design.md](references/phase1-design.md)
- [ ] **Deliverables tracker** (`DELIVERABLES.md`) — master list
- [ ] **Landing page + waitlist** (with email capture, deployed)
- [ ] **Social presence** (accounts created, first posts)
- [ ] **MVP screens** (mock data, branded, screenshot-worthy)

### Day 2-3: Build + Commercial
- [ ] **Backend foundation** (API, database, core logic)
- [ ] **Competitive landscape** (1 page, 5-6 players) — [references/phase1-discovery.md](references/phase1-discovery.md)
- [ ] **Pricing hypothesis** — [references/phase1-commercial.md](references/phase1-commercial.md)
- [ ] **Partner shortlist** (10-15 targets) — [references/phase1-commercial.md](references/phase1-commercial.md)
- [ ] **One-pager** (branded, PDF-shareable) — [references/phase1-commercial.md](references/phase1-commercial.md)

### Day 3-4: Integration + Marketing
- [ ] **Frontend ↔ backend wired** (core flow works end-to-end)
- [ ] **Market context deck** — [references/phase1-commercial.md](references/phase1-commercial.md)
- [ ] **Digital marketing + SEO/GEO strategy** — [references/phase1-commercial.md](references/phase1-commercial.md)

### Day 4-5: Validation + Polish
- [ ] **Pitch decks** (investor + partner) — [references/phase1-commercial.md](references/phase1-commercial.md)
- [ ] **1 user conversation** (Tier 1 persona, unstructured) — [references/phase1-discovery.md](references/phase1-discovery.md)
- [ ] **Demo video** (60-90 seconds) — [references/phase1-build.md](references/phase1-build.md)
- [ ] **MVP polished + deployed** on production URL — [references/phase1-build.md](references/phase1-build.md)
- [ ] **Next steps one-pager** — [references/phase2-traction.md](references/phase2-traction.md)

### V-Diagram Validation (Day 5)

Trace back up from implementation to requirements:

| Check | Question |
|-------|----------|
| System | Does the MVP meet the PRD success criteria? |
| Architecture | Does the system perform as designed? |
| Feature | Does each planned feature work? |
| Unit | Do the tests pass? |
| Persona | Can the primary persona complete the core flow? |
| Mobile | Does it work at 375px? |
| Brand | Is every screen brand-consistent? |

---

## Phase 2: Traction (Weeks 2-8)

See [references/phase2-traction.md](references/phase2-traction.md) for full detail.

| Week | Focus | Key Activity |
|------|-------|-------------|
| 2-3 | **Feedback** | 5-10 user conversations. Iterate on every conversation |
| 3-4 | **Distribution** | Content marketing, community engagement, direct outreach |
| 4-6 | **Partnerships** | Partner outreach from shortlist. Start at Data tier |
| 6-8 | **Growth foundations** | Track retention, referral, revenue signals. Double down or pivot |

### Traction Signal Hierarchy

Revenue > Retention > Referral > Engagement > Sign-up > Visit

Focus on moving users UP, not accumulating more at the bottom.

---

## Skill Integration

This skill orchestrates other skills at specific moments:

| Moment | Invoke |
|--------|--------|
| UI/design decisions | `/brand` |
| Screen/flow review | `/persona-feedback` |
| Code quality | `/craft`, `/code-review` |
| Pitch decks | `/pptx` |
| Written content | `/ai-writing-check`, `/comms-voice` |
| Feature development | `/research` → plan → implement (ACE workflow) |
| Sprint close | `/sprint-wrap`, `/capture` |
| Eval strategy (AI products) | `/eval-driven-development` |

---

## Decision Framework (when stuck during the sprint)

1. Does it serve the primary persona? → If no, cut it
2. Does it work on mobile? → If no, fix it
3. Can it ship with mock data first? → If yes, do that
4. Will it embarrass you in a demo? → If yes, fix it. If no, move on
5. Is this a Phase 1 or Phase 2 problem? → If Phase 2, defer it
