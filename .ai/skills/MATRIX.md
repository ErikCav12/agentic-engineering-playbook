# Skill Matrix

Every skill in this repo mapped to its position(s) in the [playbook matrix](https://erikcav12.github.io/agentic-engineering-playbook/#02).

The matrix is **domain × phase**. A skill can live in one folder on disk but appear in multiple cells — `onboard` fires in every domain's Plan column, `capture` fires in every domain's Close-out.

The folder a skill sits in (e.g. `plan/onboard/`) reflects its **primary phase**. This doc shows every cell it participates in.

---

## By Domain (rows)

### Frontend

| Phase | Skills |
|---|---|
| Define | `brainstorming`, `research`, `human-centred-design` |
| Plan | `onboard`, `frontend-design` |
| Build | `implement`, `tdd`, `craft` |
| Review | `code-review`, `code-review-critical`, `craft` |
| Test | `playwright-testing`, `build-review-interface` |
| Iterate | `systematic-debug`, `fix-the-things` |
| Ship | `compushar`, `handoff-test` |
| Close-out | `sprint-wrap`, `capture` |

### Architecture

| Phase | Skills |
|---|---|
| Define | `research`, `intent`, `ai-scoping` |
| Plan | `onboard`, `architecture-diagram`, `excalidraw`, `notion-spec-to-implementation` |
| Build | `craft` |
| Review | `code-review-critical`, `document-review` |
| Test | *(integration + contract tests — no named skill)* |
| Iterate | `systematic-debug` |
| Ship | `sync-docs`, `compushar` |
| Close-out | `capture`, `sprint-wrap` |

### Backend

| Phase | Skills |
|---|---|
| Define | `brainstorming`, `research`, `intent` |
| Plan | `onboard` |
| Build | `implement`, `tdd`, `craft` |
| Review | `code-review`, `code-review-critical` |
| Test | `tdd` |
| Iterate | `systematic-debug`, `fix-the-things` |
| Ship | `compushar`, `sync-docs` |
| Close-out | `capture`, `sprint-wrap`, `handoff-test` |

### QA & test

| Phase | Skills |
|---|---|
| Define | `error-analysis` |
| Plan | `onboard` |
| Build | `tdd` |
| Review | `code-review-critical` |
| Test | `playwright-testing`, `build-review-interface` |
| Iterate | `fix-the-things`, `systematic-debug` |
| Ship | `compushar`, `handoff-test` |
| Close-out | `capture` |

### DevOps

| Phase | Skills |
|---|---|
| Define | `research` |
| Plan | `onboard`, `architecture-diagram` |
| Build | `implement` |
| Review | `code-review-critical` |
| Test | `playwright-testing` |
| Iterate | `fix-the-things`, `systematic-debug` |
| Ship | `compushar` |
| Close-out | `sprint-wrap`, `capture` |

### Evals & quality

| Phase | Skills |
|---|---|
| Define | `error-analysis` |
| Plan | `eval-driven-development`, `eval-audit` |
| Build | `write-judge-prompt`, `generate-synthetic-data` |
| Review | `validate-evaluator` |
| Test | `evaluate-rag` |
| Iterate | `eval-audit` |
| Ship | *(release gated on eval score)* |
| Close-out | `capture` |

### Client delivery

| Phase | Skills |
|---|---|
| Define | `ai-scoping`, `ai-strategy-deliverable`, `intent-interview`, `idea-to-launch` |
| Plan | `onboard`, `research`, `roadmap-review` |
| Build | `pptx`, `frontend-slides`, `internal-comms`, `cv-builder`, `cover-letter`, `notion-meeting-intelligence`, `notion-research-documentation`, `notion-knowledge-capture` |
| Review | `ai-writing-check`, `comms-voice`, `document-review` |
| Test | `handoff-test` |
| Iterate | `document-review`, `ai-writing-check` |
| Ship | `compushar`, `sync-docs` |
| Close-out | `sprint-wrap`, `capture` |

### Skills repo

| Phase | Skills |
|---|---|
| Define | `capture`, `skill-creator` |
| Plan | `onboard` |
| Build | `skill-creator` |
| Review | *(PR review — same as code)* |
| Test | *(used in a real session)* |
| Iterate | `capture` |
| Ship | *(commit the skill)* |
| Close-out | `sprint-wrap` |

### Docs

| Phase | Skills |
|---|---|
| Define | `research` |
| Plan | `onboard` |
| Build | *(inline docs alongside code)* |
| Review | `document-review`, `ai-writing-check` |
| Test | *(CI build + link check)* |
| Iterate | `sync-docs` |
| Ship | `sync-docs` |
| Close-out | `handoff-test` |

---

## By Skill (index)

Alphabetical. Each entry shows every `(domain, phase)` cell the skill appears in and where it lives on disk.

| Skill | Folder | Matrix cells |
|---|---|---|
| `ai-scoping` | `define/` | Architecture/Define, Client delivery/Define |
| `ai-strategy-deliverable` | `define/` | Client delivery/Define |
| `ai-writing-check` | `review/` | Client delivery/Review & Iterate, Docs/Review |
| `architecture-diagram` | `plan/` | Architecture/Plan, DevOps/Plan |
| `brainstorming` | `define/` | Frontend/Define, Backend/Define |
| `build-review-interface` | `test/` | Frontend/Test, QA & test/Test |
| `capture` | `closeout/` | Frontend/Close-out, Architecture/Close-out, Backend/Close-out, QA/Close-out, DevOps/Close-out, Evals/Close-out, Client delivery/Close-out, Skills repo/Define & Iterate |
| `code-review` | `review/` | Frontend/Review, Backend/Review |
| `code-review-critical` | `review/` | Frontend/Review, Architecture/Review, Backend/Review, QA/Review, DevOps/Review |
| `comms-voice` | `client-delivery/` | Client delivery/Review |
| `compushar` | `ship/` | Frontend/Ship, Architecture/Ship, Backend/Ship, QA/Ship, DevOps/Ship, Client delivery/Ship |
| `cover-letter` | `client-delivery/` | Client delivery/Build |
| `craft` | `build/` | Frontend/Build & Review, Architecture/Build, Backend/Build |
| `cv-builder` | `client-delivery/` | Client delivery/Build |
| `document-review` | `review/` | Architecture/Review, Client delivery/Review & Iterate, Docs/Review |
| `error-analysis` | `evals/` | QA/Define, Evals/Define |
| `eval-audit` | `evals/` | Evals/Plan & Iterate |
| `eval-driven-development` | `evals/` | Evals/Plan |
| `evaluate-rag` | `evals/` | Evals/Test |
| `excalidraw` | `plan/` | Architecture/Plan |
| `fix-the-things` | `iterate/` | Frontend/Iterate, Backend/Iterate, QA/Iterate, DevOps/Iterate |
| `frontend-design` | `plan/` | Frontend/Plan |
| `frontend-slides` | `client-delivery/` | Client delivery/Build |
| `generate-synthetic-data` | `evals/` | Evals/Build |
| `handoff-test` | `closeout/` | Frontend/Ship, Backend/Close-out, QA/Ship, Client delivery/Test, Docs/Close-out |
| `human-centred-design` | `define/` | Frontend/Define |
| `idea-to-launch` | `define/` | Client delivery/Define |
| `implement` | `build/` | Frontend/Build, Backend/Build, DevOps/Build |
| `intent` | `define/` | Architecture/Define, Backend/Define |
| `intent-interview` | `define/` | Client delivery/Define |
| `internal-comms` | `client-delivery/` | Client delivery/Build |
| `mcp-builder` | `skills/` | *Not in matrix. Referenced in §08 as a first-class harness component.* |
| `notion-knowledge-capture` | `client-delivery/` | Client delivery/Build |
| `notion-meeting-intelligence` | `client-delivery/` | Client delivery/Build |
| `notion-research-documentation` | `client-delivery/` | Client delivery/Build |
| `notion-spec-to-implementation` | `plan/` | Architecture/Plan |
| `onboard` | `plan/` | Frontend/Plan, Architecture/Plan, Backend/Plan, QA/Plan, DevOps/Plan, Client delivery/Plan, Skills repo/Plan, Docs/Plan |
| `playwright-testing` | `test/` | Frontend/Test, QA/Test, DevOps/Test |
| `pptx` | `client-delivery/` | Client delivery/Build |
| `research` | `define/` | Frontend/Define, Architecture/Define, Backend/Define, DevOps/Define, Client delivery/Plan, Docs/Define |
| `roadmap-review` | `plan/` | Client delivery/Plan |
| `skill-creator` | `skills/` | Skills repo/Define & Build |
| `sprint-wrap` | `closeout/` | Frontend/Close-out, Architecture/Close-out, Backend/Close-out, DevOps/Close-out, Client delivery/Close-out, Skills repo/Close-out |
| `sync-docs` | `ship/` | Architecture/Ship, Backend/Ship, Client delivery/Ship, Docs/Iterate & Ship |
| `systematic-debug` | `iterate/` | Frontend/Iterate, Architecture/Iterate, Backend/Iterate, QA/Iterate, DevOps/Iterate |
| `tdd` | `build/` | Frontend/Build, Backend/Build & Test, QA/Build |
| `validate-evaluator` | `evals/` | Evals/Review |
| `write-judge-prompt` | `evals/` | Evals/Build |

---

## Coverage notes

- **Most-used skills (appear in 6+ matrix cells):** `onboard` (8), `capture` (9), `compushar` (6), `research` (6), `code-review-critical` (5), `systematic-debug` (5), `handoff-test` (5), `sprint-wrap` (6).
- **Skills outside the matrix (included for workflow completeness):** `mcp-builder`. Everything else maps to at least one cell.
- **Cells with no named skill:** Architecture/Test, Skills repo/Review-Test-Ship, Docs/Build-Test. These are noted as non-skill activities in the playbook (contract tests, PR review, inline docs, CI).
