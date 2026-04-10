#!/usr/bin/env bash
set -euo pipefail

# Run the prompt against test cases and score with LLM judge
output=$(python eval/run_eval.py --prompt prompts/summarize.txt --cases eval/test_cases.jsonl 2>&1)

# run_eval.py outputs JSON with scores and errors
score=$(echo "$output" | python -c "import sys,json; d=json.load(sys.stdin); print(d['avg_score'])")
echo "METRIC judge_score=$score"

# Report any failed cases as errors for the agent to learn from
echo "$output" | python -c "
import sys, json
d = json.load(sys.stdin)
for case in d.get('failures', []):
    print(f\"ERROR: [{case['id']}] {case['reason']}\")
" 2>/dev/null || true
