---
name: cover-letter
description: >
  Write compelling, role-tailored cover letters that complement a CV and make a persuasive case for
  interview. Use when the user wants to write, draft, tailor, or improve a cover letter for a specific
  role. Triggers on "write a cover letter", "cover letter for [role]", "draft my cover letter",
  "/cover-letter", or any request involving cover letter creation or editing. Pairs with cv-builder
  when both are needed for an application. Produces a clean .docx file ready for submission.
---

# Cover Letter Builder

Write a cover letter so specific to the role and company that it couldn't work anywhere else.

## Workflow

1. **Gather inputs** — Collect job description, CV/background, and any company research
2. **Analyse the role** — Extract requirements, hiring signals, and company context
3. **Select format** — Choose the right structure for the candidate's situation
4. **Draft the letter** — Write 300-400 words following the structure below
5. **AI authenticity pass** — Invoke `/ai-writing-check` on all prose
6. **Output** — Save as `.docx`

## Step 1: Gather Inputs

Ask the user for:
- The **job description** (paste or file)
- Their **CV or career background** (paste, file, or conversation) — if `/cv-builder` was just used, reuse that context
- Any **connection to the company** (referral, mutual contact, insider knowledge)
- **Specific achievements** they want to highlight that expand on their CV

If the user has a personal connection to the company or hiring manager, flag it — this belongs in the opening.

## Step 2: Analyse the Role

From the job description, extract:
- **Top 3 requirements** — the skills/experience the employer cares about most
- **Company context** — recent launches, growth stage, industry challenges, stated values
- **Keywords** — for natural ATS integration (never keyword-stuff)
- **Writing-skill signal** — if the role values communication (marketing, leadership, client-facing), the letter carries extra weight

## Step 3: Select Format

Choose based on the candidate's situation:

| Situation | Format | See |
|---|---|---|
| Most roles (default) | **Problem-Solution** | [references/formats.md](references/formats.md) § Problem-Solution |
| Entry-level or career change | **Skills-Focused** | [references/formats.md](references/formats.md) § Skills-Focused |
| Senior / executive roles | **Achievement-Led** | [references/formats.md](references/formats.md) § Achievement-Led |

## Step 4: Draft the Letter

### Core Rules

- **300-400 words.** Three paragraphs. Half a page. No exceptions.
- **Opening paragraph (75-100 words):** Name the role, show immediate relevance, demonstrate genuine interest in *this specific company*. If a personal connection exists, mention it here.
- **Body paragraph (150-200 words):** 1-2 achievement stories with measurable results using **SOAR** (Situation, Obstacle, Action, Result). Connect directly to the role's top requirements. **Describe the process, not just outcomes** — walk through how you actually worked (e.g., Discovery → requirements → architecture → implementation → change management). Showing *how* you work is more convincing than naming a project and its result, especially for client-facing roles.
- **Closing paragraph (50-75 words):** Restate value, express enthusiasm, include a clear call to action. **Close with mission alignment** — reference the company's specific mission, not a generic "I'd welcome a conversation."

### Carried Over from cv-builder

These rules apply equally to cover letters:
- **Never use real client names** — anonymise with descriptive labels (e.g., "Major European OEM", "FTSE 100 Retailer"). See cv-builder's client confidentiality guidance.
- **Spell out acronyms on first use** — e.g., "Application Tracking System (ATS)"
- **Quantify impact** — metrics make claims credible
- **Never mirror job description language verbatim** — rephrase to show genuine understanding

### Tone Rules

- **Be honest about where you are in your development.** "I am rapidly developing my ability to build and ship" is more credible than "I can build, I can ship." Self-awareness reads as maturity, especially for career changers.
- **Lead with motivation, not just capability.** Don't only claim you *can* do the work — show you *want* to. "I enjoy working with engineering customers onsite" is warmer and more convincing than "I am able to work with engineering customers."
- **Justify text in HTML output** for a polished, professional appearance when printing to PDF.

### What to Never Write

- "I am writing to apply for..." — the hiring manager knows why you're writing
- "To Whom It May Concern" — research the hiring manager's name; if unavailable, use "Dear Hiring Team"
- "I hope this finds you well" — skip it entirely
- "I believe I would be a great fit" — show it, don't say it
- "Please do not hesitate to contact me" — use "I'd welcome a conversation about..." instead
- Any sentence that could apply to any company — if you can swap the company name and it still works, rewrite it

## Step 5: AI Authenticity Pass

After drafting, invoke `/ai-writing-check` to scan and revise all prose. 80% of hiring managers can detect generic AI content, and nearly 1 in 5 will reject applications that appear fully AI-generated.

Apply all revisions before generating the final document.

## Step 6: Output as .docx

Generate using `python-docx`.

Formatting:
- **Font**: Calibri, 11pt body
- **Margins**: 2.5cm all sides
- **Header**: Full name, phone, email, LinkedIn URL (clickable)
- **Date and recipient**: Below header, before salutation
- **No fancy layouts** — plain text, left-aligned
- **File name**: `{FirstName}_{LastName}_Cover_Letter.docx`

Save to current working directory unless the user specifies otherwise.
