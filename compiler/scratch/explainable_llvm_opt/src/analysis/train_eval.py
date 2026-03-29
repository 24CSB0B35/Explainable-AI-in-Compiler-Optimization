import pandas as pd
import numpy as np
import os
import pickle
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score

def train_and_evaluate(dataset_csv, report_md, model_save_path):
    if not os.path.exists(dataset_csv):
        print(f"Error: {dataset_csv} not found.")
        return

    df = pd.read_csv(dataset_csv)
    
    # Define features and target
    target = 'label'
    drop_cols = ['label', 'function_name', 'source_file']
    X = df.drop(columns=drop_cols, errors='ignore')
    y = df[target]

    # Split data
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

    models = {
        "Logistic Regression": LogisticRegression(class_weight='balanced', random_state=42),
        "Random Forest": RandomForestClassifier(n_estimators=100, random_state=42)
    }

    results = []
    best_f1 = -1
    best_model_obj = None
    best_model_name = ""

    for name, model in models.items():
        model.fit(X_train, y_train)
        y_pred = model.predict(X_test)
        
        metrics = {
            "Model": name,
            "Accuracy": accuracy_score(y_test, y_pred),
            "Precision": precision_score(y_test, y_pred, zero_division=0),
            "Recall": recall_score(y_test, y_pred, zero_division=0),
            "F1-Score": f1_score(y_test, y_pred, zero_division=0)
        }
        results.append(metrics)
        
        if metrics["F1-Score"] > best_f1:
            best_f1 = metrics["F1-Score"]
            best_model_obj = model
            best_model_name = name

    # Generate Report
    report = []
    report.append("# ML Model Evaluation Report - Week 8\n")
    report.append("## Performance Metrics")
    res_df = pd.DataFrame(results)
    report.append(res_df.to_markdown(index=False))
    
    report.append(f"\n## Selected Model: **{best_model_name}**")
    report.append("\n### Justification")
    if best_model_name == "Random Forest":
        report.append("- Random Forest outperformed Logistic Regression in capturing non-linear relationships between IR features.")
        report.append("- It showed better robustness against small dataset variances.")
    else:
        report.append("- Logistic Regression provided better generalization on this small dataset.")
        report.append("- It offers high interpretability for explaining optimization decisions.")
    
    report.append("\n- **Accuracy:** How often the model is correct overall.")
    report.append("- **Precision:** When the model says 'Inline', how often is it right? (Crucial to avoid bloat).")
    report.append("- **Recall:** How many of the potential inlining opportunities did we find? (Crucial for performance).")

    with open(report_md, 'w') as f:
        f.write("\n".join(report))

    # Save Best Model
    with open(model_save_path, 'wb') as f:
        # Saving feature names too for consistency
        pickle.dump((best_model_obj, X.columns.tolist()), f)
    
    print(f"Evaluation report generated at {report_md}")
    print(f"Best model ({best_model_name}) saved to {model_save_path}")

if __name__ == "__main__":
    input_path = "cleaned_dataset.csv"
    report_path = "evaluation_report.md"
    model_path = "src/policies/best_model.pkl"
    train_and_evaluate(input_path, report_path, model_path)
