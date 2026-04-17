# client-delivery/

**Artifacts that leave the building.** Decks, reports, CVs, cover letters, knowledge syncs — anything a client, candidate, or external stakeholder will read.

Unlike the workflow-phase folders (`define/`, `plan/`, `build/`...), this folder is organized by **artifact type**, not phase.

| Skill | Produces |
|---|---|
| `pptx` | PowerPoint decks — create, read, edit, combine, split. Handles templates, layouts, speaker notes. |
| `frontend-slides` | Animation-rich HTML presentations from scratch or by converting PPTX. |
| `internal-comms` | Status reports, leadership updates, 3P updates, company newsletters, FAQs, incident reports. |
| `comms-voice` | Consistent house voice applied to any prose. **Template skill — fork and customize.** |
| `notion-meeting-intelligence` | Pre-reads and agendas from Notion context, enriched with research. |
| `notion-research-documentation` | Comprehensive research documentation synthesized across a Notion workspace. |
| `notion-knowledge-capture` | Turn conversations and discussions into structured wiki pages. |
| `cv-builder` | Tailored CVs/resumes optimized for a specific job role. Produces clean `.docx`. |
| `cover-letter` | Role-tailored cover letters that complement a CV. Produces clean `.docx`. |

## The rule

Every artifact in this folder should pass `ai-writing-check` (from `review/`) before it leaves. Clients smell AI tells.
