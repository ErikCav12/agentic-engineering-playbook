# iterate/

**Bounded self-healing.** When something breaks, investigate and fix — but don't loop forever.

| Skill | Use when |
|---|---|
| `systematic-debug` | Four-phase methodology: investigate root cause *before* writing any fix. Enforces "no fix without diagnosis". |
| `fix-the-things` | Eliminate all lint, type, and test failures. Use when CI is red across the board. |

## The rule

Fixes that need more than two iterations are a sign the diagnosis is wrong. Stop, re-read the error, and go back to `systematic-debug` Phase 1 (observe) rather than guessing harder.
