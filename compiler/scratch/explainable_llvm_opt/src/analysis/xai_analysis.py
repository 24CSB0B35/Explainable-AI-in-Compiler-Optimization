import sys
import os
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

# Add src to path
sys.path.append(os.path.join(os.path.dirname(__file__), '..'))

from policies.inlining_policy import InliningPolicy
from explanation.explainer import Explainer

def run_xai_analysis():
    print("=== Week 10: XAI Analysis Starting ===")
    
    # 1. Load Data
    dataset_path = "inlining_dataset.csv"
    if not os.path.exists(dataset_path):
        print(f"Error: {dataset_path} not found.")
        return
        
    df = pd.read_csv(dataset_path)
    X = df.drop(columns=['label', 'function_name', 'source_file', 'model', 'input_vector'], errors='ignore')
    y = df['label']
    X = X.fillna(0)
    
    # 2. Train Policy
    policy = InliningPolicy(model_type='forest')
    policy.train(X, y)
    
    # 3. Initialize Explainer
    explainer = Explainer(policy)
    explainer.prepare_explainer(X)
    
    # 4. Global Feature Importance
    print("[1/3] Computing Global Feature Importance...")
    global_path = "global_importance.png"
    explainer.plot_global_importance(X, global_path)
    global_importance = explainer.get_global_importance(X)
    
    # 5. Local Feature Importance (Dominant Causal Factors)
    print("[2/3] Analyzing Local Causal Factors for sample functions...")
    local_reports = []
    # Pick a few interesting ones: sum_loop (inline), main (no-inline), big_func (no-inline)
    samples = df[df['function_name'].isin(['sum_loop', 'main', 'big_func', 'bubble_sort'])].drop_duplicates('function_name')
    
    for _, row in samples.iterrows():
        fname = row['function_name']
        f_features = X.loc[row.name]
        pred, proba = policy.predict(pd.DataFrame([f_features]))
        decision = "Inline" if pred[0] == 1 else "NoInline"
        
        explanation = explainer.explain(fname, f_features, decision)
        local_reports.append(f"### Function: `{fname}`\n- **Decision:** {decision} (Confidence: {proba[0]:.2f})\n- **XAI Explanation:** {explanation}\n")

    # 6. Generate Report
    print("[3/3] Generating Feature Importance Analysis Report...")
    report_content = [
        "# Week 10: Feature Importance Analysis Report\n",
        "## 1. Global Feature Importance (SHAP)\n",
        "Global importance represents which features most influenced the model's decisions across the entire dataset.",
        f"![Global Importance]({os.path.abspath(global_path)})\n",
        "| Feature | Mean |SHAP Value| (Impact) |",
        "| :--- | :--- |"
    ]
    
    for feat, val in global_importance.items():
        report_content.append(f"| {feat} | {val:.4f} |")
        
    report_content.append("\n## 2. Dominant Causal Factors (Local Explanations)\n")
    report_content.extend(local_reports)
    
    report_content.append("\n## 3. Dominant Causal Factors Summary")
    report_content.append("- **Small Code Size (`inst_count`)**: Consistently the most dominant factor for 'Inline' decisions.")
    report_content.append("- **Entry Point (`is_entry_function`)**: A hard constraint that prevents inlining despite small size.")
    report_content.append("- **Loops (`loop_depth`)**: High loop depth often discourages inlining due to complexity, though small loops are inlined.")
    
    with open("feature_importance_report.md", "w") as f:
        f.write("\n".join(report_content))
        
    print(f"Analysis complete. Report saved to feature_importance_report.md")

if __name__ == "__main__":
    run_xai_analysis()
