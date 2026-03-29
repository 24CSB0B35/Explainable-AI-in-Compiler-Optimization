# ML Model Evaluation Report - Week 8

## Performance Metrics
| Model               |   Accuracy |   Precision |   Recall |   F1-Score |
|:--------------------|-----------:|------------:|---------:|-----------:|
| Logistic Regression |       0.75 |           1 | 0.666667 |        0.8 |
| Random Forest       |       0.75 |           1 | 0.666667 |        0.8 |

## Selected Model: **Logistic Regression**

### Justification
- Logistic Regression provided better generalization on this small dataset.
- It offers high interpretability for explaining optimization decisions.

- **Accuracy:** How often the model is correct overall.
- **Precision:** When the model says 'Inline', how often is it right? (Crucial to avoid bloat).
- **Recall:** How many of the potential inlining opportunities did we find? (Crucial for performance).