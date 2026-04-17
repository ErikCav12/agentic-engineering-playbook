# Cross-document consistency check

Run this after all documents are drafted. Every claim must be traceable.

## Numbers

Check each number appears consistently across all documents:

| Claim | Memo | PRD | Roadmap |
|-------|------|-----|---------|
| Problem size ($) | Must match | Source of truth | N/A |
| Team size | Must match | Must match | Must match (owner count) |
| Engagement cost ($) | Must match | Appendix A | N/A |
| Timeline (weeks) | Must match | Must match | Date range must equal weeks |
| ROI ratio | Mid-range OK | Full range in appendix | N/A |
| Run cost | Top-to-bottom OK | Full range in appendix | N/A |
| Buffer % | N/A | Capacity table | Must match capacity table |
| Story points per owner | N/A | Capacity table | Sum of items per owner |

## Features

- Every feature in the PRD scope section has v0 and v1 rows in the feature database
- Every feature database row maps to at least one roadmap item
- Roadmap item names match feature database Feature select values
- Backlog items in the feature DB match the backlog table in the PRD scope section

## Risks

- Memo's 3 risks appear in PRD section 8
- PRD section 8 risks appear in the risk register (Appendix B)
- Risk IDs are consistent (R1, R2, R3...)

## Phases and timing

- Engagement structure phase descriptions match milestone table
- Milestone dates match roadmap gate dates
- Adoption metrics timing matches roadmap wave dates
- Discovery sprint timing matches roadmap discovery items

## Sources

- Every cited source in the memo body has an entry in the sources list
- No source listed but never cited in the body
- PRD sources match memo sources where they overlap
- Source numbers are sequential with no gaps

## Writing consistency

- No em dashes in any document
- No smart/curly quotes in any database field
- No en dashes (use plain hyphens)
- Consistent spelling (organisation vs organization, synthesise vs synthesize)
- Persona names consistent across all documents
