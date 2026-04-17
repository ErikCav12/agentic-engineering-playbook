# `.ai/skills/`

Skills organised by workflow phase, following the [Agentic Engineering Playbook](https://erikcav12.github.io/agentic-engineering-playbook/).

## Structure

Skills live in folders that map to the phases of a build cycle. Each folder has its own `README.md` explaining what goes there and how it connects to adjacent phases.

For the full **domain × phase** mapping showing every cell each skill participates in, see [MATRIX.md](MATRIX.md).

| Folder | Phase |
|---|---|
| [`define/`](define/) | Specification and research |
| [`plan/`](plan/) | Translation to a buildable form |
| [`build/`](build/) | Implementation loop |
| [`review/`](review/) | Quality gates |
| [`test/`](test/) | Verification in browser and pipeline |
| [`iterate/`](iterate/) | Bounded self-healing |
| [`evals/`](evals/) | Quality measurement for AI systems |
| [`ship/`](ship/) | Get changes out the door |
| [`closeout/`](closeout/) | End-of-cycle learnings |
| [`client-delivery/`](client-delivery/) | Artifacts that leave the building (by type, not phase) |
| [`skills/`](skills/) | Meta — skills for building skills and MCP servers |

## Skill anatomy

Each skill is a directory containing:

- `SKILL.md` — frontmatter (`name`, `description`) + body. Under 500 lines.
- `references/` (optional) — supporting docs, templates, examples.
- `scripts/` (optional) — shell scripts or helper code the skill invokes.

Skills are treated as code: reviewed in PRs, versioned in Git, and kept under 500 lines so they stay usable.

## Adding a new skill

1. Use the `skill-creator` skill (in [`skills/`](skills/)) to structure it.
2. Place it in the folder that matches the workflow phase.
3. Update that folder's `README.md` to list it.
4. Open a PR.

## Customising for your project

Many skills in this repo were written against a specific context and then generalised. A few are intentionally **templates** — most notably `comms-voice` and `onboard/references/locked-decisions.md` — which you should fork and fill in with your own voice rules or locked architecture decisions.
