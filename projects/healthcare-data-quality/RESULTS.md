# Recorded Machine-Learning Results

These values are transcribed from the R console output produced for this project.

## Experimental setup

- Dataset after cleaning: 120 records
- Target: `ReadmissionStatus` (`No` / `Yes`)
- Training set: 95 records (71 No, 24 Yes)
- Test set: 25 records (18 No, 7 Yes)
- Models: Logistic Regression and Decision Tree
- Prediction threshold for Logistic Regression: 0.5

## Confusion matrices

Rows are actual classes and columns are predicted classes.

### Logistic Regression

| Actual / Predicted | No | Yes |
|---|---:|---:|
| No | 17 | 1 |
| Yes | 7 | 0 |

### Decision Tree

| Actual / Predicted | No | Yes |
|---|---:|---:|
| No | 16 | 2 |
| Yes | 6 | 1 |

## Metrics

| Model | Accuracy | Precision | Recall | F1-score |
|---|---:|---:|---:|---:|
| Logistic Regression | 0.680 | 0.000 | 0.000 | 0.000 |
| Decision Tree | 0.680 | 0.333 | 0.143 | 0.200 |

## Interpretation

Both models achieved 68% accuracy on this test set. The Decision Tree correctly identified one of the seven positive test cases, while Logistic Regression did not identify any positive test cases. The Decision Tree therefore had better positive-class precision, recall, and F1-score in this particular run.

## Limitations

The dataset is synthetic, small, and has randomly assigned readmission labels. The test set has only seven positive examples, so one prediction can noticeably change recall and F1-score. In addition, the executed workflow performs median imputation before splitting into training and testing sets; future evaluation should fit preprocessing steps using training data only. These results are for coursework demonstration only and are not medical evidence.
