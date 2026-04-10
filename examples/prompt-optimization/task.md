# Task: Optimize summarization prompt

## Objective
Improve the quality of LLM-generated summaries by iterating on the system prompt.
An LLM judge scores each summary on faithfulness, conciseness, and completeness.

## Metric
- **Name**: judge_score
- **Direction**: higher is better
- **Baseline**: (filled after first run)

## Mutable Files
- prompts/summarize.txt

## Off Limits
- eval/judge.py
- eval/test_cases.jsonl
- eval/run_eval.py

## Constraints
- Prompt must be under 2000 tokens
- Do not include few-shot examples in the prompt (judge tests generalization)

## Early Stopping
- Stop after **5** consecutive iterations with no improvement

## Notes
- The judge uses a 1-10 scale across 3 dimensions, averaged
- Past experience: being specific about output format helps more than being verbose about the task
