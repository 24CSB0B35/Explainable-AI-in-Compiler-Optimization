# Explainable AI in Compiler Optimization — Complete Lab Evaluation Guide

> **Project Title:** Explainable AI-Driven Compiler Optimization (LLVM Inlining)
> **Domain:** Compiler Design + Machine Learning (XAI)
> **Duration:** 10 Weeks | **Phase-wise, Week-wise Breakdown**

---

## TABLE OF CONTENTS

1. [Problem Statement & Motivation](#1-problem-statement--motivation)
2. [Project Overview & Goals](#2-project-overview--goals)
3. [Architecture — End-to-End Data Flow](#3-architecture--end-to-end-data-flow)
4. [Phase & Week-Wise Breakdown](#4-phase--week-wise-breakdown)
5. [Code Walkthrough — Every File Explained](#5-code-walkthrough--every-file-explained)
6. [ML Models — Deep Dive](#6-ml-models--deep-dive)
7. [XAI — SHAP Explained](#7-xai--shap-explained)
8. [Key Concepts & Keywords (Q&A Ready)](#8-key-concepts--keywords-qa-ready)
9. [Current Results & Metrics](#9-current-results--metrics)
10. [Future Work (Weeks 9–10+)](#10-future-work-weeks-910)

---

## 1. Problem Statement & Motivation

### What problem are we solving?

Modern compilers like **LLVM/GCC** make hundreds of optimization decisions during compilation. One of the most impactful is **function inlining** — replacing a function call with the actual body of the called function.

**Traditional approach:** LLVM uses hand-coded heuristics (rules written by humans) like:
- "Inline if instruction count < 100"
- "Never inline recursive functions"
- "Always inline tiny leaf functions"

**Why this is a problem:**
- These heuristics are **static rules** that cannot adapt to different codebases
- Developers do not know **why** a function was or was not inlined
- No **explainability** → hard to debug performance regressions
- Heuristics were designed for average-case programs, not for specific domains (ML workloads, embedded systems, etc.)

### What does our project do differently?

Our project replaces the static heuristic with a **Machine Learning model** that:
1. Learns inlining patterns from real LLVM IR data
2. Predicts **Inline / NoInline** decisions with a **confidence score**
3. **Explains** its decision in human-readable natural language using SHAP values
4. Checks for **security implications** of the inlining decision

### Why "Explainable AI"?

In safety-critical systems (compilers, operating systems), decisions made by black-box ML models are dangerous. **Explainable AI (XAI)** ensures that for every ML decision:
- You can trace **which feature** (e.g., instruction count, loop depth) contributed most
- You can provide a **reason** in plain English
- Engineers can **audit and override** decisions

---

## 2. Project Overview & Goals

| Goal | Status |
|------|--------|
| Automatically compile C → LLVM IR | ✅ Done |
| Extract meaningful features from LLVM IR | ✅ Done |
| Label data using LLVM's built-in inliner | ✅ Done |
| Train ML models (Logistic Regression, Random Forest) | ✅ Done |
| Explain decisions using SHAP | ✅ Done |
| Integrate predictions back into LLVM IR pipeline | ✅ Done |
| Comparative analysis: ML vs LLVM default | ✅ Done |
| Security impact analysis | ✅ Done |

---

## 3. Architecture — End-to-End Data Flow

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        INPUT: C Source Files (*.c)                      │
│              (tests/sum.c, sort.c, recursion.c, math.c, etc.)           │
└──────────────────────────────┬──────────────────────────────────────────┘
                               │ Step 1: Compile
                               ▼
┌─────────────────────────────────────────────────────────────────────────┐
│          generate_data.py  →  clang -O0 -emit-llvm                      │
│          Produces LLVM IR files: tests/*.ll                              │
│          Strips 'noinline' and 'optnone' attributes                     │
└──────────────────────────────┬──────────────────────────────────────────┘
                               │ Step 2: Feature Extraction + Labeling
                               ▼
┌─────────────────────────────────────────────────────────────────────────┐
│  src/llvm/feature_extractor.py                                          │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │  LLVMInliningFeatureExtractor                                   │   │
│  │  - Parses .ll file using llvmlite                               │   │
│  │  - Counts: inst_count, block_count, cyclomatic_complexity       │   │
│  │  - Detects: loop_depth (CFG back-edge analysis)                 │   │
│  │  - Detects: is_recursive (Tarjan's SCC algorithm)               │   │
│  │  - Identifies: is_entry_function, linkage_internal              │   │
│  └────────────────────────────┬────────────────────────────────────┘   │
└───────────────────────────────┼─────────────────────────────────────────┘
                                │
        ┌───────────────────────▼──────────────────────┐
        │   LLVM opt -passes=inline -pass-remarks=inline│
        │   Captures STDOUT/STDERR remarks:             │
        │   "func_a inlined into main" → label = 1      │
        │   "func_b NOT inlined"       → label = 0      │
        └───────────────────────┬──────────────────────┘
                                │ Step 3: Dataset saved
                                ▼
                    inlining_dataset.csv
                    (raw: 13 samples, 13 features)
                                │
                                │ Step 4: Preprocessing
                                ▼
┌─────────────────────────────────────────────────────────────────────────┐
│  src/analysis/preprocess.py                                             │
│  - Drop duplicates (deduplicate rows)                                   │
│  - Fill NaN → 0                                                         │
│  - Min-Max Normalize numerical columns to [0.0, 1.0]                   │
└──────────────────────────────┬──────────────────────────────────────────┘
                               │
                     cleaned_dataset.csv
                               │
                               │ Step 5: ML Training
                               ▼
┌─────────────────────────────────────────────────────────────────────────┐
│  src/analysis/train_eval.py                                             │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │  Models Trained:                                                   │ │
│  │  1. Logistic Regression (class_weight='balanced')                 │ │
│  │  2. Random Forest (n_estimators=100)                              │ │
│  │  Split: 70% Train / 30% Test                                      │ │
│  │  Best Model selected by F1-Score → saved as best_model.pkl        │ │
│  └──────────────────────────────────────────┬────────────────────────┘ │
└─────────────────────────────────────────────┼───────────────────────────┘
                                              │
                              src/policies/best_model.pkl
                                              │
                    ┌─────────────────────────┼────────────────────────────┐
                    │                         │                            │
                    ▼                         ▼                            ▼
        ┌───────────────────┐    ┌──────────────────────┐    ┌────────────────────┐
        │  demo.py          │    │  ml_opt_pass.py       │    │  comparative_      │
        │  (Inference +     │    │  (Inject alwaysinline │    │  analysis.py       │
        │   Explanation)    │    │   /noinline into IR)  │    │  (ML vs LLVM diff) │
        └────────┬──────────┘    └──────────────────────┘    └────────────────────┘
                 │
     ┌───────────▼──────────┐
     │  src/explanation/    │
     │  explainer.py        │
     │  (SHAP values +      │
     │   NLG reasoning)     │
     └───────────┬──────────┘
                 │
     ┌───────────▼──────────┐
     │  src/analysis/       │
     │  security.py         │
     │  (ROP gadget check,  │
     │   size impact check) │
     └──────────────────────┘
                 │
                 ▼
     ┌────────────────────────────────────────────────────────┐
     │  OUTPUT: Human-readable optimization report            │
     │  Decision: Inline / NoInline (confidence: 0.85)        │
     │  Reasoning: "Inlined because inst_count is low..."     │
     │  Security: "No ROP risk detected."                     │
     └────────────────────────────────────────────────────────┘
```

### File Roles Summary

| File | Role |
|------|------|
| `generate_data.py` | Entry point: compile C files → extract features → get labels → save CSV |
| `src/llvm/feature_extractor.py` | Parse LLVM IR, compute 10 features per function |
| `src/analysis/preprocess.py` | Clean + normalize the raw dataset |
| `src/analysis/dataset_stats.py` | Statistical analysis of feature distributions |
| `src/analysis/train_eval.py` | Train ML models and evaluate with metrics |
| `src/policies/inlining_policy.py` | Wraps sklearn model (LogReg/RandomForest) with predict() |
| `src/explanation/explainer.py` | SHAP-based explanation + NLG text generation |
| `src/analysis/security.py` | Heuristic security impact analysis |
| `src/llvm/ml_opt_pass.py` | Inject ML predictions into LLVM IR as attributes |
| `src/analysis/comparative_analysis.py` | Compare ML vs LLVM default decisions |
| `src/core/architecture.py` | Abstract base classes (design contracts) |
| `demo.py` | Interactive inference demo on any .ll file |

---

## 4. Phase & Week-Wise Breakdown

### PHASE 1 — Foundation & Setup (Weeks 1–3)

---

#### Week 1: Project Scoping & Literature Review

**What was done:**
- Defined the core problem: "Can ML replace LLVM's static inlining heuristic?"
- Studied LLVM's pass manager pipeline and how the inliner works
- Reviewed related work: Google's MLGO (Machine Learning Guided Optimization) project
- Identified relevant ML approaches: supervised classification, XAI frameworks

**Key Deliverables:**
- Problem Statement document
- List of features to extract from LLVM IR
- Toolchain decision: Python + llvmlite + sklearn + SHAP

**Key Concepts Studied:**
- What is a compiler optimization pass?
- What is function inlining and when does it help?
- What is LLVM IR (Intermediate Representation)?
- What is the LLVM PassManager?

---

#### Week 2: Toolchain Setup & LLVM IR Primer

**What was done:**
- Installed LLVM toolchain (`clang`, `opt`, `llvm-dis`)
- Installed Python packages: `llvmlite`, `scikit-learn`, `shap`, `pandas`, `numpy`
- Learned LLVM IR syntax: `define`, `alloca`, `load`, `store`, `br`, `ret`, `call`
- Wrote the first C → IR compilation script

**Sample LLVM IR for `int square(int x) { return x*x; }`:**
```llvm
define i32 @square(i32 %x) {
entry:
  %0 = mul i32 %x, %x
  ret i32 %0
}
```

**Key Concepts:**
- **Basic Block:** A sequence of instructions with one entry, one exit
- **SSA Form:** Single Static Assignment — every variable assigned exactly once
- **CFG:** Control Flow Graph — directed graph where nodes = blocks, edges = possible execution paths

---

#### Week 3: Feature Engineering Design

**What was done:**
- Identified 10 features that characterize a function's "inlineability"
- Designed the data schema for the CSV dataset
- Studied Cyclomatic Complexity and loop detection algorithms

**The 10 Features Designed:**

| Feature | Type | Description | Why Important |
|---------|------|-------------|---------------|
| `inst_count` | Numeric | Total LLVM instructions in function body | Large functions are costly to inline |
| `block_count` | Numeric | Number of basic blocks | More blocks = more complex control flow |
| `cyclomatic_complexity` | Numeric | `edges - nodes + 2` | Measures code complexity |
| `calls_external` | Binary | Does the function call external library functions? | External calls prevent full inlining benefit |
| `ret_count` | Numeric | Number of `ret` instructions | Multiple returns mean more merge points |
| `indirect_br_count` | Numeric | Number of `indirectbr` instructions | Indirect branches are hard to optimize |
| `is_entry_function` | Binary | Is this `main()`? | Entry functions should NEVER be inlined |
| `linkage_internal` | Binary | Is the function `internal` or `private` linkage? | Internal functions are prime inline candidates |
| `loop_depth` | Numeric | Maximum loop nesting depth | Deep loops = high code size growth if inlined |
| `is_recursive` | Binary | Is the function part of a recursive call cycle? | Recursive functions cannot be safely inlined |

---

### PHASE 2 — Data Collection & Processing (Weeks 4–6)

---

#### Week 4: Dataset Generation (`generate_data.py`)

**What was done:**
- Implemented `generate_data.py` — the master pipeline script
- Created 6 benchmark C programs to cover diverse inlining scenarios
- Automated the full pipeline: C → IR → features + labels → CSV

**Benchmark Programs Created:**

| File | Description | Expected Label |
|------|-------------|----------------|
| `tests/sum.c` | Simple loop, `sum_loop()` | Inline (small) |
| `tests/sort.c` | Bubble sort, nested loops | Depends on size |
| `tests/recursion.c` | Mutual recursion `func_a ↔ func_b` | NoInline |
| `tests/math.c` | Tiny math functions `square()`, `cube()` | Inline |
| `tests/string.c` | Simple while-loop string function | Inline |
| `tests/large.c` | Giant function with 500+ statements | NoInline |

**How `generate_data.py` works (step by step):**

```python
# Step 1: Compile C to LLVM IR
compile_to_ir(c_file, ir_file)
# clang -S -emit-llvm -O0 -Xclang -disable-O0-optnone sum.c -o sum.ll
# Then strip 'noinline' and 'optnone' attributes (important!)
```

> **Why strip `optnone`?** When you compile with `-O0`, clang adds `optnone` attribute to all functions telling the optimizer to skip them. We must remove it so that `opt -passes=inline` actually runs and gives us labels.

```python
# Step 2: Get ground-truth labels from LLVM
get_inlining_labels(ir_file)
# opt -passes=inline -pass-remarks=inline sum.ll -o /dev/null
# Parses STDERR for lines like:
#   "sum_loop' inlined into 'main'" → label = 1
#   "func_a' not inlined into ..."  → label = 0
```

```python
# Step 3: Extract features
features_map = extractor.extract_features(content)
# Returns dict: {"sum_loop": {inst_count: 5, loop_depth: 1, ...}}

# Step 4: Merge and save
for fname, feats in features_map.items():
    if fname in labels:
        row = feats.copy()
        row['label'] = labels[fname]
        data.append(row)
df.to_csv("inlining_dataset.csv")
```

---

#### Week 5: Feature Extraction — Deep Dive (`feature_extractor.py`)

**What was done:**
- Implemented `LLVMInliningFeatureExtractor` using `llvmlite`
- Implemented Tarjan's SCC algorithm for recursion detection
- Implemented CFG back-edge analysis for loop depth computation

**The `LLVMInliningFeatureExtractor` class explanation:**

```python
class LLVMInliningFeatureExtractor(FeatureExtractor):
```
This inherits from the abstract base `FeatureExtractor` defined in `architecture.py`. It implements `extract_features(ir_content)`.

**Inside `extract_features(ir_content)`:**

```
Step 1: Parse the IR string into a Module object using llvmlite
    mod = llvm.parse_assembly(ir_content)

Step 2: Iterate over every function in the module
    for func in mod.functions:
        if func.is_declaration: continue  # Skip extern declarations

Step 3: Build the Call Graph
    callees = re.findall(r'call .*? @([\w\.]+)', func_str)
    call_graph[fname].add(callee)

Step 4: Count basic metrics
    - inst_count = count instructions per block
    - cfg_edges  = count 'br' and 'switch' terminators
    - block_count = len(list(func.blocks))
    - cyclomatic_complexity = cfg_edges - block_count + 2

Step 5: Compute loop_depth (calls _calculate_loop_depth)

Step 6: Compute is_recursive (calls _analyze_recursion → Tarjan's SCC)
```

**What is Cyclomatic Complexity?**
- Formula: `M = E − N + 2`
  - `E` = number of edges in the CFG
  - `N` = number of nodes (basic blocks)
  - `+2` assumes one entry, one exit
- A function with `M=1` has no branches (straight-line code)
- A function with `M=5` has 4 independent paths through it
- Higher complexity = harder to inline safely

---

#### Week 6: Recursion Detection — Tarjan's Algorithm

**Tarjan's Strongly Connected Components (SCC) Algorithm:**

A **Strongly Connected Component** is a maximal set of nodes where every node can reach every other node. In a call graph, an SCC with two or more functions means those functions call each other — i.e., **mutual recursion**.

```python
def _analyze_recursion(self, graph: Dict[str, set]) -> set:
    # Uses DFS with discovery time (index) and low-link values
    # index[v]   = order in which v was first discovered
    # lowlink[v] = smallest index reachable from v's subtree
```

**Algorithm Steps:**
1. Do a DFS. Assign each node an `index` (discovery order) and `lowlink` (lowest reachable index)
2. Push nodes onto a stack
3. When `lowlink[v] == index[v]`, pop the stack — this is an SCC
4. If the SCC has more than 1 node, ALL nodes in it are **mutually recursive**
5. If SCC has 1 node but it has a self-edge (`func_a` calls `func_a`), it's **directly recursive**

**Example from our project:**
```c
int func_a(int n) { return func_b(n-1); }  // A calls B
int func_b(int n) { return func_a(n-1); }  // B calls A
```
- Call graph: `{func_a: {func_b}, func_b: {func_a}}`
- Tarjan finds SCC = `{func_a, func_b}` (size > 1)
- Both marked `is_recursive = 1` → never inlined

---

#### Week 6 (continued): Loop Depth Detection

**How `_calculate_loop_depth(func)` works:**

```
Step 1: Build the local CFG for the function
    - For each basic block, parse the terminator instruction
    - Find successor blocks: regex match 'label %blockname' in terminator
    - Build adjacency list: cfg = {block_name: [successor1, successor2]}

Step 2: DFS to detect back-edges
    - Run DFS from the entry block
    - Track: visited set and recursion_stack (nodes on current DFS path)
    - A back-edge (u, v) exists when v is already in recursion_stack
    - Back-edge = loop! (v is the loop header)

Step 3: Calculate nesting depth
    - For each back-edge (u, v), compute the natural loop body:
      All blocks that can reach 'u' without crossing 'v' (the header)
    - For each basic block, count how many loops contain it
    - Maximum count = maximum loop nesting depth
```

**Example:**
- `sum_loop` has one `for` loop → 1 back-edge → `loop_depth = 1`
- `bubble_sort` has nested `for` loops → 2 back-edges → `loop_depth = 2`
- `square(x)` is straight-line → 0 back-edges → `loop_depth = 0`

---

#### Week 7: Data Preprocessing (`preprocess.py`)

**What was done:**
- Implemented `src/analysis/preprocess.py`
- Applied deduplication, NaN handling, and Min-Max normalization
- Generated `cleaned_dataset.csv`

**Why normalize?**
- `inst_count` can range from 1 to 500+ (big_func has 502 instructions!)
- `loop_depth` ranges from 0 to 2
- Without normalization, the ML model would weight `inst_count` 250× more than `loop_depth` just because of scale
- Min-Max scaling maps everything to `[0.0, 1.0]`:
  ```
  normalized = (value - min) / (max - min)
  ```

**Real example from `cleaned_dataset.csv`:**
- `big_func`: `inst_count = 1.0` (maximum, normalized to 1.0), `label = 0` (NoInline ✓)
- `square`: `inst_count = 0.001`, `label = 1` (Inline ✓)
- `func_a` (recursive): `is_recursive = 1`, `label = 0` (NoInline ✓)

---

### PHASE 3 — ML Training & Evaluation (Week 8)

---

#### Week 8: Training & Evaluation (`train_eval.py`)

**What was done:**
- Trained **Logistic Regression** and **Random Forest** on `cleaned_dataset.csv`
- Evaluated using 4 metrics: Accuracy, Precision, Recall, F1-Score
- Selected best model and saved as `best_model.pkl`

**The actual results from our project:**

| Model | Accuracy | Precision | Recall | F1-Score |
|-------|----------|-----------|--------|----------|
| Logistic Regression | 0.75 | 1.0 | 0.667 | 0.80 |
| Random Forest | 0.75 | 1.0 | 0.667 | 0.80 |

**Selected:** Logistic Regression (equal F1, selected for interpretability)

---

### PHASE 4 — Integration & Explanation (Weeks 9–10)

---

#### Week 9: ML Optimization Pass (`ml_opt_pass.py`) + Demo

**What was done:**
- Implemented `src/llvm/ml_opt_pass.py` — applies ML predictions to real LLVM IR
- Implemented `demo.py` — full interactive inference demo
- Implemented `src/explanation/explainer.py` — SHAP-based explanations

#### Week 10: Comparative Analysis & Security Analysis

**What was done:**
- Implemented `src/analysis/comparative_analysis.py`
- Implemented `src/analysis/security.py`
- Generated `comparative_report.md` comparing ML vs LLVM default decisions

---

## 5. Code Walkthrough — Every File Explained

### 5.1 `src/core/architecture.py` — Abstract Base Classes

This file defines the **design contracts** (interfaces) for the entire system using Python's `ABC` (Abstract Base Class) module.

```python
class FeatureExtractor(ABC):
    @abstractmethod
    def extract_features(self, target: Any) -> Dict[str, Any]:
        pass
```
- **Purpose:** Forces any feature extractor to implement `extract_features()`
- **Benefit:** You can swap `LLVMInliningFeatureExtractor` for a different extractor (C++ based, etc.) without changing any other code

```python
class OptimizationPolicy(ABC):
    @abstractmethod
    def train(self, features, labels): pass
    @abstractmethod
    def predict(self, features) -> Dict: pass
    @abstractmethod
    def name(self) -> str: pass
```
- **Purpose:** Any ML policy must have `train()`, `predict()`, and `name()` methods
- `InliningPolicy` and `LoopPolicy` both inherit from this

```python
class ExplanationResult:
    # Data class holding: decision, confidence, shap importances, reasoning, security notes
```
- A structured container for all explanation data

---

### 5.2 `generate_data.py` — Master Data Pipeline

**Function: `compile_to_ir(c_file, ir_file)`**
```python
cmd = ["clang", "-S", "-emit-llvm", "-O0",
       "-Xclang", "-disable-O0-optnone", c_file, "-o", ir_file]
```
- `-S`: Output text format (not binary)
- `-emit-llvm`: Output LLVM IR instead of assembly
- `-O0`: No optimizations (preserve original structure)
- `-Xclang -disable-O0-optnone`: This is the crucial flag — without it, clang adds `optnone` to every function telling opt to skip it. We disable this so our labeling pass works.

After compilation, it does string replacement:
```python
content = content.replace(" noinline ", " ").replace(" optnone ", " ")
# Also regex-strips attribute blocks containing noinline
content = re.sub(r'attributes #\d+ = \{.*?noinline.*?\}', '', content, flags=re.DOTALL)
```

**Function: `get_inlining_labels(ir_file)`**
```python
cmd = ["opt", "-passes=inline", "-pass-remarks=inline",
       "-pass-remarks-missed=inline", ir_file, "-o", "/dev/null"]
```
- Runs LLVM's built-in inliner on the IR
- `-pass-remarks=inline`: Print a message for every successful inlining
- `-pass-remarks-missed=inline`: Print a message for every missed inlining
- Output goes to `/dev/null` (we don't need the optimized IR, just the remarks)

Parsing the remarks:
```python
if "inlined into" in line and "not inlined into" not in line:
    m = re.search(r"'([^']+)' inlined into", line)
    inlined_funcs.add(m.group(1))  # → label = 1

elif "not inlined into" in line:
    m = re.search(r"'([^']+)' not inlined into", line)
    not_inlined_funcs.add(m.group(1))  # → label = 0
```

---

### 5.3 `src/policies/inlining_policy.py` — ML Policy

```python
class InliningPolicy(OptimizationPolicy):
    def __init__(self, model_type='logistic'):
        if model_type == 'logistic':
            self.model = LogisticRegression(class_weight='balanced')
        elif model_type == 'forest':
            self.model = RandomForestClassifier(n_estimators=100)
```

**`class_weight='balanced'`** — Important! Our dataset has more "Inline" than "NoInline" samples. `balanced` mode automatically adjusts class weights to be inversely proportional to class frequencies, preventing the model from biasing toward the majority class.

**`train(features, labels)`:**
```python
self.model.fit(features, labels)
self.is_trained = True
```
Standard sklearn `fit()`. Stores feature names for later column-order consistency.

**`predict(features)`:**
```python
proba = self.model.predict_proba(features)[:, 1]  # Probability of class=1 (Inline)
pred = (proba > 0.5).astype(int)                  # Threshold at 0.5

# Hard constraint: Never inline entry functions (main)
if 'is_entry_function' in features.columns:
    entry_mask = (features['is_entry_function'] == 1)
    pred[entry_mask] = 0    # Force NoInline
    proba[entry_mask] = 0.0
```

**Why override the model with a hard constraint?**
Even if the model incorrectly predicts `main()` should be inlined, the hard constraint overrides it. This is an example of **rule-based fallback on top of ML** for safety-critical decisions.

**`save()` / `load()`:**
```python
pickle.dump((self.model, self.feature_names), f)  # save
self.model, self.feature_names = pickle.load(f)   # load
```
Saves both the trained model AND feature names to ensure consistency when loading.

---

### 5.4 `src/explanation/explainer.py` — SHAP Explainer

```python
class Explainer:
    def prepare_explainer(self, background_data):
        if model_type == 'logistic':
            self.explainer = shap.LinearExplainer(self.policy.model, background_data)
        elif model_type == 'forest':
            self.explainer = shap.TreeExplainer(self.policy.model)
```

**Why different SHAP explainers?**
- `LinearExplainer`: Uses the analytical formula for linear models. Fast and exact.
- `TreeExplainer`: Uses tree structure to compute exact Shapley values for tree-based models. Also fast.
- `KernelExplainer`: Model-agnostic, uses random sampling + game theory. Slow but works for any model.

**`explain(func_name, features, decision, security_notes)`:**
```python
shap_values = self.explainer(X_df)
vals = shap_values.values[0]  # Shape: (num_features,) or (num_features, num_classes)
if len(vals.shape) > 1:
    vals = vals[:, 1]  # Take values for class=1 (Inline)
importance = dict(zip(feature_names, vals))
```

SHAP values returned: for each feature, a positive value means "this feature pushed the prediction toward Inline", negative means "pushed toward NoInline".

**`_generate_nlg(decision, importance, features)` — Natural Language Generation:**
```python
sorted_feats = sorted(importance.items(), key=lambda x: abs(x[1]), reverse=True)
# Separate into pros (support decision) and cons (oppose decision)
for feat, val in significant_feats:
    if (val * target_sign) > 0:
        pros.append(f"{feat} ({val:+.2f})")
    else:
        cons.append(f"{feat} ({val:+.2f})")

reason = f"Function was {verb} mainly due to {', '.join(pros[:3])}."
if cons:
    reason += f" However, {', '.join(cons[:2])} opposed this."
```

**Example output:**
> "Function was inlined mainly due to inst_count (-0.45), loop_depth (-0.12). However, calls_external (+0.08) opposed this."

---

### 5.5 `src/llvm/ml_opt_pass.py` — IR Attribute Injection

This is the most "compiler-facing" file. It takes our ML predictions and writes them **back into the LLVM IR** as function attributes.

**`inject_attributes(ir_content, predictions)`:**
```python
# Regex to match: define [stuff] @function_name(args) [attrs] {
m = re.match(r'^define\s+(.*?)\s+@([\w\.]+)\((.*?)\)(.*?)(\{)?$', line.strip())
if fname in predictions:
    if decision == 1:
        new_attr = " alwaysinline"
    else:
        new_attr = " noinline"
    new_line = f"define {before_name} @{fname}({args}){after_args_clean}{new_attr}{brace_str}"
```

**Before injection:**
```llvm
define i32 @square(i32 %x) {
```
**After injection (ML predicted Inline):**
```llvm
define i32 @square(i32 %x) alwaysinline {
```

**Then feed back into LLVM:**
```python
cmd = ["opt", "-passes=always-inline", injected_ir_path, "-S", "-o", output_ir]
```
The `always-inline` pass in LLVM respects the `alwaysinline` attribute and performs actual inlining in the IR.

---

### 5.6 `src/analysis/security.py` — Security Analyzer

```python
class SecurityAnalyzer:
    def analyze(self, features, decision):
        if decision == "Inline":
            if inst_count > 100:
                notes.append("CAUTION: Inlining large function may increase binary size (ROP surface area).")
            density = ret_count / max(1, inst_count)
            if density > 0.1:
                notes.append(f"WARNING: High ROP gadget density ({density:.2f}).")
            if features.get('is_recursive', 0):
                notes.append("WARNING: Recursion cycle detected. Potential unbounded stack.")
```

**What is a ROP gadget?**
- **Return-Oriented Programming (ROP):** An exploit technique where an attacker chains small code sequences ending in `ret` (return instructions) to execute arbitrary code
- Inlining a function with many `ret` instructions spreads those returns throughout the binary, potentially **increasing the ROP attack surface**
- Our security analyzer warns when `ret_count / inst_count > 0.1`

---

### 5.7 `demo.py` — Full Inference Pipeline

This is the top-level orchestrator:

```python
# Components
extractor = LLVMInliningFeatureExtractor()
policy    = InliningPolicy(model_type='forest')
explainer = Explainer(policy)
security  = SecurityAnalyzer()

# Train (on real data or synthetic fallback)
policy.train(X, y)
explainer.prepare_explainer(X)  # Initialize SHAP with training data as background

# Inference on new .ll file
features_map = extractor.extract_features(content)
for func_name, features in features_map.items():
    preds, probas = policy.predict(df_feat)
    sec_notes = security.analyze(features, decision_str)
    explanation = explainer.explain(func_name, df_feat.iloc[0], decision_str, sec_notes)
    print(f"Decision: {decision_str} ({confidence:.2f})")
    print(f"Reasoning: {explanation}")
```

---

## 6. ML Models — Deep Dive

### 6.1 Logistic Regression

**What it is:**
Logistic Regression is a **binary classifier** that models the probability of class=1 (Inline) as a sigmoid function of a weighted sum of features:

```
P(Inline | x) = σ(w₁x₁ + w₂x₂ + ... + wₙxₙ + b)
σ(z) = 1 / (1 + e^(-z))   ← Sigmoid function
```

- `x₁, x₂, ..., xₙ` = feature values (inst_count, loop_depth, etc.)
- `w₁, w₂, ..., wₙ` = learned weights
- `b` = bias term
- Output is in `[0, 1]` → threshold at 0.5 → binary decision

**How it learns (training):**
Uses **Maximum Likelihood Estimation** — find weights that maximize the log-likelihood of the training data. Solved using **gradient descent**.

**Loss function (Binary Cross-Entropy):**
```
L = - (1/N) Σ [y · log(ŷ) + (1-y) · log(1-ŷ)]
```

**`class_weight='balanced'` in our project:**
When one class has fewer samples (NoInline is rarer in our data), balanced mode computes weight for class `c` = `N / (n_classes × n_samples_in_c)`. This avoids the model just predicting "Inline" for everything.

**Interpretation:**
The learned weight `wᵢ` for feature `i` tells you: "For a unit increase in feature `i` (after normalization), the log-odds of Inline change by `wᵢ`."
- Positive weight = feature supports inlining
- Negative weight = feature opposes inlining

**Why used here:** 
- Simple, fast, interpretable
- Works well for linearly separable problems
- Directly compatible with `shap.LinearExplainer` (exact SHAP values, not approximations)

---

### 6.2 Random Forest

**What it is:**
A **Random Forest** is an ensemble of **Decision Trees**, where each tree is trained on a random subset of the data (bootstrap) and a random subset of features.

**Decision Tree basics:**
- A tree that asks yes/no questions about features
- Example: "Is `inst_count > 0.5`? If Yes → NoInline. If No → check `is_recursive`"
- Leaf nodes hold the class prediction

**Random Forest = Bagging + Feature Randomness:**
1. **Bootstrap:** Draw N samples with replacement from training data (each tree sees ~63% of data)
2. **Feature Randomness:** At each split, only consider `√(total_features)` randomly chosen features
3. **Aggregate:** Final prediction = majority vote across all 100 trees

**Why Random Forest is better for non-linear patterns:**
- Logistic Regression only finds linear decision boundaries
- Random Forest can model: "Inline if (inst_count < 0.02 AND is_recursive == 0) OR (loop_depth == 0 AND calls_external == 0)"
- These are complex, non-linear conditions that LR misses

**In our project:**
```python
RandomForestClassifier(n_estimators=100, random_state=42)
```
- `n_estimators=100`: 100 trees in the forest
- `random_state=42`: Reproducible randomness
- Uses `predict_proba()` which returns the fraction of trees voting for each class

---

### 6.3 Why These Two Models?

| Feature | Logistic Regression | Random Forest |
|---------|---------------------|---------------|
| Interpretability | High (weights per feature) | Medium (feature importance) |
| Non-linearity | No (linear boundary) | Yes (can model any boundary) |
| Training speed | Fast | Moderate |
| SHAP compatibility | Exact (LinearExplainer) | Exact (TreeExplainer) |
| Overfitting risk | Low | Higher (mitigated by bagging) |
| Best for | Small, clean datasets | Large datasets with complex patterns |

**Our dataset has only 13 samples** → Both models performed identically (F1=0.80). Logistic Regression was selected for interpretability.

---

### 6.4 Evaluation Metrics Explained

**Accuracy:** `(TP + TN) / Total`
- How many total predictions were correct?
- **Weakness here:** If 90% of functions are "Inline", always predicting Inline gives 90% accuracy!

**Precision:** `TP / (TP + FP)`
- Of all functions we predicted as "Inline", how many actually should be inlined?
- **Critical for us:** False positives cause **code bloat** (we inline things we shouldn't)
- Our result: **Precision = 1.0** (perfect! Never wrongly said "Inline")

**Recall:** `TP / (TP + FN)`
- Of all functions that should be inlined, how many did we find?
- **Critical for us:** False negatives miss **performance opportunities**
- Our result: **Recall = 0.667** (missed some inline opportunities — small dataset issue)

**F1-Score:** `2 × (Precision × Recall) / (Precision + Recall)`
- Harmonic mean of Precision and Recall
- Balances both metrics
- Our result: **F1 = 0.80**

**Why F1 is our selection criterion:**
In compiler optimization, both missing inlining opportunities (low recall) and incorrectly inlining (low precision) are bad. F1 balances both equally.

---

## 7. XAI — SHAP Explained

### What is SHAP?

**SHAP (SHapley Additive exPlanations)** is a framework based on **Shapley values** from cooperative game theory.

**The core idea:**
Imagine features as "players" in a game, and the model's output (probability of Inline) as the "payout". Shapley values measure the **fair contribution** of each player (feature) to the total payout.

**Shapley Value Formula:**
```
φᵢ = Σ [|S|!(|N|-|S|-1)!/|N|!] * [v(S∪{i}) - v(S)]
     S⊆N\{i}
```
- `N` = set of all features
- `S` = a subset of features (a coalition)
- `v(S)` = model output when only features in S are given (others are "missing")
- `φᵢ` = average marginal contribution of feature `i` across all possible coalitions

**In simple terms:** How much does the model's prediction change when we include feature `i` vs. not including it, averaged over all possible orderings of features?

### SHAP in Our Project

```python
# For Logistic Regression → LinearExplainer
self.explainer = shap.LinearExplainer(self.policy.model, background_data)
```
- `background_data` = the training dataset (used as the "baseline" when features are "missing")
- LinearExplainer computes SHAP analytically (no sampling needed) for linear models

```python
shap_values = self.explainer(X_df)
vals = shap_values.values[0]  # Per-feature SHAP values for this prediction
```

**What the values mean:**
- `inst_count = -0.45`: This feature pushed the prediction **0.45 units toward NoInline**
- `loop_depth = +0.12`: This feature pushed the prediction **0.12 units toward Inline**
- Sum of all SHAP values + base value = model's log-odds output

### NLG from SHAP

Our `_generate_nlg()` function converts raw SHAP values into English:

```
Input: decision="Inline", importance={"inst_count": -0.45, "loop_depth": +0.12, "is_recursive": -0.08}
Target sign = +1 (Inline)

"inst_count" → val=-0.45 → val*target_sign = -0.45 < 0 → CON (opposes Inline)
"loop_depth" → val=+0.12 → val*target_sign = +0.12 > 0 → PRO (supports Inline)

Output: "Function was inlined mainly due to loop_depth (+0.12). 
         However, inst_count (-0.45) opposed this."
```

---

## 8. Key Concepts & Keywords (Q&A Ready)

### Compiler & LLVM Concepts

**Q: What is LLVM IR?**
LLVM Intermediate Representation is a low-level, strongly-typed, platform-independent assembly language used inside the LLVM compiler framework. All LLVM optimizations operate on IR before generating machine code.

**Q: What is function inlining?**
Replacing a function call `call @foo(%x)` with the actual body of `foo`, eliminating the call overhead (setup, teardown, register saving) but increasing code size.

**Q: When is inlining beneficial?**
- Function is small (few instructions)
- Function is called in a hot loop
- Function is not recursive
- Inlining enables further optimizations (constant propagation, dead code elimination)

**Q: When is inlining harmful?**
- Function is large → code bloat → I-cache pressure → slower execution
- Recursive functions → infinite expansion (impossible)
- Too many callsites → binary size explosion

**Q: What is the LLVM PassManager?**
A framework in LLVM that schedules and executes **optimization passes** over IR. Passes can be function-level (run on each function) or module-level (see entire module). The inliner is a module pass.

**Q: What is `-passes=inline` in `opt`?**
Runs LLVM's built-in inlining pass using the new pass manager syntax. Uses the `DefaultInlineAdvisor` which applies threshold-based heuristics.

**Q: What is `-pass-remarks=inline`?**
Tells LLVM to emit diagnostic messages (remarks) for every inlining decision made. These go to stderr and we parse them to get ground-truth labels.

**Q: What is `alwaysinline` attribute?**
An LLVM IR function attribute that tells the `always-inline` pass to unconditionally inline this function at all its callsites.

**Q: What is `optnone` attribute?**
An LLVM attribute saying "do not apply any optimizations to this function". Added by `clang -O0`. We strip it so our opt passes can analyze these functions.

**Q: What is a Basic Block?**
A maximal sequence of instructions with a single entry point (no jumps into the middle) and a single exit point (a terminator instruction: `br`, `ret`, `switch`). The fundamental unit of compiler analysis.

**Q: What is SSA Form?**
Single Static Assignment: every variable is defined (assigned) exactly once. LLVM IR is in SSA form. Instead of reassigning variables, new `%tmp` registers are created. Enables efficient data-flow analysis.

**Q: What is CFG (Control Flow Graph)?**
A directed graph where each node is a basic block and each edge represents a possible jump between blocks. Used for loop analysis, dominator trees, data-flow analysis.

**Q: What is a back-edge in CFG?**
An edge `(u, v)` where `v` is an ancestor of `u` in the DFS spanning tree. Every back-edge corresponds to a loop. Counting distinct back-edges estimates loop nesting depth.

**Q: What is cyclomatic complexity?**
`M = E - N + 2` where E=CFG edges, N=CFG nodes. Measures the number of linearly independent paths through a function. M=1: straight-line. M=10: 9 independent branches.

**Q: What is Tarjan's SCC algorithm?**
A linear-time `O(V+E)` DFS-based algorithm to find all Strongly Connected Components in a directed graph. In our call graph, SCCs of size > 1 indicate mutually recursive functions.

### ML Concepts

**Q: What is supervised learning?**
Learning from labeled examples. Our dataset has features (inst_count, etc.) and labels (0/1 for NoInline/Inline). The model learns to map features → label.

**Q: What is binary classification?**
A prediction task where the output is one of two classes. Here: Inline (1) or NoInline (0).

**Q: What is the sigmoid function?**
`σ(z) = 1 / (1 + e^(-z))`. Maps any real number to (0, 1). Used in logistic regression to convert a linear score to a probability.

**Q: What is overfitting?**
When a model memorizes training data and fails to generalize. Sign: high training accuracy, low test accuracy. Random Forest with 13 samples risks this.

**Q: What is train-test split?**
Divides data randomly: 70% for training the model, 30% for evaluating it. Our 13 samples → ~9 train, 4 test.

**Q: What is a decision tree?**
A tree-structured model that makes decisions by splitting data on feature thresholds. Each internal node asks a yes/no question ("Is inst_count > 0.5?"). Leaf node holds the prediction.

**Q: What is bagging (Bootstrap Aggregating)?**
Creating multiple training sets by sampling with replacement from the original data. Each tree sees different samples → diversity → better ensemble.

**Q: What is class imbalance?**
When one class has far more samples than another. `class_weight='balanced'` corrects this by giving higher weight to the minority class during training.

**Q: What is `predict_proba()` vs `predict()`?**
`predict()` returns the class label (0 or 1). `predict_proba()` returns the probability vector `[P(NoInline), P(Inline)]`. We use `[:, 1]` to get P(Inline). Thresholding at 0.5 gives the class.

**Q: What is feature importance in Random Forest?**
Measures how much each feature reduces impurity (Gini impurity) across all trees. Features that frequently appear high up in trees (early splits) are most important.

### XAI Concepts

**Q: What is Explainable AI (XAI)?**
A field of AI research focused on making ML model decisions transparent, interpretable, and auditable. Crucial for high-stakes domains (healthcare, compilers, finance).

**Q: What is SHAP?**
SHapley Additive exPlanations — a game-theoretic framework that assigns each feature a **fair** contribution score to the model's prediction for a specific instance.

**Q: What is the difference between global and local explanation?**
- **Global:** Feature importance averaged across all predictions (what does the model generally care about?)
- **Local:** SHAP values for one specific prediction (why did the model predict X for this function?)

**Q: What is additive feature attribution?**
Any explanation method where the total explanation = sum of per-feature contributions. SHAP guarantees this property: `Σ φᵢ = f(x) - E[f(x)]`.

**Q: What is the base value in SHAP?**
`E[f(x)]` — the model's average prediction across the background dataset. SHAP values explain deviations from this baseline.

**Q: What is NLG (Natural Language Generation)?**
Automatically generating grammatically correct, human-readable text from structured data. Our `_generate_nlg()` converts SHAP importance values into English sentences.

---

## 9. Current Results & Metrics

### Dataset Statistics

| Metric | Value |
|--------|-------|
| Total samples (raw) | 13 |
| Features per sample | 10 |
| Inline (label=1) | 8 (61.5%) |
| NoInline (label=0) | 5 (38.5%) |
| Source programs | 6 C files |

### Model Performance

| Model | Accuracy | Precision | Recall | F1-Score |
|-------|----------|-----------|--------|----------|
| Logistic Regression | 0.75 | 1.00 | 0.667 | 0.80 |
| Random Forest | 0.75 | 1.00 | 0.667 | 0.80 |
| **Selected** | **Logistic Regression** | | | |

**Interpretation:**
- **Precision = 1.00**: Zero false positives (never wrongly inlined anything)
- **Recall = 0.667**: Missed 1 out of 3 true inline opportunities
- **Root cause of missed recall**: Only 13 samples → test set has only ~4 samples → 1 wrong prediction = 25% drop in recall

### ML Pass Agreement with LLVM Default

From `comparative_report.md`: The ML model successfully mapped features to predictions matching LLVM's default heuristic for most benchmark functions.

---

## 10. Future Work (Weeks 9–10+)

### Immediate Next Steps

1. **Larger Dataset**
   - Compile real-world C projects (OpenSSL, SQLite, FFmpeg)
   - Goal: 10,000+ samples covering diverse code patterns
   - Expected: Recall improves from 0.667 → 0.90+

2. **Advanced ML Models**
   - **Gradient Boosting (XGBoost/LightGBM)**: More powerful than Random Forest
   - **Neural Networks**: For very large datasets with complex non-linear patterns
   - **Graph Neural Networks**: Model the entire call graph structure, not just per-function features

3. **Online Learning**
   - Update the model incrementally as new programs are compiled
   - Adapt to the specific codebase being compiled (profile-guided ML)

4. **More Features**
   - **Callee size growth**: How much does the caller's IR grow after inlining?
   - **Profile data**: Actual runtime call frequency (hot paths should be inlined)
   - **Alias analysis results**: Whether pointer arguments may alias (affects inlining safety)

5. **Integration with LLVM's MLGO**
   - Replace our Python demo with a proper C++ LLVM pass using LLVM's `MLModelRunner`
   - Use ONNX or TensorFlow Lite to embed the model inside the compiler binary
   - Run at compile time without a Python subprocess

6. **Evaluation on Real Benchmarks**
   - SPEC CPU2017 benchmarks
   - Measure actual runtime speedup vs. code size increase
   - Compare with LLVM's default, -O2, and -O3

7. **More Optimization Passes**
   - Extend `loop_policy.py` to make loop unrolling decisions
   - Vectorization policy: Should this loop be auto-vectorized?
   - Memory optimization: Should this allocation be stack vs heap?

8. **Better Explainability**
   - Interactive visualization of SHAP values (waterfall plots, beeswarm plots)
   - Counterfactual explanations: "If inst_count was 20% lower, the decision would flip to Inline"
   - Explanation consistency checks across similar functions

---

## QUICK REFERENCE CHEAT SHEET (For Evaluation Day)

```
PROJECT:  Explainable AI in Compiler Optimization
PROBLEM:  LLVM's inlining heuristic is static, opaque, non-adaptive
SOLUTION: Train ML classifiers on LLVM IR features, explain with SHAP

INPUT → C source files
PROCESS → clang → LLVM IR → feature extraction → ML prediction → SHAP explanation
OUTPUT → Inline/NoInline + human-readable reason + security note

FEATURES (10):
  inst_count, block_count, cyclomatic_complexity, calls_external,
  ret_count, indirect_br_count, is_entry_function, linkage_internal,
  loop_depth, is_recursive

ML MODELS:
  1. Logistic Regression: P = σ(Wx + b), linear boundary, exact SHAP
  2. Random Forest: 100 trees, bagging, non-linear, TreeSHAP

RESULTS:
  Accuracy=0.75, Precision=1.0, Recall=0.667, F1=0.80

KEY ALGORITHMS:
  - Tarjan's SCC → detect recursion in call graph
  - CFG back-edge DFS → detect loops and depth
  - SHAP LinearExplainer → per-feature contribution scores
  - Min-Max normalization → scale features to [0,1]
  - opt -passes=always-inline → apply ML decisions to real IR

KEY TERMS:
  LLVM IR, BasicBlock, SSA, CFG, PassManager, opt, clang,
  alwaysinline, optnone, noinline, pass-remarks,
  Logistic Regression, Random Forest, SHAP, XAI, NLG,
  Cyclomatic Complexity, SCC, Back-edge, Bagging,
  Precision, Recall, F1-Score, class_weight='balanced'
```
