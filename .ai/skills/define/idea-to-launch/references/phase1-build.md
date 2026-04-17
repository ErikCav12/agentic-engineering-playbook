# Phase 1C: Build & Test

IDEO stage 4-5. V-diagram right side: implementation → integration → validation.

## Deliverable: Working MVP (Days 2-5)

The centrepiece. Follow the build plan. Key principles:

### Day-by-Day Cadence

- **Day 1**: Screens exist with mock data. Screenshot-worthy
- **Day 2**: Backend foundation. API contract. Data seeded
- **Day 3**: Frontend wired to backend. Core flow works end-to-end
- **Day 4**: Secondary features (chat, sharing, refinement). Prompt tuning
- **Day 5**: Polish, demo hardening, deploy to production URL

### Engineering Culture (embed in CLAUDE.md)

These principles should be established on Day 1 and enforced throughout:

1. **Start simple, earn complexity** — no abstractions until pain is proven
2. **Separation of concerns** — clean layers, each ignorant of the others
3. **State over history** — structured state objects, not conversation history
4. **Never trust the LLM with facts** — every factual claim comes from a tool/database
5. **Observe from day one** — logging/tracing before the second endpoint
6. **Stream everything** — no unexplained spinners
7. **Capture signals** — log user interactions. Data compounds

### Testing During the Sprint

- **Manual testing**: Run the demo flow 5+ times on Day 5. It must work reliably
- **Golden test suite**: 5-15 scenarios that assert on structured output, not prose
- **Persona feedback**: Run `/persona-feedback` on key screens before demo day
- **Mobile check**: Test at 375px, 768px, 1440px

---

## Deliverable: Landing Page with Waitlist (Day 1)

Built as part of the MVP frontend, not a separate tool.

### Must Have
- Hero with brand imagery + logo
- Tagline (from brainstorm)
- Email capture field
- Single CTA
- Mobile-responsive
- Deployed on a real URL from Day 1

### Should Have
- Social proof placeholder (even "Join 50+ early supporters")
- Brief "How it works" section (3 steps)
- Brand photography

---

## Deliverable: Demo Video (Day 5)

The single most shareable asset of the week.

- **Length**: 60-90 seconds
- **Format**: Screen recording of the full demo flow
- **Audio**: Voiceover or captions (captions are easier and more accessible)
- **Script**: Walk through the primary persona's journey. Show the transformation
- **Post**: LinkedIn, send to inner circle, embed in pitch decks

---

## Deliverable: Social Presence (Day 1-2)

Not a content strategy — just exist and look real.

- Create accounts on relevant platforms (LinkedIn company page, Instagram, X)
- Logo, banner, description on each
- 2-3 posts with brand imagery
- Enough that someone Googling the name finds something legitimate

---

## Deliverable: Domain + Branded Email (Day 0)

- Register domain
- Set up branded email (Google Workspace or equivalent)
- All outreach uses this domain from day one

---

## V-Diagram Validation (Day 4-5)

The right side of the V-diagram traces back up through validation:

| V-Level | Left Side (Design) | Right Side (Validation) |
|---------|-------------------|------------------------|
| **System** | PRD success criteria | Does the MVP meet the criteria? |
| **Architecture** | Architecture decisions | Does the system perform as designed? |
| **Detailed Design** | Build plan features | Does each feature work? |
| **Implementation** | Code | Do the tests pass? |

### Validation Checklist

- [ ] Primary persona can complete the core flow end-to-end
- [ ] No unexplained errors or dead ends
- [ ] Deployed on a real URL (not just localhost)
- [ ] Mobile responsive (375px minimum)
- [ ] Brand consistent (invoke `/brand` check)
- [ ] Load time under 3 seconds
- [ ] Demo flow works reliably (5+ successful runs)

---

## Leadership: Culture & Principles

Establish these during the build, not after. They're embedded in how you work, not written in a separate doc.

### How Culture Shows Up in a Week Sprint

| Principle | Where It Lives |
|-----------|---------------|
| **Quality bar** | CLAUDE.md design principles, code review standards |
| **User obsession** | Personas drive every feature decision |
| **Transparency** | Show real data, real prices, real limitations |
| **Speed over perfection** | Frontend-first, mock data, cut scope ruthlessly |
| **Brand is culture** | Visual identity reflects values from commit #1 |
| **Signal capture** | Log everything. Data compounds. Future you will thank present you |

### Decision-Making Framework

When stuck on a trade-off during the sprint:

1. Does it serve the primary persona? → If no, cut it
2. Does it work on mobile? → If no, fix it
3. Can it ship with mock data first? → If yes, do that
4. Will it embarrass you in a demo? → If yes, fix it. If no, move on
