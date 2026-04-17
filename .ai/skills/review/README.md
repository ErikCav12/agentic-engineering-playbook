# review/

**Quality gates.** Code and document review before anything ships.

| Skill | Use when |
|---|---|
| `code-review` | Standard review with test execution. Covers quality, correctness, conventions. |
| `code-review-critical` | Adversarial review. Use for auth, money, migrations, or anything where failure hurts. |
| `document-review` | Refining brainstorm or plan documents before proceeding to the next workflow step. |
| `ai-writing-check` | Detecting and removing AI writing tells from prose. Run on every doc, email, and slide before it leaves. |

## Relationship to other phases

- Pairs with `build/` — review gates every slice before merge.
- Pairs with `client-delivery/` — `ai-writing-check` and `document-review` run on every client-facing artifact.
