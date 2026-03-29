# Explainable AI in LLVM Compiler Optimization

An end-to-end system that replaces opaque LLVM compiler heuristics with transparent, ML-driven optimization decisions explained using SHAP and LIME.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [Directory Structure](#directory-structure)
4. [Prerequisites](#prerequisites)
5. [Installation](#installation)
6. [End-to-End Workflow](#end-to-end-workflow)
7. [Running the System](#running-the-system)
8. [Generated Reports & Deliverables](#generated-reports--deliverables)
9. [Technology Stack](#technology-stack)
10. [Team & Acknowledgements](#team--acknowledgements)

---

## Project Overview

Modern compilers like LLVM use hand-crafted heuristics (cost models) to make optimization decisions such as function inlining. These heuristics are:
- **Opaque**: Developers cannot understand *why* a function was or was not inlined.
- **Static**: They do not adapt to new code patterns.

This project replaces the LLVM inlining heuristic with a **Machine Learning model** (Random Forest / Logistic Regression) and adds an **Explainable AI (XAI) layer** using SHAP and LIME to provide human-readable reasoning for every optimization decision.

### Key Contributions
- **ML-Guided Inlining**: A trained classifier predicts whether to inline a function based on extracted IR features.
- **Explainability**: Every decision is accompanied by a natural-language explanation citing the dominant causal factors (e.g., "Function was inlined mainly due to small instruction count and no external calls").
- **Security Analysis**: A security module flags potential risks like ROP gadget proliferation when large functions are inlined.
- **Benchmarking**: Quantitative comparison of Heuristic vs. ML vs. Explainable ML overhead.

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      Input: C Source File                       │
│                            (.c)                                 │
└───────────────────────────┬─────────────────────────────────────┘
                            │ clang -S -emit-llvm
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                      LLVM IR Module                             │
│                          (.ll)                                  │
└───────────────────────────┬─────────────────────────────────────┘
                            │
              ┌─────────────┼─────────────┐
              ▼             ▼             ▼
    ┌──────────────┐ ┌─────────────┐ ┌─────────────────┐
    │   Feature    │ │  LLVM opt   │ │  ML Opt Pass    │
    │  Extractor   │ │  (Default   │ │  (ml_opt_pass   │
    │  (llvmlite)  │ │  Heuristic) │ │   .py)          │
    └──────┬───────┘ └──────┬──────┘ └────────┬────────┘
           │                │                  │
           ▼                │                  │
    ┌──────────────┐        │                  │
    │  ML Policy   │        │                  │
    │ (RandomForest│        │                  │
    │  / LogReg)   │        │                  │
    └──────┬───────┘        │                  │
           │                │                  │
     ┌─────┴─────┐         │                  │
     ▼           ▼         │                  │
┌────────┐ ┌──────────┐    │                  │
│  SHAP  │ │   LIME   │    │                  │
│ Values │ │  Approx  │    │                  │
└───┬────┘ └────┬─────┘    │                  │
    │           │          │                  │
    └─────┬─────┘          │                  │
          ▼                ▼                  ▼
┌─────────────────────────────────────────────────────────────────┐
│           Natural Language Explanation + Security Check          │
│   "Function was inlined mainly due to inst_count (+0.13)..."    │
└─────────────────────────────────────────────────────────────────┘
```

---

## Directory Structure

```
explainable_llvm_opt/
├── README.md                            # This file
├── requirements.txt                     # Python dependencies
├── demo.py                              # Main entry point – runs the full pipeline
├── generate_data.py                     # Generates training dataset from C test files
├── test_program.c / test_program.ll     # Sample C/IR files
│
├── inlining_dataset.csv                 # Training dataset (features + labels)
├── cleaned_dataset.csv                  # Preprocessed dataset
│
├── feature_importance_report.md         # Global/local SHAP feature importance
├── explanation_fidelity_report.md       # SHAP/LIME correctness validation
├── experimental_evaluation_report.md    # Benchmark: Heuristic vs ML vs XAI
├── comparative_report.md                # LLVM default vs ML decision comparison
├── security_analysis_report.md          # Security vulnerability flags
├── dataset_report.md                    # Dataset statistics
│
├── global_importance.png                # SHAP global importance bar chart
├── overhead_comparison.png              # Benchmark latency comparison graph
│
├── src/
│   ├── core/
│   │   └── architecture.py              # Abstract base classes (FeatureExtractor, Policy, ExplanationResult)
│   │
│   ├── llvm/
│   │   ├── feature_extractor.py         # Extracts 10 features from LLVM IR using llvmlite
│   │   └── ml_opt_pass.py               # Simulated LLVM pass that injects inline attributes
│   │
│   ├── policies/
│   │   └── inlining_policy.py           # ML models (Logistic Regression / Random Forest)
│   │
│   ├── explanation/
│   │   └── explainer.py                 # XAI module: SHAP + LIME integration with NLG
│   │
│   └── analysis/
│       ├── security.py                  # Security risk analyzer (ROP gadgets, code bloom)
│       ├── preprocess.py                # Data cleaning and preprocessing
│       ├── dataset_stats.py             # Dataset statistics generator
│       ├── train_eval.py                # Model training and evaluation (accuracy, F1, etc.)
│       ├── comparative_analysis.py      # LLVM vs ML decision agreement analysis
│       ├── xai_analysis.py              # Global/local SHAP+LIME feature importance
│       ├── fidelity_analysis.py         # Explanation fidelity validation
│       ├── benchmark.py                 # Performance overhead benchmarking
│       └── system_test.py               # End-to-end integration & security test
│
└── tests/
    ├── sum.c / sum.ll                   # Test: loop summation
    ├── small.c / small.ll               # Test: small helper function
    ├── math.c / math.ll                 # Test: arithmetic functions
    ├── large.c / large.ll               # Test: large function (1500+ instructions)
    ├── sort.c / sort.ll                 # Test: bubble sort with nested loops
    ├── recursion.c / recursion.ll       # Test: mutual recursion
    ├── string.c / string.ll             # Test: string processing
    └── sample.ll                        # Minimal sample IR
```

---

## Prerequisites

| Tool | Version | Purpose |
|------|---------|---------|
| **Python** | 3.10+ | Runtime |
| **LLVM/Clang** | 14+ | Compiling C → IR, running `opt` |
| **pip** | Latest | Package management |

Verify installation:
```bash
python3 --version
clang --version
opt --version
```

---

## Installation

```bash
# 1. Clone the repository (or navigate to project directory)
cd /path/to/explainable_llvm_opt

# 2. Create and activate a virtual environment
python3 -m venv venv
source venv/bin/activate

# 3. Install all dependencies
pip install -r requirements.txt
```

**Dependencies include:** `llvmlite`, `scikit-learn`, `pandas`, `numpy`, `shap`, `lime`, `matplotlib`, `tabulate`

---

## End-to-End Workflow

### Step 1: Write C Test Programs
Write or use existing C source files in the `tests/` directory.

### Step 2: Compile C to LLVM IR
```bash
clang -S -emit-llvm -O0 -Xclang -disable-O0-optnone tests/sum.c -o tests/sum.ll
```

### Step 3: Generate Training Dataset
```bash
python3 generate_data.py
```
This compiles all `.c` files in `tests/`, extracts features using `llvmlite`, queries LLVM's default inlining decisions, and produces `inlining_dataset.csv`.

### Step 4: Preprocess Data
```bash
python3 src/analysis/preprocess.py
```
Produces `cleaned_dataset.csv` and `dataset_report.md`.

### Step 5: Train & Evaluate the ML Model
```bash
python3 src/analysis/train_eval.py
```
Trains Logistic Regression and Random Forest classifiers, outputs `evaluation_report.md`.

### Step 6: Run the Full Explainable Pipeline
```bash
python3 demo.py tests/sum.ll
```
For each function in the IR file, this will:
1. Extract features → 2. Predict Inline/NoInline → 3. Generate SHAP+LIME explanation → 4. Run security checks

### Step 7: Run Comparative Analysis (LLVM vs ML)
```bash
python3 src/analysis/comparative_analysis.py
```
Produces `comparative_report.md`.

### Step 8: Run XAI Feature Importance Analysis
```bash
python3 src/analysis/xai_analysis.py
```
Produces `feature_importance_report.md` and `global_importance.png`.

### Step 9: Validate Explanation Fidelity
```bash
python3 src/analysis/fidelity_analysis.py
```
Produces `explanation_fidelity_report.md`.

### Step 10: Benchmark Performance
```bash
python3 src/analysis/benchmark.py
```
Produces `experimental_evaluation_report.md` and `overhead_comparison.png`.

### Step 11: Run End-to-End System & Security Test
```bash
python3 src/analysis/system_test.py
```
Produces `security_analysis_report.md`.

---

## Running the System

### Quick Demo (Single Command)
```bash
source venv/bin/activate
python3 demo.py tests/math.ll
```

### Expected Output
```
=== Explainable AI Compiler Optimizer Demo ===

[1] Initializing Components...
[2] Training Policy on Real Dataset (inlining_dataset.csv)...
    Model trained.

[3] Analyzing tests/math.ll...

--- Analyzing Function: square ---
    Features: {'inst_count': 5, 'block_count': 1, ...}
    [Optimization Report]
Decision: Inline (0.95)
Reasoning: Function was inlined mainly due to inst_count (+0.13), calls_external (+0.15)
-------------------------------
```

---

## Generated Reports & Deliverables

| Report | Description |
|--------|-------------|
| `dataset_report.md` | Dataset statistics and class distribution |
| `evaluation_report.md` | ML model accuracy, precision, recall, F1-score |
| `comparative_report.md` | LLVM default vs ML policy decision agreement |
| `feature_importance_report.md` | SHAP global and local feature importance |
| `explanation_fidelity_report.md` | Mathematical correctness of SHAP/LIME explanations |
| `experimental_evaluation_report.md` | Latency benchmark: Heuristic vs ML vs Explainable ML |
| `security_analysis_report.md` | Security vulnerability flags per function |
| `global_importance.png` | SHAP global feature importance visualization |
| `overhead_comparison.png` | Performance overhead comparison bar chart |

---

## Technology Stack

| Layer | Technology |
|-------|------------|
| Compiler Infrastructure | LLVM 14+, Clang |
| IR Parsing | llvmlite |
| Machine Learning | scikit-learn (Logistic Regression, Random Forest) |
| Explainability | SHAP (TreeExplainer, LinearExplainer), LIME |
| Visualization | Matplotlib |
| Data Processing | Pandas, NumPy |
| Language | Python 3.10+ |

---

## Team & Acknowledgements

- **Project Title**: Explainable AI in Compiler Optimization
- **Course**: Compiler Design Project
- Built on top of the LLVM compiler infrastructure and inspired by Google's MLGO framework for ML-guided compiler optimization.
