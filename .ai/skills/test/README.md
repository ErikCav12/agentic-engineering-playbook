# test/

**Verification in browser and pipeline.** Goes beyond unit tests to simulate real users and real traces.

| Skill | Use when |
|---|---|
| `playwright-testing` | Writing or running Playwright E2E tests to simulate real user flows, check responsive layouts, or run visual regression. |
| `build-review-interface` | Building a custom browser-based annotation interface for reviewing LLM traces and collecting structured feedback. |

## Relationship to `evals/`

`test/` covers deterministic verification (does the button work, does the flow complete). `evals/` covers LLM-output verification (is the answer faithful, is the tone right).
