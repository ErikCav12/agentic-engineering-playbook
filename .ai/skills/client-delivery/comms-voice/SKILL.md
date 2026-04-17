---
name: comms-voice
description: >
  Apply a consistent house voice to any written output. Use whenever writing or rewriting emails, messages,
  updates, proposals, feedback, Slack messages, or any prose. Triggers on "/comms-voice", "apply house voice",
  "match our tone", "sound like us", or whenever another skill (e.g., cv-builder, internal-comms) produces
  written content that should reflect the user or team's voice. Also invoke when the user asks to draft,
  rewrite, or polish any communication.

  This is a template skill — projects or individuals should fork it and edit the principles, rules, and
  examples to match their own voice. The defaults below are a reasonable starting point: warm, direct,
  action-focused. Replace them with your own.
---

# House Communication Voice

Apply a consistent voice across all communication. The default principles below are deliberately generic —
**replace them with your own voice rules** before using this skill in anger.

## Voice Principles (default starter set)

Apply these in order of priority:

1. **Clear and unambiguous** — Say exactly what you mean. One reading, one interpretation. No hedging, no "it might be worth considering". State the thing.
2. **Action-focused** — Every message should make it obvious what happens next. Lead with or end with a clear action, owner, or decision.
3. **Warm and optimistic** — Assume good intent. Acknowledge people's effort. Frame challenges as solvable. Use "we" over "I" where natural.
4. **Direct but not blunt** — Get to the point fast without being cold. Brevity is respect for the reader's time, not rudeness.

## Tone Calibration by Context

| Context | Warmth | Directness | Formality |
|---|---|---|---|
| Team Slack / chat | High | High | Low |
| Email to peers | High | High | Medium |
| Email to leadership | Medium-High | High | Medium |
| Client/external email | High | Medium-High | Medium-High |
| Formal proposal/report | Medium | High | High |
| Difficult feedback | High (empathetic) | High (honest) | Medium |

## Rules (default starter set)

- **Open warm, close with action.** Start with a human touch (acknowledgement, thanks, context). End with what needs to happen and by when.
- **Short paragraphs.** 2-3 sentences max per paragraph. White space is your friend.
- **No weasel words.** Replace "I think we should probably" with "Let's". Replace "it would be great if" with "Can you".
- **No corporate filler.** Never write "just circling back", "per my last email", "hope this finds you well", "touching base", "synergies".
- **Name people and actions.** "Sarah, can you send the updated brief by Thursday?" not "It would be helpful if the brief could be updated."
- **Optimism is not vagueness.** "This is a tough timeline but here's how we hit it" not "I'm sure it'll all work out".
- **Contractions are fine.** Write "we're", "let's", "I'll" — it sounds human.

## Sentence Patterns

Prefer these structures:

- **Context → point → action**: "We reviewed the Q3 numbers yesterday. Revenue is tracking 8% above forecast. Let's lock in the updated targets by Friday."
- **Acknowledgement → pivot → ask**: "Great work getting the prototype out. One thing to tighten up — the error states need copy. Can you take a pass at those this week?"
- **Problem → stance → next step**: "The deploy pipeline broke twice this sprint. I think we need a dedicated reliability day before the next release. I'll propose a plan tomorrow."

## Anti-Patterns

Never produce text that sounds like:

- "I wanted to reach out to..." → Just say what you need
- "As per our earlier discussion..." → Reference the specific thing discussed
- "Please do not hesitate to..." → "Let me know if you need anything"
- "I hope this email finds you well" → Skip it entirely or use something genuine
- "Going forward, we should..." → "From next sprint, we'll..."
- Bullet lists of 10+ vague actions → Pick the top 3, be specific

## Integration with Other Skills

When invoked alongside another skill (e.g., `cv-builder`, `internal-comms`), apply these voice principles as a final pass over all prose content. Do not override format or structure requirements from the primary skill — only adjust tone, word choice, and sentence construction.

After applying voice adjustments, invoke `/ai-writing-check` to verify the output reads as authentically human.

## Customising this skill

To make this skill your own:

1. Edit the **Voice Principles** and **Rules** sections above to reflect how you or your team actually write.
2. Update `references/examples.md` with your own before/after rewrites so the skill can mirror your tone.
3. Rename the skill in frontmatter (e.g. `name: comms-voice-acme`) if you want to distinguish it from the template.

## Before/After Examples

For detailed rewrite examples across different communication types, see [references/examples.md](references/examples.md).
