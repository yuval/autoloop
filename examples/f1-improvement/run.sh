#!/usr/bin/env bash
set -euo pipefail

# Train the model
python train.py 2>&1

# Evaluate on test set
output=$(python evaluate.py 2>&1)

# evaluate.py prints: f1=0.XX precision=0.XX recall=0.XX
f1=$(echo "$output" | grep -oP 'f1=\K[0-9.]+')
echo "METRIC f1=$f1"

# Report per-class errors if available
echo "$output" | grep "^ERROR:" || true
