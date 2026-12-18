
# Week 2 - Day 4: Data Cleaning Log

## Dataset
Superstore.csv

## 1. Missing Value Analysis
- Checked missing values using isnull().sum().
- Found zero missing values across all 21 columns.
- No imputation was required on the original dataset.
- Demonstrated mean, median, mode and forward-fill on a separate sample dataset.

## 2. Duplicate Analysis
- Checked duplicate records using duplicated().sum().
- Found zero duplicate rows.
- No records were removed.

## 3. Outlier Detection and Treatment
- Used the IQR method on Sales, Quantity, Discount and Profit.
- Detected outliers in all four numeric columns.
- Applied IQR capping to limit extreme values.
- Preserved all original transaction rows.
## 3. Outlier Detection and Treatment

Applied the IQR method to four numerical columns.

| Column | Outliers Before | Outliers After |
|---|---:|---:|
| Sales | 1,167 | 0 |
| Quantity | 170 | 0 |
| Discount | 856 | 0 |
| Profit | 1,881 | 0 |

Total outliers detected: 4,074.
Applied IQR capping instead of deleting records.
All 9,994 rows were retained.
## 4. String Standardisation
- Removed leading and trailing whitespace.
- Standardised casing in selected categorical columns.
- Verified unique values in Ship Mode, Segment, Country, Region, Category and Sub-Category.

## 5. Before-and-After Comparison
- Compared row counts, column counts, missing values and duplicate records.
- Saved the comparison as data_quality_comparison.csv.

## 6. Deliverables
- cleaned_dataset.csv
- data_quality_comparison.csv
- cleaning_log.md

## Tools Used
Python, Pandas, NumPy, Jupyter Notebook and VS Code.
