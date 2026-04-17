---
name: cv-builder
description: >
  Build compelling, tailored CVs/resumes optimized for specific job roles. Use when the user wants to
  create a new CV, update an existing CV, tailor a CV to a job description, improve CV content, or
  anything related to CV/resume writing. Triggers on "build my CV", "tailor my CV", "update my resume",
  "CV for [role]", "help with my CV", "/cv-builder", or any request involving CV or resume creation,
  editing, or optimization. Produces a clean .docx file ready for submission.
---

# CV Builder

Build role-tailored CVs that answer: **"Why should I trust this person with my team, platform, or business?"**

## Workflow

1. **Gather inputs** — Collect the job description and the user's existing CV/career details
2. **Analyse the role** — Extract key requirements, skills, and keywords from the job description
3. **Draft the CV** — Write tailored content following the structure and principles below
4. **AI authenticity pass** — Invoke `/ai-writing-check` on all CV prose to eliminate AI tells
5. **Output** — Save as a clean `.docx` file using `python-docx`

## Step 1: Gather Inputs

Ask the user for:
- The **job description** (paste or file)
- Their **existing CV** or career background (paste, file, or conversation)
- Any **specific achievements, metrics, or projects** they want highlighted

If the user provides a LinkedIn profile or unstructured notes instead of a CV, work with what is given — extract relevant details and ask targeted follow-ups only where critical gaps exist.

## Step 2: Analyse the Role

From the job description, extract:
- **Core requirements** — Must-have skills, experience levels, domain expertise
- **Keywords** — Terms an ATS will scan for; integrate naturally (never keyword-stuff)
- **Hiring signals** — What the employer actually cares about beyond the bullet points (e.g., scale of systems, industry-specific experience, leadership scope)

## Step 3: Draft the CV

Follow the structure and principles in [references/cv-guide.md](references/cv-guide.md).

Key rules:
- **One page** for candidates with <10 years experience; two pages max for 10+ years. Always verify page fit before presenting. See [references/cv-guide.md](references/cv-guide.md) for overflow strategies.
- Every bullet must show **impact** — quantify with metrics where possible
- Use the **STAR framework** (Situation, Task, Action, Result) for achievement bullets
- Tailor the personal statement and achievement emphasis to the specific role
- Never mirror job description language verbatim — rephrase to demonstrate genuine understanding
- Spell out all acronyms on first use — e.g., "Continuous Integration/Continuous Deployment (CI/CD)"
- **Never use real client names** — anonymise with descriptive labels (e.g., "Major European OEM", "FTSE 100 Retailer", "Global Tier-1 Bank"). See [references/cv-guide.md](references/cv-guide.md) for examples.
- Omit: date of birth, full address, photos, irrelevant hobbies

## Step 4: AI Authenticity Pass

After drafting all CV prose, invoke `/ai-writing-check` to scan and revise the content. This ensures:
- No generic AI phrasing ("leverage", "cutting-edge", "passionate about")
- Authentic, human voice throughout
- Varied sentence structure and natural rhythm

Apply the revisions before generating the final document.

## Step 5: Output

Default to `.docx` unless the user requests otherwise.

### Option A: .docx (default — best for ATS)

Generate the CV as a `.docx` file using `python-docx`:

```
pip install python-docx
```

Formatting requirements:
- **Font**: Calibri, 11pt body / 14pt name / 12pt section headings
- **Margins**: 2.5cm all sides
- **Section headings**: Bold, slight spacing above
- **No columns, tables, graphics, or fancy layouts** — ATS systems break on these
- **File name**: `{FirstName}_{LastName}_CV.docx`

### Option B: .html (when the user wants to print to PDF)

HTML gives more layout control for print-to-PDF workflows. Use `@page` and `@media print` rules to ensure A4 sizing. Keep styling minimal — the goal is a clean, readable document, not a designed website. File name: `{FirstName}_{LastName}_CV.html`

Save the file to the current working directory unless the user specifies otherwise.
