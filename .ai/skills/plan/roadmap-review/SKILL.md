---
name: roadmap-review
description: Build and evaluate product/engineering roadmaps with structured quality checks. Use when the user says /roadmap-review, 'review the roadmap', 'check the roadmap', 'build a roadmap', 'create a roadmap', 'plan the sprint', 'sequence the work', 'check capacity', 'are we overloaded', or when discussing story points, capacity planning, load balancing, dependency sequencing, or cut lists. Works with Notion databases as the primary roadmap tool.
---

# Roadmap Review

Build or evaluate a product/engineering roadmap, then run structured quality checks.

## Workflow

### 1. Gather the roadmap

Fetch all items from the roadmap database. For each item, collect: Name, Story Points, Owner, Phase, Type, Status, Start Date, End Date, Blocked By.

If the roadmap doesn't exist yet, guide the user through creating one. See `references/creation-guide.md`.

### 2. Estimate story points

Use a Fibonacci-adjacent story point scale (1, 2, 3, 5, 8, 13). See `references/story-point-scale.md` for definitions and examples.

### 3. Run acid tests

Run every check in `references/acid-tests.md` against the roadmap data. Report results as a table: test name, pass/fail, details if failed.

### 4. Fix failures

For each failed test, propose a specific fix. Common fixes:
- **Overloaded week**: stagger start dates or move items to an engineer with headroom
- **Missing buffer**: cut lowest-priority items using the cut list
- **Missing cut list**: propose one ordered by impact on user value
- **Dependency violation**: adjust start dates so blocked items start after their blocker ends
- **No phase deliverable**: add a vertical slice or demo item to the phase

### 5. Recheck

After applying fixes, rerun all acid tests to confirm they pass.

## Notion database schema

```
Name (title), Story Points (number), Owner (select), Phase (status),
Type (select: Feature/Supporting/Strategist/Gate/Dependency),
Status (status), Start Date (date), End Date (date), Blocked By (relation)
```

Gate items use 0 points and single-day dates (rendered as thin bars). Name gates with a diamond prefix: "@ Discovery complete".

Dependency items (external, e.g. client-owned) use 0 points and have no dates (the client controls timing).

## Anti-patterns

- Estimating in hours instead of story points
- Buffer hidden inside inflated estimates instead of explicit
- "All Three" as owner on anything except gates
- Items over 8 points (split them)
- Rollout waves less than 2 weeks apart
- Error handling and monitoring scheduled after users start testing
- Handover documentation with no story points or owner
- Cut list created under pressure instead of pre-agreed
- v0 and hardening work not split when the critical path blocks parallel work
