# Data Quality Scorecard – Superstore Dataset

**Project:** Cynaris Data Analyst Internship  
**Dataset:** Superstore.csv  
**Assessment Date:** 18 December 2026  
**Records:** 9,994  
**Columns:** 21

## 1. DAMA-DMBOK Data Quality Assessment

| Dimension | Score | Findings |
|---|---:|---|
| Completeness | 100% | No missing values |
| Accuracy | 100%* | No violations of tested business rules |
| Consistency | 100% | No invalid order/ship date sequences |
| Timeliness | Not measurable | No ingestion timestamp available |
| Uniqueness | 100% | No duplicate rows |
| Validity | 100%* | Postal-code formatting corrected; tested rules passed |

*Scores reflect the implemented checks, not independent verification of real-world accuracy or every possible validity rule.*

## 2. Great Expectations Results

Eight automated expectations were implemented.

| Validation | Passed | Failed |
|---|---:|---:|
| Original dataset | 8 | 0 |
| Corrupted dataset | 5 | 3 |

Three intentional errors were injected and detected:
- Missing Customer ID
- Negative Sales value
- Invalid Ship Mode

**Result:** All three injected errors were successfully detected.

## 3. Data Quality Issue Identified

**Postal-code formatting issue**

- Initial records failing the five-digit format check: 449
- Root cause: Leading zeros were lost when postal codes were stored as numeric values.
- Correction: Converted postal codes into five-character text strings using zero-padding.
- Records failing the format check after correction: 0

## 4. PII Classification

| Column | Classification | Protection |
|---|---|---|
| Customer Name | Confidential | Tokenisation |
| Customer ID | Confidential | Tokenisation |
| Postal Code | Confidential | Masking/generalisation |
| City | Internal | Aggregation |
| State | Internal | Aggregation |
| Order ID | Internal | Access restriction |

## 5. Improvement Recommendations

1. Introduce automated Great Expectations validation into the data pipeline.
2. Reject or quarantine records that fail critical quality checks.
3. Preserve postal codes as text to prevent loss of leading zeros.
4. Tokenise customer identifiers before sharing data with BI consumers.
5. Add ingestion timestamps to monitor freshness and timeliness SLAs.
6. Establish data contract change approval between producers and consumers.
7. Schedule regular data quality reviews and monitor validation failures.

## 6. Data Governance Agreement

- **Producer:** Data Engineering
- **Consumer:** BI Dashboard Team
- **Contract:** superstore-sales-v1
- **Proposed freshness SLA:** 99.5% within 2 hours
- **PII protection:** Required

## 7. Final Conclusion

The Superstore dataset passed all eight implemented Great Expectations checks before error injection. The regression test successfully detected all three intentional errors. The postal-code formatting issue was corrected and verified.

The assessment demonstrates practical implementation of data quality dimensions, automated validation, data contracts, and PII classification. Timeliness requires additional ingestion metadata before it can be assessed.