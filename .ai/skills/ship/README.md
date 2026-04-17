# ship/

**Getting changes out the door.** Commit, push, PR, propagate.

| Skill | Use when |
|---|---|
| `compushar` | Commit, push, and create/update a pull request in one move. Handles the full local → GitHub PR pipeline with preflight safety checks. |
| `sync-docs` | Propagate locked decisions into CLAUDE.md, sprint plans, system diagrams, and other upstream docs. Run after any decision that changes architecture or scope. |

## The rule

Nothing ships without `sync-docs` if the change affected a decision recorded elsewhere. Stale docs are worse than missing docs.
