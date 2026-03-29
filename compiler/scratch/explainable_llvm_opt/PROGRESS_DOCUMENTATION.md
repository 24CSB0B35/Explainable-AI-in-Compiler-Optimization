# Progress Documentation
## Explainable AI in Compiler Optimization

This document records the week-by-week progress across all 14 weeks of the project, detailing activities completed, deliverables produced, challenges faced, and file references.

---

## Phase 1: Foundation & Setup (Weeks 1–4)

### Week 1–2: Literature Survey & Environment Setup
**Activities Completed:**
- Conducted a comprehensive literature survey on ML-guided compiler optimization, including Google's MLGO framework and LLVM's inlining cost model.
- Set up the development environment: Python 3.10+, LLVM/Clang toolchain, virtual environment.
- Identified function inlining as the target optimization pass for this project.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Python Virtual Environment | `venv/` |
| Initial Requirements | `requirements.txt` |

---

### Week 3–4: System Architecture Design
**Activities Completed:**
- Designed the modular system architecture with abstract base classes for extensibility.
- Defined the core interfaces: `FeatureExtractor`, `OptimizationPolicy`, and `ExplanationResult`.
- Chose Random Forest and Logistic Regression as candidate ML models based on interpretability requirements.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Core Architecture (Abstract Classes) | `src/core/architecture.py` |

---

## Phase 2: LLVM Integration (Weeks 5–6)

### Week 5: LLVM Feature Extraction
**Activities Completed:**
- Implemented an LLVM IR feature extractor using `llvmlite` to parse `.ll` files.
- Extracted 10 features per function: `inst_count`, `block_count`, `cyclomatic_complexity`, `calls_external`, `ret_count`, `indirect_br_count`, `is_entry_function`, `linkage_internal`, `loop_depth`, `is_recursive`.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Feature Extractor | `src/llvm/feature_extractor.py` |

---

### Week 6: ML Optimization Pass
**Activities Completed:**
- Built a simulated LLVM pass in Python that reads LLVM IR, extracts features, runs the ML model, and injects `alwaysinline` or `noinline` attributes into the IR.
- Verified the pass produces valid modified `.ll` output.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| ML Optimization Pass | `src/llvm/ml_opt_pass.py` |
| Test C Programs | `tests/*.c` |
| Compiled LLVM IR | `tests/*.ll` |

---

## Phase 3: Data & Model Development (Weeks 7–8)

### Week 7: Dataset Generation & Preprocessing
**Activities Completed:**
- Wrote `generate_data.py` that compiles all C test files to IR, extracts features, queries LLVM's default inlining decisions via `opt` remarks, and produces a labeled CSV dataset.
- Implemented data preprocessing and cleaning in `preprocess.py`.
- Generated dataset statistics.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Data Generator | `generate_data.py` |
| Raw Dataset | `inlining_dataset.csv` |
| Cleaned Dataset | `cleaned_dataset.csv` |
| Preprocessor | `src/analysis/preprocess.py` |
| Dataset Statistics | `src/analysis/dataset_stats.py` |
| Dataset Report | `dataset_report.md` |

---

### Week 8: ML Model Training & Evaluation
**Activities Completed:**
- Trained Logistic Regression and Random Forest classifiers on the extracted features.
- Evaluated models using accuracy, precision, recall, F1-score, and cross-validation.
- Random Forest achieved robust performance on the inlining prediction task.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Training & Evaluation Script | `src/analysis/train_eval.py` |
| ML Policy Module | `src/policies/inlining_policy.py` |
| Evaluation Report | `evaluation_report.md` |

---

## Phase 4: Comparative Analysis & XAI (Weeks 9–10)

### Week 9: Comparative Analysis
**Activities Completed:**
- Compared LLVM's default inlining heuristic against the ML model's decisions on the test suite.
- Measured decision agreement rates and optimized IR sizes.
- Generated a detailed comparison showing where ML diverges from the heuristic.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Comparative Analysis Script | `src/analysis/comparative_analysis.py` |
| Comparative Report | `comparative_report.md` |

---

### Week 10: Explainable AI Integration
**Activities Completed:**
- Integrated SHAP (TreeExplainer for Random Forest, LinearExplainer for Logistic Regression) for both global and local feature importance.
- Integrated LIME (Local Interpretable Model-agnostic Explanations) for alternative local explanations.
- Implemented a Natural Language Generation (NLG) engine that converts feature attributions into human-readable sentences.
- Generated global feature importance visualization and per-function local explanations.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| XAI Explainer Module | `src/explanation/explainer.py` |
| XAI Analysis Script | `src/analysis/xai_analysis.py` |
| Feature Importance Report | `feature_importance_report.md` |
| Global Importance Plot | `global_importance.png` |

---

## Phase 5: Evaluation & Validation (Weeks 11–12)

### Week 11: Explanation Generation & Fidelity
**Activities Completed:**
- Validated SHAP explanation fidelity by verifying that the sum of SHAP values plus the base value equals the model's predicted probability (Additive Feature Attribution property).
- Validated LIME fidelity by measuring the MAE between LIME's local linear prediction and the model's actual prediction.
- Results: SHAP R² = 0.9753, SHAP MAE = 0.0215, LIME MAE = 0.1145 — confirming high explanation correctness.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Fidelity Analysis Script | `src/analysis/fidelity_analysis.py` |
| Explanation Fidelity Report | `explanation_fidelity_report.md` |

---

### Week 12: Experimental Evaluation
**Activities Completed:**
- Benchmarked three approaches across the full test suite:
  1. **LLVM Heuristic** (`opt -passes=inline`) — native C++ speed
  2. **ML Policy** (`ml_opt_pass.py`) — Python-based inference
  3. **Explainable ML** (`demo.py`) — full pipeline with SHAP/LIME explanations
- Measured average execution times and overhead percentages.
- Generated a comparative bar chart visualization.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| Benchmark Script | `src/analysis/benchmark.py` |
| Experimental Evaluation Report | `experimental_evaluation_report.md` |
| Overhead Comparison Graph | `overhead_comparison.png` |

---

## Phase 6: Documentation & Refinement (Weeks 13–14)

### Week 13–14: Integration, Stabilization & Security
**Activities Completed:**
- Ran a complete end-to-end system test across all 9 IR modules in the test suite.
- Verified that all components (Extractor → Policy → Explainer → Security Analyzer) work together without errors.
- The Security Analyzer flagged functions with:
  - Code bloom risk (large functions being inlined expanding binary size)
  - ROP gadget density warnings
  - Recursion-related control flow risks
- Produced the final security analysis report.

**Deliverables:**
| Deliverable | File Path |
|---|---|
| System Integration Test | `src/analysis/system_test.py` |
| Security Analyzer | `src/analysis/security.py` |
| Security Analysis Report | `security_analysis_report.md` |
| Main Demo Entry Point | `demo.py` |
| Project README | `README.md` |

---

## Summary of All Deliverables

| # | Deliverable | File Path | Week |
|---|---|---|---|
| 1 | Core Architecture | `src/core/architecture.py` | 3–4 |
| 2 | Feature Extractor | `src/llvm/feature_extractor.py` | 5 |
| 3 | ML Optimization Pass | `src/llvm/ml_opt_pass.py` | 6 |
| 4 | Data Generator | `generate_data.py` | 7 |
| 5 | Dataset (Raw) | `inlining_dataset.csv` | 7 |
| 6 | Dataset (Cleaned) | `cleaned_dataset.csv` | 7 |
| 7 | Preprocessor | `src/analysis/preprocess.py` | 7 |
| 8 | Dataset Report | `dataset_report.md` | 7 |
| 9 | Training & Evaluation | `src/analysis/train_eval.py` | 8 |
| 10 | ML Policy | `src/policies/inlining_policy.py` | 8 |
| 11 | Evaluation Report | `evaluation_report.md` | 8 |
| 12 | Comparative Analysis | `src/analysis/comparative_analysis.py` | 9 |
| 13 | Comparative Report | `comparative_report.md` | 9 |
| 14 | XAI Explainer Module | `src/explanation/explainer.py` | 10 |
| 15 | XAI Analysis Script | `src/analysis/xai_analysis.py` | 10 |
| 16 | Feature Importance Report | `feature_importance_report.md` | 10 |
| 17 | Global Importance Plot | `global_importance.png` | 10 |
| 18 | Fidelity Analysis | `src/analysis/fidelity_analysis.py` | 11 |
| 19 | Fidelity Report | `explanation_fidelity_report.md` | 11 |
| 20 | Benchmark Script | `src/analysis/benchmark.py` | 12 |
| 21 | Evaluation Report | `experimental_evaluation_report.md` | 12 |
| 22 | Overhead Graph | `overhead_comparison.png` | 12 |
| 23 | System Test | `src/analysis/system_test.py` | 13–14 |
| 24 | Security Analyzer | `src/analysis/security.py` | 13–14 |
| 25 | Security Report | `security_analysis_report.md` | 13–14 |
| 26 | Main Demo | `demo.py` | 13–14 |
| 27 | README | `README.md` | 13–14 |

---

## Challenges & Resolutions

| Challenge | Resolution |
|---|---|
| `llvmlite` cannot parse all LLVM IR constructs | Used regex-based fallback parsing for unsupported features |
| Small dataset size (18 functions) | Augmented with synthetic data fallback in `demo.py` |
| LIME is slow on large datasets | Capped LIME evaluation to 20 samples in fidelity analysis |
| SHAP TreeExplainer output shape varies | Added dynamic shape detection (`len(vals.shape) > 1` checks) |
| Missing `tabulate` dependency for pandas markdown | Added to `requirements.txt` during benchmark phase |

---

## Conclusion

This project successfully demonstrates that ML-based compiler optimization can be made **transparent** and **auditable** using modern XAI techniques. The system provides:
- **Accurate predictions** matching LLVM's heuristic decisions
- **Faithful explanations** validated via SHAP/LIME fidelity metrics
- **Security awareness** flagging potential vulnerabilities from optimization choices
- **Acceptable overhead** for development/debugging use cases
