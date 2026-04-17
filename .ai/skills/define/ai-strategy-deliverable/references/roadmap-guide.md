# Roadmap guide

The roadmap is a Notion database. Use the /roadmap-review skill for acid tests and the creation guide within it.

## Key principles from this engagement

- Roadmap item names must match feature database Feature select values (F1 Ingestion Pipeline (v0), not "F1: Basic parsing + embedding (v0)")
- v0 items go in Phase 1. v1 items go in Phase 2-3.
- Supporting work is visible and sized: eval pipeline, infrastructure, monitoring, integration testing, error handling, load testing, handover documentation, prompt tuning
- Strategist work is visible: discovery walkthroughs, eval criteria, champion recruitment, onboarding, user testing, beta feedback, wave launches, success storytelling, results readout, handover docs
- Gate items use diamond prefix, 0 points, single-day dates
- External dependency items use 0 points and no dates (client controls timing)
- Items over 5 points should have sub-tasks. Max 8 points per item.
- Consolidate small items (under 2 points) into their parent feature to keep the roadmap under 35 items
- Delete OLD/ARCHIVED items immediately. They inflate acid test results.

## Capacity planning

- 5 points per engineer per week (full-time)
- Part-time contributors: proportional (33% = ~1.7 pts/week)
- Buffer target: 15-20% of total capacity unallocated
- Cut list: 3-5 items in priority order with points freed, impact, and decision point

## Sequencing rules

- Critical path items are sequential (each output feeds the next)
- Off-critical-path items run in parallel
- Error handling and monitoring exist before beta users touch the system
- Eval pipeline exists before prompt tuning starts
- Rollout waves have at least 2 weeks between them
- Discovery findings change the plan (post-discovery roadmap replaces pre-discovery)
