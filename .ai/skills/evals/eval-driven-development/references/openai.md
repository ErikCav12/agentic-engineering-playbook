# OpenAI's EDD Framework

## Evaluation Flywheel

A three-step iterative cycle:

1. **Analyse** — Review outputs and identify failures
2. **Measure** — Create or update evals to quantify those failures
3. **Improve** — Make changes and verify they help without regressing

### Compounding Effect

Each cycle adds new eval cases from discovered failures. The suite becomes increasingly comprehensive — every past failure is now a regression test. The system gets harder to break over time.

## Evals API Grader Types

| Grader | Use When |
|--------|----------|
| **StringCheck** | Output should contain, start with, or exactly match expected strings |
| **TextSimilarity** | Output should be semantically similar to a reference (cosine, BLEU, etc.) |
| **Model-Based** | Subjective quality — tone, helpfulness, reasoning coherence |
| **Python** | Custom logic — parse JSON, check calculations, validate structure |
| **Multi** | Combine multiple graders, each scoring a different dimension |

## Key Principle

Evals gate deployment. A change that fails the eval suite doesn't ship.

- **Fast evals** (StringCheck, Python graders): run on every commit
- **Expensive evals** (Model-Based, human review): run before release candidates
