# build/

**Implementation loop.** Turn an approved plan into working code, one vertical slice at a time.

| Skill | Use when |
|---|---|
| `implement` | Executing an approved plan file step by step. Reads the plan, creates tasks, builds slices, runs tests, commits. |
| `tdd` | Enforcing test-driven discipline: failing test → minimal code → refactor. |
| `craft` | Reviewing or guiding code through the Clean Code / Pragmatic Programmer lens. Catches naming, coupling, hidden side effects. |

## Flow into `review/`

Once a slice compiles and tests pass, it moves to `review/` for correctness and adversarial checks before merging.
