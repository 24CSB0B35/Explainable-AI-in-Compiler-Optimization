import os
import sys
import glob
import pandas as pd
import numpy as np

# Add src to path
sys.path.append(os.path.join(os.path.dirname(__file__), '..'))

from llvm.feature_extractor import LLVMInliningFeatureExtractor
from policies.inlining_policy import InliningPolicy
from explanation.explainer import Explainer
from analysis.security import SecurityAnalyzer

def run_system_test():
    print("=== Week 13-14: System Integration & Security Analysis ===")
    
    project_root = os.path.join(os.path.dirname(__file__), '..', '..')
    tests_dir = os.path.join(project_root, "tests")
    dataset_path = os.path.join(project_root, "inlining_dataset.csv")
    report_file = os.path.join(project_root, "security_analysis_report.md")
    
    # 1. Component Initialization
    try:
        extractor = LLVMInliningFeatureExtractor()
        policy = InliningPolicy(model_type='forest')
        explainer = Explainer(policy)
        security = SecurityAnalyzer()
        print("[1/4] Components initialized successfully.")
    except Exception as e:
        print(f"Failed to initialize components: {e}")
        return
        
    # 2. Policy Training
    try:
        df = pd.read_csv(dataset_path)
        X = df.drop(columns=['label', 'function_name', 'source_file', 'model', 'input_vector'], errors='ignore').fillna(0)
        y = df['label']
        policy.train(X, y)
        explainer.prepare_explainer(X)
        print("[2/4] Policy trained and explained successfully.")
    except Exception as e:
        print(f"Failed to train policy: {e}")
        return
        
    # 3. End-to-End Test & Security Analysis
    all_ll = glob.glob(os.path.join(tests_dir, "*.ll"))
    ll_files = [f for f in all_ll if "_ml" not in f and "_injected" not in f]
    
    security_flags = []
    total_funcs = 0
    inlined_funcs = 0
    
    print(f"[3/4] Running End-to-End Analysis on {len(ll_files)} modules...")
    
    for ll_file in ll_files:
        with open(ll_file, 'r') as f:
            content = f.read()
            
        features_map = extractor.extract_features(content)
        
        for func_name, features_dict in features_map.items():
            total_funcs += 1
            
            # Predict
            df_feat = pd.DataFrame([features_dict])
            if policy.feature_names:
                # Add missing cols if any
                for col in policy.feature_names:
                    if col not in df_feat.columns:
                        df_feat[col] = 0
                df_feat = df_feat[policy.feature_names]
                
            preds, probas = policy.predict(df_feat)
            decision_idx = preds[0]
            decision_str = "Inline" if decision_idx == 1 else "NoInline"
            
            if decision_str == "Inline":
                inlined_funcs += 1
                
            # Security Analysis
            # The analyzer takes a dictionary, we have `features_dict`
            notes = security.analyze(features_dict, decision_str)
            
            # Record warnings/cautions
            for note in notes:
                if note.startswith("CAUTION") or note.startswith("WARNING"):
                    security_flags.append({
                        "File": os.path.basename(ll_file),
                        "Function": func_name,
                        "Decision": decision_str,
                        "Flag": note
                    })
                    
    print("[4/4] System stability confirmed. Generating Security Report...")
    
    # 4. Generate Security Report
    report_md = [
        "# Week 13-14: System Security & Stability Report\n",
        "## 1. System Integration Status",
        "- **End-to-End Pipeline**: SUCESS",
        f"- **Modules Tested**: {len(ll_files)}",
        f"- **Total Functions Analyzed**: {total_funcs}",
        f"- **Functions Inlined**: {inlined_funcs}",
        "\n*All components (Extractor, ML Policy, Explainer, Security Analyzer) integrated and executed without runtime errors or crashes across the entire test suite.*\n",
        "## 2. Security Analysis Summary",
        "The `SecurityAnalyzer` evaluates the potential risks of inlining specific functions. Large functions or those with recursive/complex control flows can exhibit vulnerabilities like ROP gadget proliferation or stack exhaustion when inlined.\n"
    ]
    
    if security_flags:
        report_md.append("### Flagged Vulnerabilities & Cautions\n")
        report_md.append("| Target File | Function | Decision | Security Flag |")
        report_md.append("| :--- | :--- | :--- | :--- |")
        
        for flag in security_flags:
            file_name = flag['File']
            func_name = flag['Function']
            decision = flag['Decision']
            note = flag['Flag']
            report_md.append(f"| `{file_name}` | `{func_name}` | {decision} | {note} |")
    else:
        report_md.append("### Safe Decisions\nNo major security cautions or warnings were triggered for the current policy decisions.")
        
    report_md.append("\n## 3. Mitigation Strategies")
    report_md.append("1. **ROP Gadget Expansion**: Compile with `-fno-omit-frame-pointer` and ROP-mitigating passes (like Control Flow Integrity or return address signing on AArch64).")
    report_md.append("2. **Code Bloom**: Add hard constraints to reject inlining if `inst_count > threshold` despite high ML confidence.")
    report_md.append("3. **Recursion**: Always deny inlining on `is_recursive == 1` unless tail-call optimization handles it.")

    with open(report_file, 'w') as f:
        f.write("\n".join(report_md))
        
    print(f"Security analysis complete. Report saved to {report_file}")

if __name__ == "__main__":
    run_system_test()
