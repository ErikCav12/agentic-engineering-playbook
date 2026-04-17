---
name: ai-writing-check
description: Detect and remove AI writing tells from text. Use when writing or reviewing any prose — emails, pitch decks, website copy, articles, reports, documentation — to ensure it reads as authentically human-written. Triggers on "check for AI tells", "make this sound human", "remove AI writing", "de-AI this", "/ai-check", or any request to review or write text that should not read as AI-generated.
---

# AI Writing Check

Review or write text that is free of detectable AI writing patterns. Based on research-confirmed tells from Wikipedia's Signs of AI Writing, academic studies, and journalism investigations.

## Modes

**Review mode** — User provides existing text. Scan it, flag issues, suggest rewrites.
**Write mode** — User asks to write something. Apply anti-AI-tell rules while drafting.

## Review Mode Workflow

1. Read [references/ai-tells.md](references/ai-tells.md) for the full tell catalogue
2. Scan the text for tells across all categories
3. Report findings grouped by severity:
   - **Red flags** — strong AI signals (vocabulary clusters, significance inflation, participle tails, challenges formula)
   - **Yellow flags** — moderate signals (individual overused words, copula avoidance, rule-of-three)
   - **Style notes** — minor patterns that contribute to an AI feel (em dash density, formatting uniformity)
4. For each flagged passage, provide:
   - The original text
   - What makes it an AI tell
   - A rewritten alternative that sounds human
5. Provide an overall AI-tell score: **Clean** / **Minor tells** / **Needs rewrite**

## Write Mode Rules

When writing text that must not read as AI-generated, follow these rules:

### Vocabulary — Never Use These Unprompted
delve, underscore (as verb), showcase, foster, garner, interplay, intricate/intricacies, pivotal, tapestry (abstract), landscape (abstract), testament, vibrant, enduring, enhance, crucial, Additionally (sentence-opening), align with, encompassing, cultivating, resonate with, nestled, in the heart of, groundbreaking (figurative), renowned, diverse array, boasts a, exemplifies, commitment to, profound

### Structure — Avoid These Patterns
- Sentences ending with "-ing" analytical phrases ("contributing to...", "highlighting...")
- "serves as" / "stands as" / "represents" where "is" works
- "features" / "offers" / "boasts" where "has" works
- "Not just X, but also Y" parallelisms
- "Despite its..., faces challenges..." formula
- Compulsive rule-of-three lists
- "from X to Y" false ranges with no real scale
- Em dashes for emphasis where commas or parentheses work
- Bolded inline headers on every bullet point

### Tone — Sound Like a Person
- Use "is" and "has" freely. Simple verbs are human
- Vary sentence length. Mix short and long. Fragment occasionally
- Be specific. "The A9 north of Inverness is single-track for 40 miles" beats "the scenic and winding Highland roads"
- State facts without inflating their significance
- Let the reader decide if something is important. Don't announce it
- Use contractions where natural (it's, don't, won't)
- Opinions can be direct. "This is a problem" not "This represents a significant challenge"
- Skip the summary paragraph. If you've said it, don't re-say it

### Formatting
- Sentence case for headings, not Title Case For Every Word
- Bold sparingly, not mechanically on every key term
- Prefer prose over bullet lists when the content flows naturally
- No emoji decoration on headers or bullets (in professional writing)
