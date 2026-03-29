import sys
import os
import pandas as pd
import numpy as np
# Add src to path
sys.path.append(os.path.join(os.path.dirname(__file__), 'src'))

from llvm.feature_extractor import LLVMInliningFeatureExtractor
from policies.inlining_policy import InliningPolicy
from explanation.explainer import Explainer
from analysis.security import SecurityAnalyzer

import argparse

def main():
    parser = argparse.ArgumentParser(description="Run Explainable AI Optimizer on LLVM IR")
    parser.add_argument("input_file", nargs="?", default="tests/sample.ll", help="Path to LLVM IR (.ll) file")
    args = parser.parse_args()

    print("=== Explainable AI Compiler Optimizer Demo ===\n")

    # 1. Setup Components
    print("[1] Initializing Components...")
    extractor = LLVMInliningFeatureExtractor()
    policy = InliningPolicy(model_type='forest')
    explainer = Explainer(policy)
    security = SecurityAnalyzer()
    
    # 2. Training
    dataset_path = "inlining_dataset.csv"
    if os.path.exists(dataset_path):
        print(f"[2] Training Policy on Real Dataset ({dataset_path})...")
        df = pd.read_csv(dataset_path)
        X = df.drop(columns=['label', 'function_name', 'source_file', 'model', 'input_vector'], errors='ignore')
        y = df['label']
        # Handle NaN
        X = X.fillna(0)
        policy.train(X, y)
        explainer.prepare_explainer(X)
    else:
        print("[2] Training Policy on Synthetic Data (Fallback)...")
        # Generate random synthetic data: inst_count, block_count, cyclomatic_complexity, calls_external, is_recursive
        np.random.seed(42)
        n_samples = 100
        X = pd.DataFrame({
            'inst_count': np.random.randint(5, 200, n_samples),
            'block_count': np.random.randint(1, 20, n_samples),
            'cyclomatic_complexity': np.random.randint(1, 10, n_samples),
            'calls_external': np.random.choice([0, 1], n_samples),
            'is_recursive': np.random.choice([0, 1], n_samples, p=[0.9, 0.1]),
             # Add semantic features fallback
            'is_entry_function': np.random.choice([0, 1], n_samples, p=[0.95, 0.05]),
            'linkage_internal': np.random.choice([0, 1], n_samples),
            'loop_depth': np.random.randint(0, 3, n_samples)
        })
        # Label logic: Inline if small (<50) or not recursive
        y = ((X['inst_count'] < 50) & (X['is_recursive'] == 0)).astype(int)
        
        policy.train(X, y)
        explainer.prepare_explainer(X) # Init SHAP
    print("    Model trained.\n")

    # 3. Process Input File
    ir_file = args.input_file
    if not os.path.exists(ir_file):
        print(f"Error: File {ir_file} not found.")
        return

    print(f"[3] Analyzing {ir_file}...")
    with open(ir_file, 'r') as f:
        content = f.read()
        
    features_map = extractor.extract_features(content)
    
    for func_name, features in features_map.items():
        print(f"\n--- Analyzing Function: {func_name} ---")
        print(f"    Features: {features}")
        
        # 4. Predict & Explain
        # Convert dictionary to DataFrame for single prediction
        df_feat = pd.DataFrame([features])
        # Ensure columns match training
        # (In a real system we'd handle schema better)
        
        preds, probas = policy.predict(df_feat)
        decision_idx = preds[0]
        confidence = probas[0]
        
        decision_str = "Inline" if decision_idx == 1 else "NoInline"
        
        print(f"    [Optimization Report]")
        print(f"Decision: {decision_str} ({confidence:.2f})")
        
        # 5. Security Check (moved here to use decision_str)
        sec_notes = security.analyze(features, decision_str)
        
        # 6. Explain
        explanation = explainer.explain(func_name, df_feat.iloc[0], decision_str, sec_notes)
        print(f"Reasoning: {explanation}")
        print("-------------------------------")

if __name__ == "__main__":
    main()

