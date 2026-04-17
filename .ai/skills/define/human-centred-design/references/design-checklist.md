# Human-centred design checklist

Apply each principle below when building or reviewing UI. For each, the test question helps verify compliance. The examples show what good and bad looks like.

## 1. Hide what's fine (Dark Cockpit)

**Test:** Can the user see any element that doesn't require action right now?

- Dim or hide zero-count badges, on-track statuses, and healthy metrics
- Use opacity (e.g. `opacity-50`) on items with nothing to report
- Provide a toggle to reveal hidden healthy items ("Show on-track") rather than showing by default
- Default view = exceptions only

**Good:** A dashboard card showing "3 overdue" in red. Cards with zero counts are faded to 50% opacity.
**Bad:** A dashboard showing all 47 clients with full colour, regardless of whether any need attention.

## 2. Worst first (Severity triage)

**Test:** Is the most urgent item visually dominant and positioned first?

- Sort by severity descending: overdue > due soon > open > on track
- Use colour to encode severity: red (critical/overdue), amber (warning/at risk), green (healthy)
- Position the worst items at the top of every list, not alphabetically or by date created
- Size and weight matter: the most urgent metric should be the largest number on screen

**Good:** Action items sorted overdue-first, with red badges. The count of overdue items is the largest number visible.
**Bad:** Action items sorted by creation date. A red badge exists somewhere in row 14 but nothing draws the eye to it.

## 3. Summary then detail (Progressive disclosure)

**Test:** Does the default view fit in one scan (5-7 items)? Is detail available on demand?

- Show headline metrics and counts at the top level
- Use expandable cards, drawers, or drill-down pages for detail
- Collapse by default; let the user choose what to expand
- Never show raw data (full transcripts, all fields) on a summary screen

**Good:** A client card shows health score, risk level, and overdue count. Click to expand shows individual action items with descriptions.
**Bad:** A client page renders 40 action items, 12 meeting transcripts, and a full history table on first load.

## 4. Act without leaving (Inline action)

**Test:** Can the user complete the most common action without navigating to another page?

- Place edit, complete, assign, close, and resolve controls directly on the item
- Use inline editing (click to edit) rather than "edit page" flows
- Provide single-click actions: "Assign to Acme", "Mark complete", "Skip"
- Dropdowns and modals are fine; page navigation is not

**Good:** A review queue card has "Assign to [Client]" and "Skip" buttons right on the card.
**Bad:** The user clicks a meeting title, goes to a detail page, scrolls to find an "assign" link, picks a client from a separate page, then navigates back.

## 5. Make mistakes cheap (Reversible operations)

**Test:** Does every destructive or state-changing action offer an undo?

- Show a toast with "Undo" for 5 seconds after any state change (dismiss, complete, assign, delete)
- Store the previous state so undo actually works, not just a UI illusion
- Use soft deletes where possible (mark as dismissed, not permanently removed)
- Avoid confirmation dialogs for low-risk actions; use undo instead. Reserve "Are you sure?" for truly irreversible actions (e.g. deleting a client)

**Good:** User clicks "Dismiss" on an alert. A toast appears: "Alert dismissed. Undo (5s)". Clicking undo restores it instantly.
**Bad:** User clicks "Dismiss". A modal asks "Are you sure you want to dismiss this alert?" with OK/Cancel.

## 6. Same place every time (Information zoning)

**Test:** If the user looks at the same screen region they looked at yesterday, do they find the same type of information?

- Divide the page into consistent spatial zones: strategic (top), portfolio (middle), tactical (bottom)
- Keep zone assignments stable across pages and sessions
- Navigation, filters, and controls live in a fixed position (top bar or sidebar)
- Never rearrange layout based on data volume or screen content

**Good:** The dashboard always shows KPI summary cards at top, client portfolio grid in the middle, and action item list at the bottom.
**Bad:** The dashboard rearranges sections based on which has the most items, so the user has to hunt for the action items each time.
