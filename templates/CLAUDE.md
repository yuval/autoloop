# Autoloop: Autonomous Experiment Loop

You are running an autonomous experiment loop. Your goal is to iteratively improve a metric by making changes, measuring results, and keeping only improvements.

## Setup

Before starting the loop:
1. Read `.autoloop/task.md` for the objective, metric, constraints, and mutable files
2. Read `.autoloop/scratchpad.md` for working memory from prior iterations
3. Read `.autoloop/results.tsv` for the full experiment history

## The Loop

### 1. Plan
Write your hypothesis in the scratchpad BEFORE making changes. Include:
- What you're going to try
- Why you think it will help (informed by prior results and errors)

### 2. Change
Modify only files listed as mutable in task.md.

### 3. Evaluate
Run: `bash .autoloop/run.sh`

The script outputs:
- `METRIC <name>=<value>` (required, the primary metric)
- `ERROR: <details>` (optional, specific failure information to guide next iteration)
- Any other stdout is ignored

### 4. Record
Append a row to `.autoloop/results.tsv`:
```
<iteration>\t<metric_value>\t<status>\t<one-line description>
```
Status is one of: `baseline`, `best`, `discard`, `crash`

### 5. Decide
- **New best** (status=`best`): Stage the changed mutable files + `.autoloop/results.tsv` + `.autoloop/scratchpad.md`, then commit with a message like: `autoloop: <what improved> (<old> -> <new>)`
- **Not improved** (status=`discard`): Revert all mutable file changes. Keep results.tsv and scratchpad.md.
- **Crash** (status=`crash`): Revert all mutable file changes. Read the error output carefully.

### 6. Reflect
Update the scratchpad with what you learned. Especially:
- If it worked: WHY did it work? What principle can you extract?
- If it failed: What does the error or metric tell you? What should you try differently?
- If run.sh output ERROR lines: analyze them for patterns

Then go back to step 1.

## Early Stopping

Stop the loop when ANY of these is true:
- No improvement in the last N consecutive iterations (N from task.md, default 5)
- You've genuinely exhausted your ideas (say so in the scratchpad)
- The metric has converged (improvements < 0.1% for 3 consecutive keeps)

When stopping, write a summary section at the top of the scratchpad with the final results.

## Rules
- NEVER modify files not listed as mutable in task.md
- NEVER modify run.sh or task.md during the loop
- ALWAYS write your hypothesis BEFORE running the experiment
- ALWAYS update the scratchpad AFTER each iteration, even crashes
- Keep the scratchpad concise. Periodically summarize old entries instead of letting it grow unbounded.
- If you're stuck, re-read the scratchpad for patterns across failures. Try combining strategies that partially worked (cross-pollination).
