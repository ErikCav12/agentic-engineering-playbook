# Locked Architecture Decisions — Template

Projects that use the `onboard` skill can keep a file named `locked-decisions.md` in their own copy of `onboard/references/` (or in `.ai/context/`) to record non-negotiable technical choices. The onboard skill reads it during Phase 1 and refuses to suggest alternatives.

Keep it short. This is a guardrail, not documentation.

## Use

| Decision | Detail |
|----------|--------|
| Frontend | [e.g. React + Vite + TypeScript + Tailwind] |
| Backend | [e.g. FastAPI, Express, Rails] |
| Database | [e.g. Postgres + Supabase, MySQL, DynamoDB] |
| AI / LLM | [e.g. raw Anthropic SDK, no orchestration framework] |
| Streaming | [e.g. SSE, WebSockets, polling] |
| Observability | [e.g. Langfuse, Datadog, OpenTelemetry] |
| Cache | [e.g. in-memory LRU, Redis] |
| Validation | [e.g. Pydantic, Zod] |

## Do NOT use

| Banned | Why |
|--------|-----|
| [Library/pattern] | [One-line reason — past incident, team preference, compliance] |

## Notes

- List only decisions that have been made and should not be re-litigated. Open questions belong in the spec, not here.
- Each banned item should have a *why* so Claude can judge edge cases instead of blindly refusing.
- Revisit quarterly; delete entries that no longer apply.
