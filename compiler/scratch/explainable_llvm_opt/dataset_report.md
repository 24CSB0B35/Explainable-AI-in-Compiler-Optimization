# Dataset Statistics Report

## Overview
- **Total Samples:** 13
- **Total Features:** 10 (excluding label, name, file)

## Class Distribution
- **NoInline (0):** 38.46%
- **Inline (1):** 61.54%

## Feature Summary
|                       |   count |      mean |      std |   min |        25% |        50% |       75% |   max |
|:----------------------|--------:|----------:|---------:|------:|-----------:|-----------:|----------:|------:|
| inst_count            |      13 | 0.0850041 | 0.275173 |     0 | 0.00265957 | 0.00731383 | 0.0119681 |     1 |
| block_count           |      13 | 0.207692  | 0.292864 |     0 | 0          | 0          | 0.3       |     1 |
| cyclomatic_complexity |      13 | 0         | 0        |     0 | 0          | 0          | 0         |     0 |
| calls_external        |      13 | 0.461538  | 0.518875 |     0 | 0          | 0          | 1         |     1 |
| ret_count             |      13 | 0         | 0        |     0 | 0          | 0          | 0         |     0 |
| indirect_br_count     |      13 | 0         | 0        |     0 | 0          | 0          | 0         |     0 |
| is_entry_function     |      13 | 0.230769  | 0.438529 |     0 | 0          | 0          | 0         |     1 |
| linkage_internal      |      13 | 0         | 0        |     0 | 0          | 0          | 0         |     0 |
| loop_depth            |      13 | 0.192308  | 0.325222 |     0 | 0          | 0          | 0.5       |     1 |
| is_recursive          |      13 | 0.153846  | 0.375534 |     0 | 0          | 0          | 0         |     1 |
| label                 |      13 | 0.615385  | 0.50637  |     0 | 0          | 1          | 1         |     1 |

## Correlation with Label
|                       |      label |
|:----------------------|-----------:|
| label                 |   1        |
| loop_depth            |   0.23355  |
| block_count           |   0.190193 |
| is_recursive          |  -0.10113  |
| inst_count            |  -0.357393 |
| calls_external        |  -0.536745 |
| is_entry_function     |  -0.69282  |
| cyclomatic_complexity | nan        |
| ret_count             | nan        |
| indirect_br_count     | nan        |
| linkage_internal      | nan        |