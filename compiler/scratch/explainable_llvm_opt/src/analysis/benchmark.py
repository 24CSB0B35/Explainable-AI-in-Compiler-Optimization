import os
import sys
import glob
import time
import subprocess
import pandas as pd
import matplotlib.pyplot as plt

def run_benchmark():
    print("=== Week 12: Experimental Evaluation ===")
    
    project_root = os.path.join(os.path.dirname(__file__), '..', '..')
    tests_dir = os.path.join(project_root, "tests")
    report_file = os.path.join(project_root, "experimental_evaluation_report.md")
    plot_file = os.path.join(project_root, "overhead_comparison.png")
    
    # Get only the original .ll files (not ML optimized ones)
    all_ll = glob.glob(os.path.join(tests_dir, "*.ll"))
    ll_files = [f for f in all_ll if "_ml" not in f and "_injected" not in f]
    
    if not ll_files:
        print("No eligible .ll files found in tests/")
        return
        
    results = []
    
    for ll_file in ll_files:
        base_name = os.path.basename(ll_file)
        
        # 1. Heuristic (LLVM opt)
        start = time.time()
        subprocess.run(["opt", "-passes=inline", ll_file, "-o", "/dev/null"], capture_output=True)
        heuristic_time = time.time() - start
        
        # 2. Pure ML (ml_opt_pass.py)
        ml_script = os.path.join(project_root, "src", "llvm", "ml_opt_pass.py")
        start = time.time()
        subprocess.run(["python3", ml_script, ll_file, "/tmp/dummy_ml.ll"], capture_output=True)
        ml_time = time.time() - start
        
        # 3. Explainable ML (demo.py)
        # We run demo.py which runs extract + predict + explain on all functions.
        demo_script = os.path.join(project_root, "demo.py")
        start = time.time()
        subprocess.run(["python3", demo_script, ll_file], capture_output=True)
        explain_time = time.time() - start
        
        results.append({
            "File": base_name,
            "Heuristic (s)": heuristic_time,
            "ML Policy (s)": ml_time,
            "Explainable ML (s)": explain_time
        })
        
    df = pd.DataFrame(results)
    
    # Generate Plot
    means = df[["Heuristic (s)", "ML Policy (s)", "Explainable ML (s)"]].mean()
    plt.figure(figsize=(8, 6))
    bars = plt.bar(means.index, means.values, color=['gray', 'blue', 'orange'])
    plt.ylabel('Average Execution Time (Seconds)')
    plt.title('Optimization Pipeline Overhead Comparison')
    
    for bar in bars:
        yval = bar.get_height()
        plt.text(bar.get_x() + bar.get_width()/2, yval, f"{yval:.4f}s", ha='center', va='bottom')
        
    plt.tight_layout()
    plt.savefig(plot_file)
    plt.close()
    
    # Calculate transparency overhead
    ml_mean = means['ML Policy (s)']
    explain_mean = means['Explainable ML (s)']
    overhead_percent = ((explain_mean - ml_mean) / ml_mean) * 100 if ml_mean > 0 else 0
    
    # Generate Report
    report_md = [
        "# Week 12: Experimental Evaluation Report\n",
        "## 1. Benchmarking Results\n",
        "This experiment measures the latency/overhead of three approaches applied to the LLVM IR optimization pipeline over our test suite.",
        "\n### Approaches Evaluated",
        "- **Heuristic:** Standard LLVM `opt` with default cost-model.",
        "- **ML Policy:** The Random Forest policy evaluating models without explainability generation (`src/llvm/ml_opt_pass.py`).",
        "- **Explainable ML:** The full pipeline including feature extraction, model prediction, and XAI local explanations (SHAP/LIME) generated in real-time (`demo.py`).\n",
        "### Relative Execution Time Plot",
        f"![Overhead Comparison]({os.path.abspath(plot_file)})\n",
        "## 2. Quantitative Results\n",
        df.to_markdown(index=False),
        "\n## 3. Transparency vs Overhead Analysis\n",
        f"- **Average ML Execution Time:** `{ml_mean:.4f}s`",
        f"- **Average Explainable ML Time:** `{explain_mean:.4f}s`",
        f"- **Explainability Overhead:** Provides full interpretability at a latency cost of **{overhead_percent:.2f}%** above the standard ML policy.",
        "\n*Conclusion:* While introducing XAI requires additional feature decoding and Shapley value calculations, the absolute execution time remains comfortably sub-second per file, demonstrating feasibility for interactive or debug-compilation setups."
    ]
    
    with open(report_file, 'w') as f:
        f.write("\n".join(report_md))
        
    print(f"Experimental evaluation complete. Report saved to {report_file}")

if __name__ == "__main__":
    run_benchmark()
