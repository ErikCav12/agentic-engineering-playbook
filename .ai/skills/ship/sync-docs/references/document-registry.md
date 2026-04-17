# Document Registry

Each project that uses /sync-docs must have a `.sync-docs.json` in its root directory. This file defines which documents to sync and what each contains.

## Registry Format

```json
{
  "documents": [
    {
      "path": "CLAUDE.md",
      "type": "source-of-truth",
      "description": "Project conventions, architecture, decisions, scope",
      "sections": ["stack", "architecture", "models", "api", "conventions", "scope", "decisions"]
    },
    {
      "path": "mvp-sprint-plan.html",
      "type": "plan",
      "description": "Sprint timeline, checkpoints, gap analysis",
      "sections": ["scope", "decisions", "timeline", "checkpoints", "architecture", "dashboard", "gaps"]
    },
    {
      "path": "system-diagram.html",
      "type": "diagram",
      "description": "Visual system architecture and data flow",
      "sections": ["overview", "flow", "scoring", "api", "files"]
    },
    {
      "path": "docs/brainstorms/*.md",
      "type": "brainstorm",
      "description": "Design decisions and rationale",
      "sections": ["wizard", "scoring", "dashboard", "ux", "frontend"]
    }
  ]
}
```

## Document Types

- **source-of-truth**: The canonical reference. Other documents derive from this. CLAUDE.md is always source-of-truth.
- **plan**: Sprint plans, timelines, gap analysis. Derived from source-of-truth + brainstorms.
- **diagram**: Visual representations. Derived from source-of-truth.
- **brainstorm**: Design rationale and exploration. Feeds into source-of-truth when decisions are locked.

## Sync Direction

```
brainstorms (decisions made) ──► CLAUDE.md (source of truth)
CLAUDE.md ──► sprint plan (scope, timeline, architecture)
CLAUDE.md ──► system diagram (architecture, models, API, flow)
```

Brainstorms feed UP into CLAUDE.md. CLAUDE.md feeds DOWN into plan and diagram. Never sync laterally (plan → diagram) without going through CLAUDE.md.
