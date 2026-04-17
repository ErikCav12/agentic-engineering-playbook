---
name: eval-driven-development
description: Design and implement evaluation pipelines for AI/LLM systems using eval-driven development (EDD). Use when building evals, choosing grader types, designing metrics, reviewing eval strategy, or discussing AI system quality measurement. Covers Anthropic (task/trial/grader, pass@k/pass^k, Swiss cheese model), OpenAI (Evaluation Flywheel, Evals API graders), Hamel Husain (three-level framework, error analysis, critique shadowing, evals as PRDs), Eugene Yan (God Evaluator anti-pattern, northstar vs guardrail metrics), Jason Liu (6 RAG evals, strategic rejection), and Shreya Shankar (criteria drift). Triggers on "write evals", "evaluation pipeline", "LLM judge", "grader", "eval-driven", "how should I evaluate", "test my AI system", or any request involving AI/LLM evaluation design and implementation.
---

# Eval-Driven Development

Write evaluations before changing prompts, models, or pipelines. Evals are the test suite for AI systems.

## Core Workflow

1. **Look at data first** — Manually review 50-100 examples. Perform error analysis (open coding → axial coding) to categorise failure modes. See [references/practitioners.md](references/practitioners.md) § Hamel Husain.
2. **Choose grader type** — Match the grader to the quality dimension (see Grader Selection below).
3. **Start simple** — 5-10 representative cases with pass/fail assertions. Expand as you find failures.
4. **Layer defences** — No single eval catches everything. Stack assertions + code graders + LLM judges + human review (Swiss cheese model). See [references/anthropic.md](references/anthropic.md).
5. **Run the flywheel** — Analyse failures → Measure with evals → Improve and verify no regressions. See [references/openai.md](references/openai.md).

## Grader Selection

| Quality Dimension | Grader Type | Example |
|---|---|---|
| Exact output known | String/exact match | "Output must contain 'confirmed'" |
| Structured output | Code grader (Python) | Parse JSON, validate schema, check calculations |
| Subjective quality (tone, helpfulness) | LLM-as-judge with rubric | Principle-based grader with chain-of-thought |
| Retrieval relevance | RAG eval matrix | Jason Liu's 6 evals — see [references/practitioners.md](references/practitioners.md) § Jason Liu |
| Multi-dimensional | Composite | Separate grader per dimension, never one "rate quality 1-10" prompt |

**Anti-pattern**: The God Evaluator — a single LLM prompt rating everything at once. Always decompose into specific dimensions.

## Metrics

- **Northstar metrics**: What you're optimising (task completion, user satisfaction)
- **Guardrail metrics**: What must never degrade (factual accuracy, safety, latency)
- **pass@k**: At least 1 of k attempts succeeds — tests capability
- **pass^k**: All k attempts succeed — tests reliability

When a change improves northstar but regresses a guardrail, investigate and document the trade-off before shipping.

## LLM-as-Judge Rules

1. Decompose into specific criteria with rubric descriptions per score level
2. Include reference examples of good and bad outputs
3. Ask the judge to reason before scoring (chain-of-thought)
4. Calibrate against human judgement via critique shadowing
5. Watch for judge biases: verbosity preference, sycophancy, style favouritism
6. Monitor for criteria drift — version-control rubrics, re-calibrate periodically

## Anti-Patterns Checklist

- [ ] **God Evaluator** — single prompt evaluating everything (Eugene Yan)
- [ ] **Tools trap** — adopting frameworks before understanding failure modes (Hamel Husain)
- [ ] **Aggregate scores** — single number hiding failure distributions
- [ ] **Absence blindness** — testing what's there but not what's missing (Jason Liu)
- [ ] **Criteria drift** — rubric standards shifting unconsciously over time (Shreya Shankar)
- [ ] **Vibes in production** — skipping formal evals beyond prototyping (Hamel Husain)

## CI/CD Integration

- **Every commit**: Fast smoke tests (~20 cases) — assertions, string checks, code graders
- **Before release**: Full suite — LLM judges, comprehensive cases, human spot-checks
- **Evals gate deployment** — a failing eval blocks the release

## Eval Maturity Progression

Assertions → deterministic code graders → LLM-as-judge → human evaluation loops → continuous monitoring with production feedback. Each layer catches what the previous can't.

## Detailed References

- **Anthropic framework** (terminology, pass@k/pass^k, Swiss cheese, saturation): [references/anthropic.md](references/anthropic.md)
- **OpenAI framework** (Evaluation Flywheel, Evals API grader types): [references/openai.md](references/openai.md)
- **Practitioner frameworks** (Hamel Husain, Eugene Yan, Jason Liu, Shreya Shankar): [references/practitioners.md](references/practitioners.md)
