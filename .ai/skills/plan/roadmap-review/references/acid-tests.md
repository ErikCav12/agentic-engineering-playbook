# Acid Tests

Run all tests below against the roadmap data. Report as a table: test name, pass/fail, details if failed.

## Load balancing

### T1: Weekly point cap
For each week in the engagement, sum the story points assigned to each engineer. An item spanning multiple weeks distributes points evenly (e.g., 5pts over 2 weeks = 2.5 pts/week). **Fail if any engineer exceeds 5 pts in any week.** List every overloaded week with the contributing items.

### T2: Concurrent item limit
For each engineer, count items with overlapping date ranges in any given week. **Fail if any engineer has more than 2 active items in any week.**

### T3: Owner balance
Calculate total points per engineer. **Fail if the difference between any two engineers exceeds 20% of the higher total.** Suggest items to move from the overloaded engineer to the underloaded one.

## Capacity

### T4: Explicit buffer
Calculate: (total capacity - total planned points) / total capacity. **Fail if buffer is below 15%.** Capacity = engineers x weeks x 5 pts/week. Include part-time contributors proportionally.

### T5: No item exceeds sprint size
**Fail if any item has more than 8 story points.** Items over 5 should be flagged for potential splitting. Items at exactly 8 are acceptable only for single-pipeline work (e.g., RAG pipeline).

## Dependencies

### T6: No blocked item starts before its blocker ends
For each item with a Blocked By relation, check that its Start Date is after the blocker's End Date. **Fail if any blocked item starts before its blocker finishes.**

### T7: Critical path identified
Trace the longest sequential dependency chain. **Fail if the critical path is not documented** (should appear in the PRD or roadmap description). Report the chain and its total duration.

### T8: No circular dependencies
Walk the Blocked By graph. **Fail if any cycle exists.**

## Phase gates

### T9: Every phase has a deliverable
For each phase, check that at least one item produces a demo-able or testable output. **Fail if any phase is purely backend or infrastructure with no user-facing result.**

### T10: Gate items exist
**Fail if any phase boundary lacks a Gate-type item** with 0 points and a single-day date range.

## Scope management

### T11: Cut list exists
**Fail if no pre-agreed cut list exists** with at least 3 items ordered by priority. The cut list should specify: item name, points freed, impact on user value, and decision point (when to cut).

### T12: External dependencies have fallbacks
For each Dependency-type item, check that the PRD or roadmap specifies: owner, deadline (or "client-controlled"), and what happens if it's late. **Fail if any external dependency lacks a fallback.**

## Delivery quality

### T13: Supporting work is visible
Check that these categories exist as roadmap items with points and owners: eval/testing, infrastructure/DevOps, monitoring/alerting, documentation/handover. **Fail if any category is missing.**

### T14: Rollout wave spacing
If the roadmap includes rollout waves, check that consecutive waves are at least 2 weeks apart. **Fail if waves are closer than 2 weeks.**

### T15: Discovery changes the plan
Check that the PRD or engagement structure states that the roadmap is re-scoped after discovery. **Fail if the plan assumes discovery confirms all assumptions without adjustment.**

### T16: Fits on one screen
Count total active (non-archived) items. **Warn if over 35 items.** Suggest consolidation if sub-features under 2 points can be merged into parent features.
