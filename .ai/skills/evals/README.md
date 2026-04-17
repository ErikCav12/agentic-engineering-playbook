# evals/

**Quality measurement for AI systems.** Eval-driven development: design the evaluator before (or alongside) the product code.

| Skill | Use when |
|---|---|
| `error-analysis` | Systematically identifying and categorizing failure modes by reading traces. Always the first step in a new eval project. |
| `eval-driven-development` | Designing and implementing an eval pipeline. Covers grader types, metrics, and strategy across Anthropic/OpenAI/Hamel/Eugene/Jason/Shreya frameworks. |
| `write-judge-prompt` | Designing LLM-as-Judge evaluators for subjective criteria (tone, faithfulness, relevance) that code-based checks can't handle. |
| `validate-evaluator` | Calibrating a judge against human labels using data splits, TPR/TNR, bias correction. Run after `write-judge-prompt`. |
| `eval-audit` | Auditing an inherited eval system for common problems: missing error analysis, unvalidated judges, vanity metrics. |
| `evaluate-rag` | Evaluating RAG pipeline retrieval and generation quality. Faithfulness, relevance, chunking strategy. |
| `generate-synthetic-data` | Bootstrapping eval datasets when real traces are sparse, or stress-testing a specific failure hypothesis. |

## The order

1. `error-analysis` → surface failure modes from real traces
2. `eval-driven-development` → design the pipeline
3. `write-judge-prompt` + `validate-evaluator` → build and calibrate the grader
4. `generate-synthetic-data` (if needed) → fill coverage gaps
5. `eval-audit` → periodic health check

`evaluate-rag` is domain-specific — use when the system is retrieval-augmented.
