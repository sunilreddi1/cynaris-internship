# Week 2 – Day 6: Data Quality and Governance

## 1. Learning Objectives
- Apply the six DAMA-DMBOK data quality dimensions.
- Implement automated data validation using Great Expectations.
- Detect data quality regressions.
- Draft a YAML data contract.
- Identify and classify PII columns.
- Recommend data masking and tokenisation strategies.

## 2. Dataset Information
- Dataset: Superstore.csv
- Records: 9,994
- Columns: 21
- Missing values: 0
- Duplicate rows: 0

## 3. DAMA-DMBOK Assessment

| Dimension | Result |
|---|---:|
| Completeness | 100% |
| Accuracy | 100%* |
| Consistency | 100% |
| Timeliness | Not measurable |
| Uniqueness | 100% |
| Validity | 100%* |

*Based on implemented checks only.*

## 4. Great Expectations Implementation

Installed Great Expectations version 1.25.0.

Created eight expectations:
1. Order ID not null.
2. Customer ID not null.
3. Product ID not null.
4. Row ID unique.
5. Sales greater than or equal to zero.
6. Quantity greater than or equal to one.
7. Discount between zero and one.
8. Ship Mode belongs to approved values.

Original dataset: 8/8 passed.

## 5. Regression Testing

Injected three intentional errors:
- Missing Customer ID.
- Negative Sales.
- Invalid Ship Mode.

Validation result:
- Passed: 5
- Failed: 3
- All three injected errors detected.

Generated JSON and HTML validation reports.

## 6. Data Contract

Created `data_contract_sales.yaml`.

- Producer: Data Engineering
- Consumer: BI Dashboard Team
- Contract ID: superstore-sales-v1
- Defined schema, quality rules, freshness SLA, and security requirements.

YAML syntax validation completed successfully.

## 7. PII Classification

Classified six columns:
- Customer Name
- Customer ID
- City
- State
- Postal Code
- Order ID

Recommended tokenisation, masking, aggregation, and access restrictions.

## 8. Data Quality Issue and Resolution

Identified 449 postal codes failing the five-digit format check due to missing leading zeros.

Converted postal codes into five-character text values.

After correction: 0 invalid postal codes.

## 9. Deliverables

- `data_quality_analysis.ipynb`
- `outputs/great_expectations_validation.html`
- `outputs/great_expectations_validation.json`
- `outputs/data_quality_scorecard.csv`
- `outputs/pii_classification_report.csv`
- `data_contract_sales.yaml`
- `reports/data_quality_scorecard.md`
- `work_log.md`

## 10. Conclusion

Successfully completed the Day 6 data quality and governance exercises. Gained practical experience in DAMA-DMBOK dimensions, Great Expectations validation, regression testing, YAML data contracts, and PII classification.