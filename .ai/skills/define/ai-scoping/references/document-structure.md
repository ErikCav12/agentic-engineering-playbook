# Document structure

## Section 00: Executive summary

One page. The Principal should be able to read only this and understand the full picture.

- Overview paragraph: who the client is, what they do, scale, the core tension (stated pain vs actual constraint), competitive context if relevant
- AI fit table: one row per core function — function name, AI fit badge (Strong/Partial/None), recommended approach, phase
- Three-card grid:
  - **Value levers** — 3-4 ways this engagement creates value for the client
  - **Spirit of our response** — 4-5 principles guiding the approach (not technical architecture, but how we position and deliver)
  - **Top risks** — 3-4 risks with one-line mitigations
- Session strip: 2-part summary of the proposed client session agenda

## Section 01: What constitutes success

Two boxes side by side:
- **This alignment meeting** — what the Principal and Architect need to agree on
- **The client session** — what we need to walk away with

Keep each to 3 bullets. Concrete outcomes, not aspirations.

## Section 02: Business context playback

Demonstrate homework. Structure:
- Overview paragraph (who they are, how they operate)
- Function table: one row per core function — what happens, current state
- Scale metrics: key numbers in a visual chip layout
- Perceived pain point (direct quote from discovery if available)
- Actual pain point (the reframe — what's really constraining them)
- Market opportunity visual: if there's an addressable market gap, visualise it
- ROI framework: table with value levers, what we can say now, what we need from the client. Include a "why it creates value" column. Close with a note on how to use this in the client session.
- Key message: one-paragraph summary of the value proposition for this client

## Section 03: What we know vs what we need to validate

Three subsections:
- **Known constraints** — table of hard numbers from discovery (SLAs, volumes, team size, etc.)
- **Open questions** — table with category, question, and "why it matters" column. Group by: data readiness, workflow detail, accuracy, security, priority, infrastructure
- **Assumptions** — table with ID, assumption, confidence (High/Medium/Low), and "if wrong, what changes." These are the things we're guessing that could derail the approach.

## Section 04: Where AI fits, and where it doesn't

Lead paragraph mapping client functions to LLM capabilities.

For each function, an AI fit card:
- Title + badge (Strong/Partial/None)
- Description of the AI fit
- Bullet list: input/output, why start here (or not), human-in-the-loop design, likely failure modes
- For partial-fit functions: tiered approach table (what stays manual, what gets AI, what's hybrid)

After the cards:
- **Where AI doesn't fit** — explicit callout of problems that are engineering, monitoring, or human problems
- **Cost model** — per-unit estimates at scale with ranges. Include the caveat that these depend on model selection and architecture.
- **Cost containment measures** — table of techniques (pre-filtering, caching, batching, model cascading, fine-tuning, prompt optimisation) with how each reduces cost and which functions it applies to
- **Model selection trade-offs** — table mapping tasks to model tiers with rationale
- **Processing architecture** — how the pipeline handles volume within SLA constraints (queue-based, priority tiers, shadow mode for rollout)
- **Security/data handling callout** — flag any gating questions about data residency, sovereignty, or processing constraints

## Section 05: Proposed client session agenda

Table with columns: time, section, objective, outcome. Split into Part 1 (understand the problem) and Part 2 (shape the solution) with a break between.

Typical structure:
- Part 1: opening/playback (10min), workflow mapping (45-60min), constraints/data readiness (15-20min)
- Break (10min)
- Part 2: solution shaping (20-25min), eval framework/phasing (15-20min), next steps (15min)

Close with a positioning statement box.

## Section 06: Eval-driven development path

- Guiding principle: define success before building
- Phase timeline (Phase 0: discovery + eval definition, Phase 1: quick wins, Phase 2: harder problems)
- Development loop visual: Define eval → Build → Measure → Iterate → Meet bar → Ship
- Proposed evaluation approach: three-level framework (deterministic checks, LLM-as-judge, human review)
- Per-function eval blocks with specific grader types, what each checks, and metrics
- Northstar and guardrail metrics per function
- Note on eval dataset maintenance

## Section 07: Proposed team and engagement shape

- Team table: role, responsibility, phase involvement
- Engagement structure: Phase 0 as paid discovery, Phase 1 scales up, Phase 2 conditional
- Prerequisites: what must be in place before Phase 0 starts (NDA, data access, stakeholder availability, ground truth quality)
- Handoff and knowledge transfer: documentation, paired working, transition plan per phase

## Section 08: Beyond current scope (if applicable)

Only include when there's a meaningful competitive or strategic context.

- Competitive landscape table (internal framing only — never share with client unprompted)
- Market positioning analysis (where the client sits, where VC money flows, what the moat is)
- Opportunity extensions table: capability, what it enables, time horizon
- Why this matters for the current engagement

## Section 09: Internal flags (Principal eyes only)

Confidential section with visual separation (red banner, border).

Flag categories:
- Change management risks (long-tenured staff, cultural sensitivity)
- Vendor sensitivity (existing tools, replacement vs augmentation framing)
- Data handling unknowns
- Scale economics
- Growth narrative (the most compelling ROI framing)
- Competitive landscape usage guidance
- Reference case potential

## Design direction

For HTML output:
- Clean, professional document — internal strategy doc, not a deck
- Dark navy/slate colour palette
- Source Serif 4 for headings, DM Sans for body, JetBrains Mono for labels/code
- Subtle colour for section headers and callouts — not decorative
- Good whitespace, clear hierarchy
- Tables where data is structured
- Print-friendly with @page rules and page-break controls
- No animations or flashy elements
