# AI fit assessment

## Classification criteria

| Fit level | Badge | Criteria |
|-----------|-------|----------|
| **Strong** | Green | Well-understood LLM capability. Clear input/output. Existing data for evaluation. Low risk. |
| **Partial** | Amber | AI helps but doesn't solve alone. Needs engineering + AI. Tiered approach required. |
| **None** | — | Engineering, monitoring, or human problem. AI adds cost without proportional value. |

## Assessment per function

For each client function, evaluate:

1. **Capability match** — Does this map to something LLMs do well? (classification, extraction, summarisation, generation, reasoning over documents)
2. **Data availability** — Is there ground truth for evaluation? Historical records, labelled examples, expert judgments?
3. **Input/output clarity** — Can you define what goes in and what comes out? Ambiguous I/O means ambiguous evals.
4. **Failure tolerance** — What happens when the model is wrong? High-stakes errors (financial, legal, safety) need tighter human-in-the-loop design.
5. **Volume economics** — At the client's scale, does the per-unit cost justify automation? High volume + low per-unit cost = strong case. Low volume + high per-unit cost = weak case.

## Tiered approach pattern (for Partial fit)

When AI partially fits, break the problem into tiers by complexity:

| Tier | Characteristics | Approach | AI role |
|------|----------------|----------|---------|
| 1 | Simple, stable, working | Keep existing solution | None |
| 2 | Occasionally breaks or changes | AI-assisted monitoring/repair | Detection + suggestions |
| 3 | Complex, dynamic | AI-driven with human oversight | Agent-based execution |
| 4 | Resistant to automation | Manual or hybrid | Limited or none |

The tiered approach:
- Avoids the trap of proposing AI for everything
- Keeps existing solutions where they work
- Focuses AI investment where value justifies cost
- Honestly acknowledges what stays manual

## Human-in-the-loop design patterns

| Pattern | When to use | Example |
|---------|------------|---------|
| Review all | Early rollout, low trust | Human reviews every AI classification |
| Exception review | Confidence is established | Human reviews only low-confidence outputs |
| Spot check | Production, high trust | Human reviews random sample on cadence |
| Writer to editor | Document/field population | AI fills fields, human corrects rather than creates |
| Shadow mode | Transition period | AI runs alongside manual process, outputs compared |

Frame the progression: start with high oversight, reduce as accuracy improves and trust builds. Define the accuracy threshold for each transition.

## Failure mode documentation

For each function with Strong or Partial fit, list 3-5 likely failure modes. These demonstrate engineering realism and feed directly into the eval design.

Example failure modes by category:
- **Classification**: ambiguous multi-code cases, ground truth inconsistencies, taxonomy drift
- **Extraction**: hallucinated values, table/layout parsing failures, scanned vs digital PDFs
- **Scraping**: anti-bot detection, JavaScript-rendered content, frequent structural changes
- **Generation**: confident wrong outputs, tone mismatch, outdated information

## Cost modelling

Provide per-unit estimates with ranges. Always include:
- Per-opportunity/document cost at the stated volume
- Annual projection
- Caveat that actuals depend on model selection, prompt length, and architecture

Follow immediately with cost containment measures: pre-filtering, caching, batching, model cascading, fine-tuning, prompt optimisation. Each technique should specify which functions it applies to.

## Eval-driven development integration

For each function assessed as Strong or Partial:
- Define northstar metric (what you're optimising)
- Define guardrail metrics (what must never degrade)
- Propose grader types: deterministic checks first, LLM-as-judge for subjective dimensions, human review for calibration
- Reference the `/eval-driven-development` skill for detailed eval design
