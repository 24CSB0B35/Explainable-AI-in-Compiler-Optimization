# Comparative Analysis: LLVM Default vs ML Policy

## 1. Output Size Comparison (Approximate Instruction Count)
- **LLVM Default Optimizer Size:** 2116 instructions
- **ML Optimizer Size:** 1899 instructions

## 2. Decision Agreement Matrix
- **Overall Agreement Rate:** 30.77%

### Diverging Decisions
The following functions had different optimization decisions:
| File              | Function      | LLVM_Default   | ML_Model   | Agreement   |
|:------------------|:--------------|:---------------|:-----------|:------------|
| math.ll           | compute       | Inline         | NoInline   | No          |
| math.ll           | square        | Inline         | NoInline   | No          |
| math.ll           | cube          | Inline         | NoInline   | No          |
| recursion.ll      | func_b        | Inline         | NoInline   | No          |
| recursion_test.ll | func_b        | Inline         | NoInline   | No          |
| small.ll          | helper        | Inline         | NoInline   | No          |
| sort.ll           | bubble_sort   | Inline         | NoInline   | No          |
| string.ll         | strlen_simple | Inline         | NoInline   | No          |
| sum.ll            | sum_loop      | Inline         | NoInline   | No          |

## 3. Analysis Findings
- The ML model successfully mapped features to the MLGO state representation.
- Predictions were converted to `alwaysinline` / `noinline` attributes, simulating an active pass.
- **Agreement Analysis:** The model achieved an agreement rate of ~31% with LLVM's default heuristic. The primary divergence is the ML model being much more conservative (choosing `NoInline` where LLVM chose `Inline`). This conservative approach prioritized reducing code bloat (evident by the smaller optimized ML IR size: 1899 vs 2116 instructions), but highlights the need for a larger training dataset to fully capture all of LLVM's nuanced edge-cases.