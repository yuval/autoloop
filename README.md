# autoloop

Autonomous experiment loops for Claude Code. Iteratively improve a metric by making changes, measuring results, and keeping only improvements.

Inspired by [karpathy/autoresearch](https://github.com/karpathy/autoresearch) and [RoboPhD](https://arxiv.org/abs/2601.01126).

## How it works

```
  Plan (hypothesis)
    |
    v
  Change (mutable files)
    |
    v
  Evaluate (run.sh -> METRIC name=value)
    |
    v
  Decide (new best? commit : revert)
    |
    v
  Reflect (update scratchpad)
    |
    '-----> loop
```

The entire "framework" is a CLAUDE.md that teaches Claude Code the loop, plus a few convention files. No runtime, no dependencies, no extensions.

## Quick start

```bash
# Add to PATH (or symlink)
export PATH="$PATH:/path/to/autoloop/bin"

# In your project
cd my-project
autoloop init

# Edit the task and eval script
vim .autoloop/task.md
vim .autoloop/run.sh

# Start Claude Code - it reads CLAUDE.md and runs the loop
claude
```

## Files created by `autoloop init`

| File | Purpose | Who writes it |
|------|---------|--------------|
| `CLAUDE.md` | Loop instructions for Claude Code | autoloop (don't edit) |
| `.autoloop/task.md` | Goal, metric, mutable files, constraints | You |
| `.autoloop/run.sh` | Evaluation script, outputs `METRIC name=value` | You |
| `.autoloop/scratchpad.md` | Agent's working memory | Claude Code |
| `.autoloop/results.tsv` | Append-only experiment log | Claude Code |

## run.sh contract

Your eval script must:
- Output exactly one line matching `METRIC <name>=<value>` (e.g. `METRIC f1=0.87`)
- Exit 0 on success, non-zero on crash

Optionally:
- Output `ERROR: <details>` lines to give the agent specific failure information (borrowed from RoboPhD's error-driven improvement)

## Branch strategy

`autoloop init` creates a branch `autoloop/YYYYMMDD`. The agent only commits when it beats the current best. This means the branch history is a clean chain of improvements you can squash-merge when done.

## Examples

See `examples/` for task.md and run.sh templates for:
- **prompt-optimization**: Improve prompts using LLM-as-judge scoring
- **f1-improvement**: Improve model F1 score on a classification task

## Commands

```bash
autoloop init      # Scaffold .autoloop/ in current directory
autoloop status    # Show experiment history summary
autoloop clean     # Remove autoloop files
```
