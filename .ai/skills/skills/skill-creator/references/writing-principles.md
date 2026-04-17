# Writing Principles for Skills

How to write skill directives that actually work. Read this before writing or editing SKILL.md content.

## Write directives, not wisdom

State what to do, not why. The agent needs instructions, not persuasion.

**Bad:** "Do not force domain experts to read raw JSON. This is the single most common annotation bottleneck. Domain experts are not engineers."

**Good:** "Format all data in the most human-readable representation for the domain."

**Bad:** "It's worth noting that using ROUGE scores as primary evaluation metrics is problematic because they measure surface-level textual overlap..."

**Good:** "Use binary pass/fail evaluators grounded in specific failure modes. Do not use ROUGE, BERTScore, or cosine similarity as primary evaluation metrics."

## Cut general knowledge

Only include information the agent wouldn't already know. The agent knows what JSON is, how Python imports work, what a spreadsheet is, and what frameworks exist.

**Cut:**
- What things are ("A trace is the complete record of...")
- Why things matter ("Error analysis is the highest-ROI activity...")
- Framework lists ("You can use FastHTML, Streamlit, Gradio, or...")
- Motivation ("Spreadsheets fail because...")
- Academic citations and quotes

**Keep:**
- Domain-specific procedures the agent wouldn't know
- Templates with concrete examples
- Formulas and thresholds
- Anti-patterns specific to the domain

## Scope to the build task

Every sentence must help the agent build an artifact or guide the user through a process.

**Cut:** process advice ("schedule weekly review sessions"), organisational guidance ("assemble a team of 3-5 annotators"), project management ("budget 60-80% of development time for...").

**Litmus test:** "Does this sentence help the agent do its job?" If not, cut it.

## Start with good defaults

Present the simplest correct approach first. State prerequisites for advanced techniques explicitly.

**Bad:** Listing random sampling, uncertainty sampling, and failure-driven sampling as equivalent options.

**Good:** "Start with a random sample. If you have automated evaluators, add uncertainty sampling (traces where evaluators disagree). If you have production monitoring, add failure-driven sampling (traces that triggered guardrails or user complaints)."

## Be concrete

Vague directives are useless. Show what good looks like with before/after examples.

**Bad:** "Write clear pass/fail criteria."

**Good:**
```
Pass: The email addresses the client by name and references
at least one property from their saved search.
Fail: The email uses a generic greeting ("Dear customer") or
mentions no properties from the client's saved search.
```

## Convert warnings into directives or anti-patterns

Never write a "What NOT to Do" section full of paragraph-length explanations.

**Option 1 — Integrate as directives** in the main instructions:
- "Use binary labels, not Likert scales" (in the feedback collection section)
- "Show the full trace, not just the final output" (in the data display section)

**Option 2 — List as concise anti-patterns** at the end of the skill:
- Using ROUGE or cosine similarity as primary evaluation metrics
- Building evaluators for failures you haven't observed in traces
- Rating outputs on a 1-5 scale instead of binary pass/fail

Anti-patterns: one line each. If it takes a paragraph to explain, convert it to a directive in the main instructions.

## Use action-oriented naming

Skill names should describe what the agent will do:
- `validate-evaluator` not `evaluation-helpers`
- `write-judge-prompt` not `judge-prompts`
- `error-analysis` not `analysis-tools`

## Test with a fresh instance

After writing a skill, test it with a fresh agent instance on a realistic task. The author knows too much context — a fresh instance reveals gaps in the instructions.

For skills producing a UI or application, include a testing section that uses Playwright for verification (screenshots for visual review, scripted interactions for functional testing).
