# PRD structure

## Sections (in order)

1. **Business context** - 2-3 sentences. Problem sized in dollars. Link to the memo for full ROI case.
2. **Goals** - 3 measurable goals with targets. Speed, completeness, adoption. Cite comparable deployments.
3. **Scope** - in-scope features (F1-F8 pattern), backlog table (feature, description, why cut, returns if), design principles (4-5, no overlap with constraints), prerequisites (client-provided), engagement structure (3 phases with deliverables).
4. **Users and pain points** - 3 personas with names. As-is workflow with time estimates. To-be workflow with expected improvement. Pain point summary table.
5. **User experience** - workflow diagram and UI mockup. No prose descriptions of flows if diagrams exist.
6. **Features and acceptance criteria** - Notion database. v0/v1 split per feature. Bullet-pointed ACs per row. MoSCoW priorities. Assumptions to validate column. Critical path documented above the database.
7. **Success metrics** - baseline vs target table, eval-driven development section (what we measure, thresholds, how the test set grows, human review), adoption metrics table.
8. **Constraints, dependencies, assumptions** - assumptions validated in discovery. Constraints are hard limits (security, compliance, timeline, deployment). Dependencies have owner, what's blocked, and fallback if late.
9. **Risks** - top 5-7 in plain text with likelihood, impact, mitigation. Full register in appendix.
10. **Open questions** - ranked by timing (discovery vs before Phase 2).
11. **Milestones** - table with milestone, when, what is delivered, gate decision.
12. **Appendix A: Cost strategy** - engagement cost, inference cost over time, expected value returned, ROI summary, capacity and buffer table, cut list.
13. **Appendix B: Risk register** - Notion database with ID, risk, likelihood, impact, mitigation, owner.

## Feature database conventions

- Title property: "Acceptance Criteria" (bullet list)
- Feature select options: F1-F8 with (v0) and (v1) variants, plus "Non-functional requirements", "Graceful degradation", "Backlog"
- v0 = skeleton by end of Phase 1. Must priority.
- v1 = production quality in Phase 2-3. Must, Should, or Could priority.
- Backlog = out of scope for MVP. Should or Could priority. Include ACs so the scope is clear if pulled in.
- Each AC row combines multiple related criteria into bullets, not one AC per row.
- Assumptions to validate column: what could change this requirement. Hyphen if none.

## v0/v1 split guidance

v0 is the minimum that proves the pipeline works end-to-end. It unblocks the other engineer.

| Feature | v0 (skeleton) | v1 (production) |
|---------|--------------|-----------------|
| Ingestion | Parse PDF/Word, paragraph chunking, basic metadata | Section-aware chunking, table detection, permission tagging, batch scheduling |
| Search | Vector similarity only | Add keyword, RRF, permission filtering, freshness boost, strategic rejection |
| Synthesis | Prompt with numbered passages, return cited answer | Streaming, token budget, response length control, 2 rounds of prompt tuning |
| Query UI | Text input, display plain response | Streaming display, character counter, disclaimer |
| Source viewer | Click citation, show passage text | Highlighted passage in context, metadata, deep link, multi-citation |
| Confidence | Show High/Med/Low label | Derived from signals, validated formula, source spread, refinement suggestions |
| Export | Clipboard plain text | Rich text HTML, PDF, citation links |
| Logging | Log query + response + timestamp | Full record, append-only store, thumbs up/down, queryable by eval team |
| Access control | SSO login, redirect on failure | Permission sync from DMS, query-time filtering, admin role |
