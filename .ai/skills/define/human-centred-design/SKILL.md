---
name: human-centred-design
description: >
  Apply six human-centred design principles to build effective, efficient UIs
  that surface what matters and let users act fast. Based on the Dark Cockpit
  aviation concept: show nothing when everything is fine, light up only what
  needs attention. Use when building dashboards, admin panels, review queues,
  alert systems, client portals, or any interface where users need to scan,
  decide, and act quickly. Triggers on "human centred design", "dark cockpit",
  "design for scanning", "make this easier to act on", "reduce noise",
  "dashboard UX", "review queue design", /human-centred-design, or when
  building any UI that surfaces status, metrics, or action items.
---

# Human-centred design

Design for the scan, colour for the action, expand for the detail.

## The framing

Every interface serves two goals that pull in different directions:

- **Effectiveness** — doing the right things (showing the right information to drive the right decisions)
- **Efficiency** — doing things right (minimising clicks, cognitive load, and time to act)

Both matter. A beautiful dashboard nobody acts on is wasted effort. A fast workflow pointing at the wrong data is lost opportunity.

## The six principles

Apply all six when building or reviewing any action-oriented UI:

1. **Hide what's fine** — Default to exceptions only. Dim zeroes. Fade healthy items. Provide a toggle to reveal them.
2. **Worst first** — Sort by severity descending. Red before amber. Overdue before open. Largest urgent number is most visually prominent.
3. **Summary then detail** — Show headline counts at top level. Expand on click. Never dump raw data on a summary screen.
4. **Act without leaving** — Place assign, complete, close, edit controls directly on the item. No page navigation for common actions.
5. **Make mistakes cheap** — Toast with undo (5s) for every state change. Reserve confirmation dialogs for truly irreversible actions only.
6. **Same place every time** — Divide pages into stable spatial zones (strategic top, portfolio middle, tactical bottom). Never rearrange layout based on content.

For the full checklist with test questions and good/bad examples for each principle, read [references/design-checklist.md](references/design-checklist.md).

## How to use

**When building a new UI component or page:**

1. Read the design checklist
2. Apply each principle during implementation
3. After building, walk through all six test questions to verify compliance

**When reviewing an existing UI:**

1. Read the checklist
2. For each principle, answer the test question against the current UI
3. Flag violations with specific remediation steps

## Implementation patterns

### Dark cockpit (principle 1)

```tsx
// Dim items with nothing to report
<div className={count === 0 ? "opacity-50" : ""}>

// Toggle to show/hide healthy items
const [showGreen, setShowGreen] = useState(false);
const visible = showGreen ? all : all.filter(c => c.health !== "on-track");
```

### Severity sorting (principle 2)

```tsx
const severityOrder = { overdue: 0, at_risk: 1, open: 2, on_track: 3 };
items.sort((a, b) => severityOrder[a.status] - severityOrder[b.status]);
```

### Undo toast (principle 5)

```tsx
// On action: store previous state, show toast with undo callback
const handleDismiss = (item) => {
  const prev = items;
  setItems(items.filter(i => i.id !== item.id));
  showToast(`Dismissed "${item.title}"`, () => setItems(prev));
};
```

## Anti-patterns

- Showing all items at full opacity regardless of status
- Sorting by date created or alphabetically instead of severity
- Requiring page navigation to complete a common action
- Using "Are you sure?" dialogs for low-risk reversible actions
- Rendering full detail (transcripts, histories) on summary screens
- Rearranging page layout based on data volume
