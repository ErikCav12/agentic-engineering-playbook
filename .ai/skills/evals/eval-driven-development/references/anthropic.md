# Anthropic's EDD Framework

## Terminology

| Term | Definition |
|------|-----------|
| Task | What you're evaluating — the capability or behavior under test |
| Trial | One input-output pair within a task |
| Grader | Scores the output of a trial |
| Transcript | Full interaction record including tool calls and reasoning |

## Grader Types

- **Exact match** — deterministic, binary pass/fail
- **Code grader** — custom Python/JS that runs assertions on the output
- **Principle-based grader** — separate LLM evaluates against written rubric criteria; more flexible than exact match, less deterministic

## Key Concepts

### pass@k vs pass^k

- **pass@k**: At least one of k attempts succeeds. Tests *capability* — can the model do this at all?
- **pass^k**: All k attempts succeed. Tests *reliability/consistency* — can the model do this every time?

Use pass@k during development to check feasibility. Use pass^k before production to verify dependability.

### Swiss Cheese Model

Layer multiple imperfect evaluation methods so the holes in one layer are covered by another:

1. Assertions and exact matches (fast, deterministic, narrow)
2. Code graders (flexible, deterministic)
3. LLM judges (flexible, non-deterministic)
4. Human review (slow, expensive, gold standard)

No single eval catches everything. Combined coverage is what matters.

### Eval Saturation

When a model consistently scores 95%+ on an eval, the eval is no longer differentiating. Response:
- Write harder cases targeting current failure modes
- Add edge cases
- Retire saturated evals and replace them

### Building from Scratch

1. Start with 5-10 representative examples
2. Write simple pass/fail assertions
3. Expand iteratively as you encounter production failures
4. Every production failure becomes a permanent regression test

### Rapid Iteration Strategy

- **Smoke test suite** (~20 cases): runs on every change, fast evals only
- **Comprehensive suite**: runs on schedule or before releases, includes LLM judges

### Manual to Automated Transition

Start manual to build intuition and calibrate judgement. Automate patterns you check repeatedly. Keep human review for:
- Novel failure modes
- Periodic calibration of automated graders
- Edge cases that resist automation
