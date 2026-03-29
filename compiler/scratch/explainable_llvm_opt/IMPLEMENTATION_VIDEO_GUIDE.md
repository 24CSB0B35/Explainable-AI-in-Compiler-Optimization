# Implementation Video Guide

A step-by-step script for recording the implementation/demo video for the Explainable AI in Compiler Optimization project. Follow each section in order. Estimated total duration: **8–12 minutes**.

---

## Recommended Setup Before Recording

- **Screen Resolution**: 1920×1080 or higher
- **Terminal**: Use a clean terminal with a readable font size (14–16pt)
- **Editor**: Keep VS Code open with the project folder loaded
- **Browser**: Have no unnecessary tabs open
- **Zoom**: Ensure text is large enough to read on a projected screen

---

## Video Script

### Scene 1: Title Slide (0:00 – 0:30)
**What to show**: A title screen or slide with:
- Project Title: *"Explainable AI in Compiler Optimization"*
- Team members and roll numbers
- Course name and semester
- Date

**What to say**: Briefly introduce the project, team, and the problem statement.

---

### Scene 2: Problem Statement & Motivation (0:30 – 1:30)
**What to show**: A slide or diagram explaining:
- What LLVM is and what function inlining means
- The problem: LLVM's heuristic is opaque – developers don't know *why* a function was inlined
- The solution: Replace the heuristic with an ML model + XAI explanations

**What to say**:
> "Compilers like LLVM make thousands of optimization decisions, but developers have no visibility into why. Our project replaces the opaque inlining heuristic with a machine learning model and adds explainability using SHAP and LIME, so every decision comes with a human-readable reason."

---

### Scene 3: Architecture Overview (1:30 – 2:30)
**What to show**: The architecture diagram from `README.md` (the ASCII flowchart or a cleaned-up version).

**What to say**: Walk through the pipeline:
1. C source → LLVM IR via `clang`
2. Feature Extraction via `llvmlite`
3. ML Prediction (Random Forest)
4. SHAP + LIME Explanation
5. Security Analysis
6. Natural Language Output

---

### Scene 4: Directory Structure (2:30 – 3:00)
**What to show**: Open VS Code and expand the project folder tree. Highlight the key directories:
- `src/core/` → abstract base classes
- `src/llvm/` → feature extractor and ML pass
- `src/policies/` → ML models
- `src/explanation/` → SHAP + LIME explainer
- `src/analysis/` → all analysis scripts
- `tests/` → C and IR test files

**What to say**: Briefly explain each folder's purpose.

---

### Scene 5: Live Demo – Compiling C to IR (3:00 – 3:45)
**What to show**: Open the terminal and run:
```bash
cat tests/sum.c
clang -S -emit-llvm -O0 -Xclang -disable-O0-optnone tests/sum.c -o tests/sum.ll
cat tests/sum.ll
```

**What to say**:
> "We start by compiling a simple C program into LLVM Intermediate Representation. This IR is what our system analyzes."

---

### Scene 6: Live Demo – Data Generation & Training (3:45 – 5:00)
**What to show**: Run the following commands in the terminal:
```bash
source venv/bin/activate
python3 generate_data.py
```
Show the output, then open `inlining_dataset.csv` in VS Code and point out the columns (features and labels).

Then run:
```bash
python3 src/analysis/train_eval.py
```
Show the accuracy/F1 score output. Open `evaluation_report.md` briefly.

**What to say**:
> "We generate a labeled dataset by extracting features from each function in our test suite and querying LLVM's default inlining decision as ground truth. We then train a Random Forest classifier on this data."

---

### Scene 7: Live Demo – Running the Explainable Pipeline (5:00 – 6:30)
**What to show**: This is the **most important** part. Run:
```bash
python3 demo.py tests/math.ll
```

**Pause and highlight** the output for each function:
- The extracted features
- The decision (Inline / NoInline)
- The confidence score
- The natural-language explanation (e.g., "Function was inlined mainly due to...")

**What to say**:
> "This is the core of our system. For each function, the ML model predicts whether to inline it, and SHAP generates feature attributions that we convert into a human-readable explanation. Notice how for the `main` function, the system correctly explains that it was NOT inlined because it is the entry point."

---

### Scene 8: SHAP Visualization (6:30 – 7:15)
**What to show**: Open `global_importance.png` in VS Code or an image viewer. Point to each bar.

Then open `feature_importance_report.md` and scroll through the global importance table and local explanations.

**What to say**:
> "This bar chart shows the global feature importance – which features matter most across ALL decisions. We can see that `is_entry_function`, `calls_external`, and `inst_count` are the three dominant factors driving inlining decisions."

---

### Scene 9: Explanation Fidelity (7:15 – 7:45)
**What to show**: Open `explanation_fidelity_report.md`.

**What to say**:
> "To validate that our explanations are mathematically correct, we computed the fidelity of SHAP and LIME. The SHAP R² score of 0.97 confirms that the sum of SHAP values plus the base value closely matches the model's actual prediction. LIME's low MAE shows the local linear approximation is faithful."

---

### Scene 10: Benchmarking Results (7:45 – 8:30)
**What to show**: Open `overhead_comparison.png` (the bar chart) and `experimental_evaluation_report.md`.

**What to say**:
> "We benchmarked three approaches: LLVM's native heuristic, our pure ML policy, and the full Explainable ML pipeline. While XAI adds some overhead, the absolute time remains sub-second per file, making it viable for development and debugging workflows."

---

### Scene 11: Security Analysis (8:30 – 9:00)
**What to show**: Open `security_analysis_report.md`. Highlight the flagged functions.

**What to say**:
> "Our security module automatically flags potential risks. For example, inlining `big_func` with over 1500 instructions would expand the binary's attack surface for ROP gadgets. The system issues a CAUTION for such cases."

---

### Scene 12: Comparative Analysis (9:00 – 9:30)
**What to show**: Open `comparative_report.md`. Show the agreement matrix.

**What to say**:
> "We also compared our ML model's decisions against LLVM's default heuristic. The agreement rate shows how well our model has learned the implicit rules of the LLVM cost model, while also being able to explain them."

---

### Scene 13: Conclusion (9:30 – 10:00)
**What to show**: Return to the title slide or a summary slide listing:
- ✅ ML-guided compiler optimization
- ✅ SHAP + LIME explainability
- ✅ Natural language explanations
- ✅ Security awareness
- ✅ Benchmarked and validated

**What to say**:
> "In summary, we have built a complete system that demonstrates how machine learning can make compiler optimizations both smarter and more transparent. Every decision is explainable, auditable, and security-aware. Thank you."

---

## Tips for a Good Recording

1. **Practice once** before recording to avoid long pauses
2. **Narrate everything** – explain what each command does as you type it
3. **Zoom into terminal output** when showing explanations
4. **Keep it concise** – aim for 8-10 minutes, do not exceed 12
5. **Use OBS Studio or QuickTime** (macOS) for screen recording
6. **Export as MP4** at 1080p resolution
