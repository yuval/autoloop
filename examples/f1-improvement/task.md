# Task: Maximize F1 score on classification task

## Objective
Improve F1 score on the test set by modifying the training pipeline.
May change model architecture, hyperparameters, feature engineering, or preprocessing.

## Metric
- **Name**: f1
- **Direction**: higher is better
- **Baseline**: (filled after first run)

## Mutable Files
- train.py

## Off Limits
- data/
- evaluate.py
- requirements.txt

## Constraints
- Training must complete in under 5 minutes
- No new dependencies
- evaluate.py must pass without errors (it loads the saved model and scores it)

## Early Stopping
- Stop after **5** consecutive iterations with no improvement

## Notes
- Dataset is imbalanced (~10% positive class), consider this when choosing approaches
- Current model is a basic logistic regression, lots of room for improvement
