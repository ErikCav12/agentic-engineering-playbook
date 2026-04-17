# Practitioner Frameworks

## Hamel Husain

### Three-Level Evaluation Framework

| Level | Method | Use When |
|-------|--------|----------|
| **Level 1** | Domain-expert assertions — pass/fail on known rules | Answer is objectively verifiable |
| **Level 2** | LLM-as-judge with rubrics | Evaluating subjective qualities (tone, helpfulness, coherence) |
| **Level 3** | Human evaluation | Subjective quality, novel failure modes, calibration |

### Error Analysis (The Foundation)

Before writing any eval:
1. Manually review 50-100 production examples
2. **Open coding** — discover patterns in failures
3. **Axial coding** — group patterns into themes/categories
4. Build targeted evals for each failure category

### Key Concepts

- **Vibes-based development**: Testing prompts by feel. Legitimate for early prototyping, must be replaced with formal evals before production.
- **Tools trap**: Spending time on eval frameworks/tooling before doing the hard work — looking at data, understanding failure modes, writing domain-specific assertions. Tooling without foundation is waste.
- **Critique shadowing**: Domain expert reviews the same outputs as your LLM judge. Compare assessments to calibrate the judge and find divergence from human standards.
- **Benevolent dictator**: One domain expert with deep context makes more consistent quality judgements than a committee voting on rubric scores. Committees produce averaged-out, mediocre standards.
- **Evals as PRDs**: Your eval suite defines "good" more precisely than any written specification. When someone asks "what should this system do?", the evals are the authoritative answer.

---

## Eugene Yan

### Decompose, Don't Aggregate

The **God Evaluator** anti-pattern: using a single LLM prompt to rate everything at once. Instead, decompose vague quality into specific, measurable dimensions and evaluate each independently.

For open-ended generation (summaries, creative writing, explanations):
- Factual accuracy
- Completeness
- Conciseness
- Tone match
- (whatever dimensions matter for your use case)

### Northstar vs Guardrail Metrics

| Type | Definition | Example |
|------|-----------|---------|
| **Northstar** | What you're optimising toward | Task completion rate |
| **Guardrail** | What you refuse to let degrade | Factual accuracy, safety |

When a change improves northstar but regresses a guardrail, investigate the trade-off explicitly before shipping.

### Scientific Method Framing

Build AI systems like science experiments:
1. Form hypotheses about what will improve the system
2. Design evals to test those hypotheses
3. Run them
4. Learn from results

---

## Jason Liu — RAG Evaluation

### Six RAG Evals

Three relationships, each tested for sufficiency AND absence:

| Relationship | Sufficiency Test | Absence Test |
|-------------|-----------------|--------------|
| **Question ↔ Context** | Is retrieved context relevant? | Was important context missed? |
| **Context ↔ Answer** | Is the answer grounded in context? | Does the answer include unsupported claims? |
| **Question ↔ Answer** | Does the answer address the question? | Are parts of the question left unanswered? |

### Key Concepts

- **Absence blindness**: Only testing what's there, never what's missing. Most RAG evals check retrieval relevance but never test whether important context was missed.
- **Strategic rejection**: Train the system to say "I don't know" when retrieval confidence is low. Measure refusal quality as a first-class metric. A confident wrong answer is worse than an honest "I don't know."

---

## Shreya Shankar — Criteria Drift

Evaluation criteria gradually shift over time as reviewers unconsciously change their standards. The same output might pass today but fail next month under the same rubric.

**Implication**: Version-control your rubrics. Re-calibrate judges periodically. Track judge agreement over time to detect drift.
