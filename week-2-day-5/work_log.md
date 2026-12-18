# Week 2 – Day 5: NumPy Analysis

## 1. Learning Objectives
- Understand NumPy arrays (1D, 2D, and 3D).
- Perform vectorised operations.
- Understand axis-based aggregation.
- Apply Boolean masking and fancy indexing.
- Calculate statistical measures using NumPy.
- Compare NumPy performance with Python loops.

## 2. Practical Tasks Completed

### Task 1: NumPy Array Creation
Created:
- 1D array
- 2D array
- 3D array

Verified array shapes and dimensions using `shape` and `ndim`.

### Task 2: Vectorised Operations
Performed:
- Array addition
- Array multiplication
- Sum, mean, maximum, and minimum calculations

### Task 3: Axis-Based Aggregation
Calculated regional sales totals using `np.sum()` with:
- `axis=1`
- `axis=0`

Overall sales total: **18,700**

### Task 4: Boolean Masking and Fancy Indexing
- Filtered sales greater than 500.
- Selected specific records using fancy indexing.
- Applied multiple conditions to filter sales between 500 and 1,000.

Results:
- Sales greater than 500: 1,162 records.
- Sales between 500 and 1,000: 694 records.

### Task 5: Statistical Analysis

| Metric | Result |
|---|---:|
| Mean Sales | 229.8580 |
| Standard Deviation | 623.2139 |
| 25th Percentile | 17.28 |
| Median | 54.49 |
| 75th Percentile | 209.94 |
| Sales-Profit Correlation | 0.4791 |

### Task 6: Performance Benchmark

Compared Python loops and NumPy using 1 million random values.

| Method | Execution Time |
|---|---:|
| Python Loop | 0.065178 seconds |
| NumPy | 0.001221 seconds |

**Result:** NumPy was approximately 53.38 times faster in this benchmark.

## 3. Key Learning: NumPy Broadcasting

Broadcasting allows NumPy to perform operations between arrays of compatible shapes without manually replicating values.

Example:

```python
prices = np.array([100, 200, 300])
tax_rate = 0.18

prices_with_tax = prices * (1 + tax_rate)
print(prices_with_tax)
```

Output:

```text
[118. 236. 354.]
```

## 4. Deliverables
- `numpy_analysis.ipynb`
- `data/Superstore.csv`
- `outputs/performance_benchmark.csv`
- `work_log.md`

## 5. Conclusion

Successfully completed the NumPy practical exercises, statistical analysis, array operations, and performance benchmarking. Gained practical experience in using NumPy for efficient numerical computation and data analysis.