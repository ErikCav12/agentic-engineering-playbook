# Roadmap Creation Guide

## Step 1: Define phases

Split the engagement into 3 phases with gates between them. Each phase has a clear deliverable.

Standard pattern for a 12-week engagement:
- Phase 1 (weeks 1-4): Discovery + foundation (v0 pipeline)
- Phase 2 (weeks 5-8): Feature build + beta testing
- Phase 3 (weeks 9-12): Hardening + rollout

## Step 2: Create the Notion database

Use this schema:

```sql
CREATE TABLE (
  "Name" TITLE,
  "Story Points" NUMBER,
  "Owner" SELECT('Engineer A':blue, 'Engineer B':purple, 'AI Strategist':green, 'All Three':orange, 'Client':red),
  "Phase" STATUS with groups (Phase 1, Phase 2, Phase 3),
  "Type" SELECT('Feature':blue, 'Supporting':gray, 'Strategist':green, 'Gate':orange, 'Dependency':red),
  "Status" STATUS with groups (Not started, In progress, Blocked, Complete),
  "Start Date" DATE,
  "End Date" DATE,
  "Blocked By" RELATION(self)
)
```

Create views:
- **Timeline**: grouped by Phase, coloured by Type, showing Start/End dates as Gantt bars
- **By Owner**: board view grouped by Owner
- **Dependencies**: table view showing Blocked By relations
- **Gates**: table filtered to Type = Gate

## Step 3: Break features into roadmap items

For each feature in the PRD:
1. Estimate story points using the Fibonacci-adjacent scale (see `story-point-scale.md`)
2. Assign an owner (one engineer per item, never "All Three" except gates)
3. Set the phase
4. Identify dependencies (what must finish before this can start?)

Split items that are on the critical path into v0 + hardening if they block other engineers. See `story-point-scale.md` for the v0/hardening pattern.

## Step 4: Add supporting work

These are easy to forget. Check each category:
- Eval pipeline setup (who builds the graders?)
- Infrastructure provisioning (compute, vector store, CI/CD)
- Prompt engineering iterations (at least 2 rounds)
- Integration testing (end-to-end)
- Error handling and graceful degradation
- Monitoring and alerting
- Load testing
- Handover documentation

Each gets a roadmap item with points and an owner.

## Step 5: Add gates

One gate per phase boundary. Properties:
- Type: Gate
- Story Points: 0
- Owner: All Three
- Start Date = End Date (single day, renders as thin bar)
- Name: prefix with diamond character

## Step 6: Add external dependencies

Items the client owns. Properties:
- Type: Dependency
- Story Points: 0
- Owner: Client
- No dates (client controls timing)
- Name: descriptive (e.g., "Cloud environment provisioning")

## Step 7: Add strategist work

Parallel track for non-engineering work:
- Discovery interviews and scope alignment
- Eval criteria definition
- Champion user recruitment
- User testing sessions
- Beta feedback prioritisation
- Onboarding materials
- Rollout wave launches
- Stakeholder presentations
- Handover documentation

## Step 8: Calculate capacity and set dates

1. Total capacity = engineers x weeks x 5 pts/week + strategist proportional
2. Total planned = sum all story points
3. Buffer = (capacity - planned) / capacity. Target 15-20%
4. If buffer is below 15%, cut items from the cut list
5. Schedule items sequentially per engineer, respecting dependencies
6. Duration per item = Story Points / 5 pts per week in business days (minimum 2 days)

## Step 9: Create the cut list

Identify 3-5 items that drop first if the plan slips. For each:
- Item name and points freed
- Impact on user value (Low/Medium/High)
- Decision point (when to decide)

Order by: lowest user impact first.

## Step 10: Run acid tests

See `acid-tests.md`. Fix all failures before sharing the roadmap.
