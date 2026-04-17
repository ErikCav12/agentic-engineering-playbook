# skills/

**Meta.** Skills for building and integrating other skills.

| Skill | Use when |
|---|---|
| `skill-creator` | Authoring a new skill or updating an existing one. Enforces the skill anatomy: frontmatter, process, anti-rationalisation tables, red flags, under 500 lines. |
| `mcp-builder` | Building an MCP (Model Context Protocol) server that exposes an external service as a set of tools Claude can use. Python (FastMCP) or Node/TypeScript (MCP SDK). |

## Relationship to the rest of the playbook

Every skill in this repo was authored with `skill-creator`. When a pattern recurs across sessions, `capture` surfaces it and `skill-creator` turns it into a reusable skill — that's how this folder grows.
