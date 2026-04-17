# Story Point Scale

| Points | Label | Example |
|--------|-------|---------|
| 1 | Trivial | Update an environment variable, add a config flag |
| 2 | Small | Add logging to track token usage, simple UI tweak |
| 3 | Moderate | Build a prompt versioning system, SSO integration |
| 5 | Medium | Chatbot integration, LLM synthesis with citations |
| 8 | Large | RAG pipeline with chunking, embedding, retrieval |
| 13 | Very large | Multi-agent workflow routing across billing, support, and sales |

## Estimation rules

- Use Fibonacci-adjacent values only (1, 2, 3, 5, 8, 13). No 4, 6, 7, 9, 10, 11, 12.
- If an item falls between two values, round up.
- If an item exceeds 8, split it into sub-items. Only use 13 for items that genuinely cannot be decomposed.
- Items over 5 points should have sub-tasks visible in sprint planning even if the roadmap shows one line.

## Capacity defaults

- 5 points per engineer per week (full-time)
- Adjust proportionally for part-time: 33% = ~1.7 pts/week
- Buffer target: 15-20% of total capacity left unallocated
- Duration estimate: Story Points / 5 pts per week, converted to business days (5 days/week). Minimum 2 days per item.

## v0/hardening split

When a feature is on the critical path and blocks other engineers, split it:

- **v0**: minimum working version that unblocks downstream work. Typically 40-60% of the full points.
- **Hardening**: production quality. Adds the remaining scope (streaming, error handling, performance, edge cases).

Example: "F3-G: LLM synthesis with citations" (5pts total)
- v0: "Basic synthesis with citations" (3pts) - prompt with numbered passages, returns cited answer
- Hardening: "Streaming, token budget, response control" (3pts) - adds streaming proxy, budget enforcement, length control

The v0 item stays in Phase 1. The hardening item goes to Phase 2 with a Blocked By relation to the v0 item.
