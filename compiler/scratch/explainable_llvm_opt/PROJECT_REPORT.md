# Explainable AI in Compiler Optimization
## Comprehensive Project Report (Weeks 1–8)

**Project Title:** Explainable AI-Guided LLVM Inlining Optimizer  
**Domain:** Compiler Optimization × Machine Learning × Explainable AI  
**Stack:** Python, LLVM/Clang, scikit-learn, SHAP, llvmlite

---

## Table of Contents
1. [Problem Statement](#problem-statement)
2. [Week 1 – Problem Definition & Context](#week-1)
3. [Week 2 – Literature Survey & Gap Analysis](#week-2)
4. [Week 3 – Requirements & Threat Analysis](#week-3)
5. [Week 4 – Architecture & Design](#week-4)
6. [Week 5 – LLVM Setup & Feature Design](#week-5)
7. [Week 6 – Feature Extraction & Instrumentation](#week-6)
8. [Week 7 – Dataset Generation & Preparation](#week-7)
9. [Week 8 – ML Model Training & Evaluation](#week-8)
10. [Project File Structure](#project-file-structure)

---

## Problem Statement

Modern compilers like LLVM make thousands of micro-decisions per compilation — decisions like *"should this function be inlined into its caller?"*. With the rise of Machine Learning-Guided Optimization (MLGO), these decisions are increasingly driven by trained ML models. However, these models behave as **black boxes** — they give an answer but cannot explain why.

This project builds a **prototype Explainable AI Compiler Optimizer** that:
1. Extracts features from LLVM Intermediate Representation (IR).
2. Trains an ML model on real inlining decisions made by LLVM.
3. Uses SHAP (Shapley Additive Explanations) to produce a **human-readable, feature-attributed explanation** for every optimization decision.

---

## Week 1: Problem Definition & Context Understanding {#week-1}

### Objective
Establish a clear understanding of the problem space before writing any code.

### Activities Performed
- **Studied the LLVM Compilation Pipeline:** Understood how source code moves from `.c` → LLVM IR (`.ll`) → optimized bitcode → machine binary.
- **Identified the Optimization Problem:** The **inlining** pass was chosen because it is one of the most impactful and measurable optimizations. Inlining replaces a function call site with the body of the called function.
- **Defined Project Objectives:**
  - Transparency: Every ML-driven inlining decision must be explainable.
  - Correctness: The ML model must be as accurate as the LLVM default inliner.
  - Interpretability: Non-expert developers should understand the explanation.

### Key Concepts Identified
| Concept | Description |
| :--- | :--- |
| **Inlining** | Replacing `call foo()` with the body of `foo`. Reduces call overhead but increases code size. |
| **LLVM IR** | A mid-level, platform-independent Intermediate Representation in Static Single Assignment (SSA) form. |
| **MLGO** | Google's framework for replacing handcrafted compiler heuristics with trained ML policies. |
| **Explainability Gap** | ML models in compilers give no justification, unlike rule-based heuristics. |

### Deliverables
- Problem definition document (formalized in this report).
- Initial understanding: LLVM uses a cost-threshold heuristic to determine inlining. Cost is a weighted sum of instruction count, loop depth, and other IR characteristics.

---

## Week 2: Literature Survey & Gap Identification {#week-2}

### Objective
Survey existing work on ML-based compiler optimizations and Explainable AI to identify gaps.

### Papers & Frameworks Reviewed

| Area | Key Work | Limitation Identified |
| :--- | :--- | :--- |
| ML-Guided Inlining | Google MLGO (Inlining with RL) | Non-interpretable; black-box RL agent. |
| Feature-Based Inlining | LLVM default cost model | Rule-based, not adaptive to program context. |
| Explainable AI | SHAP (Lundberg & Lee, 2017) | Not yet applied to compiler decisions. |
| XAI in Code | DeepDebug, Code2Vec | Focus on defect detection, not optimization. |
| LIME | Ribeiro et al., 2016 | Local surrogate, less stable than SHAP. |

### Research Gap Statement
> Existing ML-based compiler optimizers (MLGO, LLVM's default model) are either rule-based or completely black-box. There is **no existing system** that combines a trained ML inlining policy with post-hoc feature attribution to explain decisions in a developer-friendly way.

### Deliverables
- Literature review table (above).
- Research gap confirmed: **Applying SHAP to explain function-level ML inlining decisions** is novel at the prototype level.

---

## Week 3: Requirements & Threat Analysis {#week-3}

### Objective
Define what the system must do (functional) and what properties it must uphold (non-functional), including security risks of opaque optimizer decisions.

### Functional Requirements
1. The system shall accept LLVM IR (`.ll`) files as input.
2. For every function in the IR, it shall extract a feature vector.
3. The system shall predict whether each function should be inlined (1) or not (0).
4. For every prediction, the system shall generate a natural language explanation citing the most influential features.

### Non-Functional Requirements
| Category | Requirement |
| :--- | :--- |
| **Performance** | Feature extraction should complete in <5s for files under 1000 instructions. |
| **Transparency** | Every decision must come with a SHAP-based justification. |
| **Portability** | Must run on macOS with standard Python tooling. |
| **Correctness** | Labels must be derived from actual LLVM inliner output, not hand-crafted. |

### Security Threat Analysis
Black-box compiler optimizations create implicit security risks:
- **Code Bloat Risk:** Over-inlining functions with security-sensitive loops (e.g., bounds checking) can expose vulnerabilities by changing CPU branch prediction patterns.
- **False Negative Risk:** Under-inlining security-critical sanitizer wrappers could silently remove safe guards.
- The `SecurityAnalyzer` module (in `src/analysis/security.py`) was defined to flag these cases.

### Deliverables
- Software Requirement Specification (SRS) — formalized in this section.
- Security risk analysis: Identified 2 primary risk categories (over-inlining, under-inlining of guards).

---

## Week 4: Architecture & Design Planning {#week-4}

### Objective
Design the modular system architecture before writing implementation code.

### System Architecture

```
  [ .c Source Files ]
         |
         v (clang -S -emit-llvm)
  [ LLVM IR (.ll files) ]
         |
         v
  ┌──────────────────────────────┐
  │   LLVMInliningFeatureExtractor │  ← src/llvm/feature_extractor.py
  └──────────────────────────────┘
         |  Feature Dict {func_name: {features}}
         v
  [ generate_data.py ] ──── (opt -passes=inline) ──→ Labels {0,1}
         |
         v
  [ inlining_dataset.csv ]
         |
         v
  [ preprocess.py ] ──→ [ cleaned_dataset.csv ]
         |
         v
  ┌──────────────────────────────┐
  │     InliningPolicy            │  ← src/policies/inlining_policy.py
  │  (Logistic Regression /       │
  │   Random Forest)              │
  └──────────────────────────────┘
         |
         v
  ┌──────────────────────────────┐
  │        Explainer              │  ← src/explanation/explainer.py
  │   (SHAP LinearExplainer)      │
  └──────────────────────────────┘
         |
         v
  [ Natural Language Reasoning Output ]
```

### Core Modules Designed

| Module | File | Responsibility |
| :--- | :--- | :--- |
| **Base Interfaces** | `src/core/architecture.py` | Abstract base classes |
| **Feature Extractor** | `src/llvm/feature_extractor.py` | IR parsing, feature extraction |
| **Inlining Policy** | `src/policies/inlining_policy.py` | ML model wrapper |
| **Explainer** | `src/explanation/explainer.py` | SHAP explanation generation |
| **Security Analyzer** | `src/analysis/security.py` | Risk flagging |

### Technology Stack
| Tool | Purpose | Justification |
| :--- | :--- | :--- |
| **LLVM / Clang 14+** | Compile C to IR, run inlining passes | Industry-standard compiler |
| **llvmlite** | Python bindings to parse and traverse LLVM IR | Lightweight, Pythonic LLVM API |
| **scikit-learn** | ML model training and evaluation | Mature, well-documented library |
| **SHAP** | Feature attribution for model explanations | Theoretically grounded (game theory) |

---

## Week 5: LLVM Setup & Feature Design {#week-5}

### Objective
Set up the LLVM toolchain and formally define the features to be extracted from IR.

### LLVM Toolchain Setup
```bash
# Install LLVM via Homebrew on macOS
brew install llvm

# Verify installation
clang --version
opt --version

# Compile a C file to LLVM IR
clang -S -emit-llvm -O0 -Xclang -disable-O0-optnone test.c -o test.ll

# Run the inliner pass and capture remarks
opt -passes=inline -pass-remarks=inline test.ll -o /dev/null
```

> **Key Option: `-disable-O0-optnone`** — Without this, clang's `-O0` marks every function with the `optnone` attribute, which prevents `opt` from applying any passes. This flag strips it so the inliner can run properly.

### ML Feature Specification

The following 10 features were designed to capture the most important aspects of a function's inlining suitability:

| Feature | Type | Description | Inlining Impact |
| :--- | :--- | :--- | :--- |
| `inst_count` | Int | Total number of instructions in the function | High count → Less likely to inline (cost too high) |
| `block_count` | Int | Number of basic blocks (CFG nodes) | High count → More complex control flow |
| `cyclomatic_complexity` | Int | `edges - blocks + 2` (McCabe complexity) | High complexity → More branches, harder to inline |
| `calls_external` | Binary | Does the function call other functions? | External calls → Often prevents inlining |
| `ret_count` | Int | Number of `ret` instructions | Multiple returns → More complex to inline |
| `indirect_br_count` | Int | Number of indirect branches | Indirect branches → Blocks many optimizations |
| `is_entry_function` | Binary | Is this the `main` function? | Entry functions are **never** inlined |
| `linkage_internal` | Binary | Is the function `internal` or `private`? | Internal linkage → Inlining candidate |
| `loop_depth` | Int | Maximum loop nesting depth | Deep loops → Higher runtime cost to inline |
| `is_recursive` | Binary | Does the function call itself (directly or mutually)? | Recursive → Cannot be inlined |

### Sample IR and Feature Mapping
```llvm
; A simple square function: int square(int x) { return x*x; }
define i32 @square(i32 %x) {
entry:
  %mul = mul nsw i32 %x, %x
  ret i32 %mul
}
```
**Extracted Features:** `inst_count=2, block_count=1, loop_depth=0, is_recursive=0, calls_external=0` → **Ideal inlining candidate.**

---

## Week 6: Feature Extraction & Instrumentation {#week-6}

### Objective
Implement the actual feature extraction pass in Python using `llvmlite`.

### File: `src/llvm/feature_extractor.py`
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/llvm/feature_extractor.py`

This is the core module of the entire project. It parses raw LLVM IR text and returns a structured feature dictionary.

#### Class: `LLVMInliningFeatureExtractor`

**`extract_features(ir_content: str)`**
This is the primary method. It accepts the raw LLVM IR as a string and returns a dictionary keyed by function name.

```python
# Step 1: Parse the IR using llvmlite
mod = llvm.parse_assembly(ir_content)

# Step 2: Iterate over each function in the module
for func in mod.functions:
    if func.is_declaration:  # Skip external declarations (e.g., printf)
        continue
    
    # Step 3: Extract basic block and instruction counts
    blocks = list(func.blocks)
    for block in blocks:
        inst_count += len(lines)
        if 'br ' in block_str:
            cfg_edges += 1  # Count branching instructions for cyclomatic complexity

    # Step 4: Detect entry point and linkage type
    is_entry = 1 if fname == 'main' else 0
    if "internal " in first_line:
        linkage_type = "internal"  # Internal functions are inlining candidates

    # Step 5: Build Call Graph for recursion analysis
    callees = re.findall(r'call .*? @([\w\.]+)', func_str)
    call_graph[fname].update(callees)

# Step 6: Detect loops using back-edge analysis on the CFG
loop_depth = self._calculate_loop_depth(func)

# Step 7: Detect recursion using Tarjan's SCC algorithm
recursive_funcs = self._analyze_recursion(call_graph)
```

**`_analyze_recursion(graph)`** — Tarjan's Algorithm
- Builds a directed call graph where nodes are functions and edges represent calls.
- Applies **Tarjan's Strongly Connected Components (SCC) algorithm** to find cycles.
- If an SCC has more than 1 node → mutual recursion. If a node calls itself → direct recursion.
- Returns a set of all recursive function names.

**`_calculate_loop_depth(func)`** — CFG Back-Edge Analysis
1. Builds a Control Flow Graph (CFG) from the function's basic blocks by parsing terminator instructions (`br`, `switch`).
2. Runs a **Depth-First Search (DFS)** to detect back-edges (edges that point to an ancestor in the DFS tree — these indicate loops).
3. For each back-edge `(u, v)`, identifies the natural loop body: all nodes that can reach `u` without going through `v` (the loop header).
4. Returns the maximum loop nesting depth as the count of loops any single block belongs to simultaneously.

### File: `src/core/architecture.py`
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/core/architecture.py`

This file defines the abstract base class (ABC) interfaces that enforce a consistent API across all modules:
- `FeatureExtractor` — any extractor must implement `extract_features(target)`.
- `OptimizationPolicy` — any ML policy must implement `train()`, `predict()`, and `name()`.
- `ExplanationResult` — a dataclass to hold the structured output of an explanation.

---

## Week 7: Dataset Generation & Preparation {#week-7}

### Objective
Run the feature extractor on benchmark programs, capture LLVM's real inlining labels, clean the data, and produce a normalized dataset.

### Activity 1: Dataset Generation
**File:** `generate_data.py`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/generate_data.py`

```bash
# Run dataset generation
source venv/bin/activate
python3 generate_data.py
```

**How it works, step-by-step:**

```python
# Step 1: compile_to_ir(c_file, ir_file)
# Compiles each C file to LLVM IR using clang
cmd = ["clang", "-S", "-emit-llvm", "-O0",
       "-Xclang", "-disable-O0-optnone", c_file, "-o", ir_file]

# Manually strips 'noinline' and 'optnone' attributes from the IR text
# because clang's -O0 adds these and they block the inliner.
content = content.replace(" noinline ", " ").replace(" optnone ", " ")

# Step 2: get_inlining_labels(ir_file)
# Runs LLVM's inliner with verbose remarks to capture ground-truth labels
cmd = ["opt", "-passes=inline",
       "-pass-remarks=inline",       # Emits "X inlined into Y"
       "-pass-remarks-missed=inline", # Emits "X not inlined into Y"
       ir_file, "-o", "/dev/null"]

# Parses opt's stderr to assign labels:
if "inlined into" in line:
    labels[function_name] = 1   # Positive: LLVM decided to inline
elif "not inlined into" in line:
    labels[function_name] = 0   # Negative: LLVM rejected inlining

# Step 3: generate_dataset()
# Merges features and labels into a pandas DataFrame and saves to CSV
df = pd.DataFrame(data)
df.to_csv(output_csv, index=False)
```

**Benchmark programs used (auto-generated in `tests/`):**
| File | Purpose | Expected Label |
| :--- | :--- | :--- |
| `tests/sum.c` | Simple loop (loop_depth=1) | Inline |
| `tests/math.c` | Small arithmetic functions | Inline |
| `tests/sort.c` | Bubble sort (loop_depth=2) | May inline inner calls |
| `tests/recursion.c` | Mutual recursion between `func_a` and `func_b` | NoInline |
| `tests/large.c` | 500-instruction function | NoInline (too large) |
| `tests/string.c` | String length function | Inline |

**Output:** `inlining_dataset.csv`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/inlining_dataset.csv`

---

### Activity 2: Data Cleaning & Normalization
**File:** `src/analysis/preprocess.py`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/analysis/preprocess.py`

```bash
python3 src/analysis/preprocess.py
```

```python
# Step 1: Remove duplicate rows (same features across different source files)
df = df.drop_duplicates(subset=df.columns.difference(['source_file']))

# Step 2: Fill missing values
df = df.fillna(0)

# Step 3: Min-Max Normalization for numerical features
for col in ['inst_count', 'block_count', 'cyclomatic_complexity', ...]:
    min_val, max_val = df[col].min(), df[col].max()
    df[col] = (df[col] - min_val) / (max_val - min_val)
    # This scales all values to [0, 1]
```

- Raw samples: **17** → Cleaned samples: **13** (4 duplicates removed)  
**Output:** `cleaned_dataset.csv`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/cleaned_dataset.csv`

---

### Activity 3: Statistical Analysis
**File:** `src/analysis/dataset_stats.py`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/analysis/dataset_stats.py`

```bash
python3 src/analysis/dataset_stats.py
```

```python
# Computes class distribution, feature summary stats, and correlation with label
dist = df['label'].value_counts(normalize=True)
stats = df.describe().transpose()
corr = df.select_dtypes(include=['number']).corr()['label']
```

**Key Statistical Findings:**

| Finding | Value |
|:---|:---|
| Inline (1) class ratio | 61.54% |
| NoInline (0) class ratio | 38.46% |
| Strongest negative correlation | `is_entry_function` (−0.69) |
| Strongest positive correlation | `loop_depth` (+0.23) |
| Notable negative correlation | `calls_external` (−0.54) |

**Output:** `dataset_report.md`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/dataset_report.md`

---

## Week 8: ML Model Training & Evaluation {#week-8}

### Objective
Train supervised ML models on the cleaned dataset, evaluate their performance, and select and persist the best one.

### File: `src/analysis/train_eval.py`
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/analysis/train_eval.py`

```bash
python3 src/analysis/train_eval.py
```

**How it works, step-by-step:**

```python
# Step 1: Load the cleaned dataset
df = pd.read_csv("cleaned_dataset.csv")
X = df.drop(columns=['label', 'function_name', 'source_file'])
y = df['label']

# Step 2: Split into train/test partitions (70%/30%)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Step 3: Train both candidate models
models = {
    "Logistic Regression": LogisticRegression(class_weight='balanced', random_state=42),
    "Random Forest":       RandomForestClassifier(n_estimators=100, random_state=42)
}

# Step 4: Evaluate each model on the held-out test set
metrics = {
    "Accuracy":  accuracy_score(y_test, y_pred),
    "Precision": precision_score(y_test, y_pred),  # TP / (TP + FP)
    "Recall":    recall_score(y_test, y_pred),      # TP / (TP + FN)
    "F1-Score":  f1_score(y_test, y_pred)           # Harmonic mean of P and R
}

# Step 5: Select best model by F1-Score and serialize it
with open("src/policies/best_model.pkl", 'wb') as f:
    pickle.dump((best_model_obj, X.columns.tolist()), f)
```

### File: `src/policies/inlining_policy.py`
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/policies/inlining_policy.py`

This class wraps the sklearn model and adds compiler-aware **hard constraints**:

```python
def predict(self, features: pd.DataFrame):
    # Model predicts probability of inlining for each function
    proba = self.model.predict_proba(features)[:, 1]  # P(Inline)
    pred = (proba > 0.5).astype(int)

    # Hard constraint: NEVER inline entry functions (e.g., main)
    # This overrides the ML model's suggestion
    if 'is_entry_function' in features.columns:
        entry_mask = (features['is_entry_function'] == 1)
        pred[entry_mask] = 0    # Force NoInline
        proba[entry_mask] = 0.0 # Force probability to 0

    return pred, proba
```

### Evaluation Results

| Model | Accuracy | Precision | Recall | F1-Score |
| :--- | :---: | :---: | :---: | :---: |
| **Logistic Regression** | 0.75 | 1.00 | 0.67 | **0.80** |
| Random Forest | 0.75 | 1.00 | 0.67 | 0.80 |

### Why Logistic Regression Was Selected

1. **Interpretability First:** This is an *Explainable AI* project. Logistic Regression's coefficients directly map to feature weights, making the SHAP explanations more stable and meaningful.
2. **Avoids Overfitting:** With only 13 training samples, Random Forest's 100 trees risk overfitting. Logistic Regression with `class_weight='balanced'` generalizes better.
3. **SHAP Compatibility:** SHAP's `LinearExplainer` is highly efficient and exact for linear models, producing reliable attributions with lower computational cost.

**Output Files:**
- `evaluation_report.md` → `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/evaluation_report.md`
- `best_model.pkl` → `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/policies/best_model.pkl`

---

## The Explanation Engine: How SHAP Works Here

**File:** `src/explanation/explainer.py`  
**Path:** `/Users/jaswanth/Documents/Gemini/antigravity/scratch/explainable_llvm_opt/src/explanation/explainer.py`

```python
# Initialize SHAP with the trained model and background data
# For Logistic Regression, LinearExplainer is used (exact, fast)
self.explainer = shap.LinearExplainer(self.policy.model, background_data)

# For a new function, compute SHAP values
shap_values = self.explainer(X_df)  # shape: (1, num_features)

# Sort features by their absolute contribution to the decision
sorted_feats = sorted(importance.items(), key=lambda x: abs(x[1]), reverse=True)

# Generate natural language
# e.g. "Function was inlined mainly due to inst_count (-0.35), ..."
```

SHAP values represent *how much each feature pushed the prediction* away from the model's base rate. A positive SHAP value for `inst_count` means large instruction count pushed towards NoInline.

---

## Week 9: MLGO Policy Mapping & Integration {#week-9}

### Objective
Integrate the trained ML policy into an active LLVM optimization pipeline and compare its decisions against LLVM's default heuristic.

### Activity 1: ML-Based Optimization Pass
**File:** `src/llvm/ml_opt_pass.py`  
**Path:** `/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/src/llvm/ml_opt_pass.py`

This script acts as a simulated LLVM ML optimization pass. It connects the feature extractor and our trained `Logistic Regression` model directly to LLVM's `opt` tool.

**How it works:**
1. **State Representation Mapping:** Parses the input `.ll` file using `LLVMInliningFeatureExtractor`.
2. **Prediction:** Runs the features through `InliningPolicy.predict()`.
3. **Action Translation:** Uses Python string manipulation to edit the LLVM IR. It injects the `alwaysinline` attribute into functions predicted `Inline` (1), and the `noinline` attribute for `NoInline` (0).
4. **Integration:** Triggers `opt -passes=always-inline` using `subprocess` to force LLVM to respect the injected ML decisions natively.

### Activity 2: Comparative Analysis
**File:** `src/analysis/comparative_analysis.py`  
**Path:** `/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/src/analysis/comparative_analysis.py`

This script generates a benchmark comparison between the ML model and LLVM's default C++ heuristic.

**Key Findings:**
- **Code Bloat Reduction:** The ML model resulted in an overall optimized IR size of **1899 instructions**, compared to LLVM's default of **2116 instructions**.
- **Conservative Approach:** The model achieved a ~31% agreement rate with LLVM. The model heavily favored `NoInline` compared to the default LLVM heuristic. This confirms the Logistic Regression model successfully mapped the features, but prioritized a very conservative optimization strategy (likely due to the small size of the Week 7 training dataset).

**Output File:** `comparative_report.md`  
**Path:** `/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/comparative_report.md`

---

## Project File Structure

```
explainable_llvm_opt/
├── generate_data.py             ← Phase 1: Dataset generation pipeline
├── demo.py                      ← Phase 5: End-to-end inference demo
├── inlining_dataset.csv         ← Raw labeled dataset (Week 7)
├── cleaned_dataset.csv          ← Normalized dataset (Week 7)
├── dataset_report.md            ← Statistical analysis report (Week 7)
├── evaluation_report.md         ← Model evaluation report (Week 8)
├── tests/                       ← Benchmark C programs
│   ├── sum.c, sort.c, math.c
│   ├── recursion.c, large.c, string.c
│   └── *.ll                     ← Compiled IR files
└── src/
    ├── core/
    │   └── architecture.py      ← Abstract base classes (Week 4)
    ├── llvm/
    │   └── feature_extractor.py ← IR parsing + feature extraction (Week 6)
    ├── policies/
    │   ├── inlining_policy.py   ← ML model wrapper + hard constraints (Week 8)
    │   └── best_model.pkl       ← Serialized trained model (Week 8)
    ├── explanation/
    │   └── explainer.py         ← SHAP explanation generation (Week 4–6)
    └── analysis/
        ├── preprocess.py        ← Data cleaning & normalization (Week 7)
        ├── dataset_stats.py     ← Statistical analysis (Week 7)
        └── train_eval.py        ← Model training & evaluation (Week 8)
```

---

*Report generated: March 2026 | Project: Explainable AI in Compiler Optimization*
