import os
import sys
import argparse
import subprocess
import pandas as pd
import re

sys.path.append(os.path.join(os.path.dirname(os.path.dirname(__file__))))

from llvm.feature_extractor import LLVMInliningFeatureExtractor
from policies.inlining_policy import InliningPolicy

def inject_attributes(ir_content, predictions):
    """
    Injects 'alwaysinline' or 'noinline' into the IR based on ML predictions.
    LLVM IR function attributes are usually at the end of the define line or in attribute groups.
    For simplicity, we'll try to weave them into the function definition line.
    """
    modified_lines = []
    
    # Simple state machine to track if we're inside a function definition we modified
    for line in ir_content.splitlines():
        # Match function definition: define [linkage] [ret_type] @func_name(...)
        m = re.match(r'^define\s+(.*?)\s+@([\w\.]+)\((.*?)\)(.*?)(\{)?$', line.strip())
        if m:
            before_name = m.group(1)
            fname = m.group(2)
            args = m.group(3)
            after_args = m.group(4)
            has_brace = m.group(5)
            
            # Remove any existing inline hints to avoid conflicts
            after_args_clean = after_args.replace(' alwaysinline', '').replace(' noinline', '').replace(' inlinehint', '')
            
            if fname in predictions:
                decision = predictions[fname] # 1 for Inline, 0 for NoInline
                if decision == 1:
                    new_attr = " alwaysinline"
                else:
                    new_attr = " noinline"
                
                # Reconstruct line
                brace_str = " {" if has_brace else ""
                new_line = f"define {before_name} @{fname}({args}){after_args_clean}{new_attr}{brace_str}"
                modified_lines.append(new_line)
            else:
                 modified_lines.append(line)
        else:
            modified_lines.append(line)
            
    return "\n".join(modified_lines)

def run_ml_opt_pass(input_ir, output_ir, model_path="src/policies/best_model.pkl"):
    print(f"--- Running ML Optimization Pass on {input_ir} ---")
    
    if not os.path.exists(model_path):
        print(f"Error: ML Model not found at {model_path}. Please train it first (Week 8).")
        sys.exit(1)
        
    with open(input_ir, 'r') as f:
        ir_content = f.read()

    # 1. Feature Extraction (State Representation)
    extractor = LLVMInliningFeatureExtractor()
    features_map = extractor.extract_features(ir_content)
    
    if not features_map:
        print("No functions found to optimize.")
        with open(output_ir, 'w') as f:
            f.write(ir_content)
        return
        
    # 2. Load Policy & Interpret Predictions (Optimization Actions)
    policy = InliningPolicy()
    policy.load(model_path)
    
    predictions = {}
    print("Optimization Decisions:")
    for fname, feats in features_map.items():
        df_feat = pd.DataFrame([feats])
        # Ensure correct column order
        if policy.feature_names:
            for col in policy.feature_names:
                if col not in df_feat.columns:
                    df_feat[col] = 0
            df_feat = df_feat[policy.feature_names]
            
        pred, proba = policy.predict(df_feat)
        decision = pred[0]
        predictions[fname] = decision
        action_str = "INLINE" if decision == 1 else "DO NOT INLINE"
        print(f"  [{action_str}] @{fname} (Confidence: {proba[0]:.2f})")
        
    # 3. Apply Actions to IR
    modified_ir = inject_attributes(ir_content, predictions)
    
    # Save the intermediate injected IR
    injected_ir_path = output_ir.replace('.ll', '_injected.ll')
    with open(injected_ir_path, 'w') as f:
         f.write(modified_ir)
         
    # 4. Integrate into LLVM Pipeline (Run opt with AlwaysInliner pass)
    # The 'always-inline' pass specifically looks for the 'alwaysinline' attribute.
    cmd = ["opt", "-passes=always-inline", injected_ir_path, "-S", "-o", output_ir]
    try:
        subprocess.run(cmd, check=True, stderr=subprocess.PIPE, text=True)
        print(f"ML-Optimized IR saved to {output_ir}")
    except subprocess.CalledProcessError as e:
        print(f"LLVM 'opt' failed: {e.stderr}")
        # Fallback to saving just the injected one
        with open(output_ir, 'w') as f:
             f.write(modified_ir)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Apply ML inlining policy to an LLVM IR file.")
    parser.add_argument("input", help="Input .ll file")
    parser.add_argument("output", help="Output .ll file")
    args = parser.parse_args()
    
    run_ml_opt_pass(args.input, args.output)
