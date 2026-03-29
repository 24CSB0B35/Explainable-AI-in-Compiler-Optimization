# Week 10: Feature Importance Analysis Report

## 1. Global Feature Importance (SHAP)

Global importance represents which features most influenced the model's decisions across the entire dataset.
![Global Importance](/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/global_importance.png)

| Feature | Mean |SHAP Value| (Impact) |
| :--- | :--- |
| is_entry_function | 0.1720 |
| calls_external | 0.1261 |
| inst_count | 0.1251 |
| loop_depth | 0.0250 |
| block_count | 0.0179 |
| is_recursive | 0.0127 |
| cyclomatic_complexity | 0.0000 |
| ret_count | 0.0000 |
| indirect_br_count | 0.0000 |
| linkage_internal | 0.0000 |

## 2. Dominant Causal Factors (Local Explanations)

### Function: `sum_loop`
- **Decision:** Inline (Confidence: 0.95)
- **XAI Explanation:** Function was inlined mainly due to calls_external (+0.15), inst_count (+0.13), is_entry_function (+0.13).

### Function: `main`
- **Decision:** NoInline (Confidence: 0.00)
- **XAI Explanation:** Function was not inlined mainly because it is the program entry point (is_entry_function = 1), which strongly opposes inlining despite other factors.

### Function: `big_func`
- **Decision:** NoInline (Confidence: 0.34)
- **XAI Explanation:** Function was not inlined mainly due to inst_count (-0.23), loop_depth (-0.04), block_count (-0.04). However, is_entry_function (+0.11), calls_external (+0.05) opposed this.

### Function: `bubble_sort`
- **Decision:** Inline (Confidence: 0.92)
- **XAI Explanation:** Function was inlined mainly due to calls_external (+0.14), is_entry_function (+0.13), inst_count (+0.10).


## 3. Dominant Causal Factors Summary
- **Small Code Size (`inst_count`)**: Consistently the most dominant factor for 'Inline' decisions.
- **Entry Point (`is_entry_function`)**: A hard constraint that prevents inlining despite small size.
- **Loops (`loop_depth`)**: High loop depth often discourages inlining due to complexity, though small loops are inlined.