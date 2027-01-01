# Application Processing Time Analysis

## 1. Business Question

How long does it take Atlantic Shield Insurance to process an insurance application, and does processing time vary by insurance product?

## 2. Business Objective

Measure the average number of calendar days between application submission and the final decision date. Compare processing times across Auto, Home, and Renters insurance products.

## 3. Data and Methodology

- **Source:** `insurance_applications` BigQuery table.
- **Total applications analyzed:** 455.
- **Measurement:** Number of calendar days between `Application_Date` and `Decision_Date`.
- **Grouping:** Product type.
- **Exclusion:** Applications without a decision date were excluded because their processing time could not yet be calculated.

## 4. Results

| Product | Processed Applications | Average Days | Minimum Days | Maximum Days |
|---|---:|---:|---:|---:|
| Renters | 55 | 9.89 | 1 | 18 |
| Auto | 260 | 9.44 | 1 | 18 |
| Home | 140 | 9.16 | 1 | 18 |

## 5. Key Business Findings

1. Renters applications had the longest average processing time at 9.89 days.
2. Auto applications represented the largest volume, with 260 processed applications.
3. Home applications had the shortest average processing time at 9.16 days.
4. All three insurance products had processing times ranging from 1 to 18 calendar days.
5. The difference between the highest and lowest average processing times was 0.73 days.

## 6. Business Interpretation

Processing times were relatively consistent across the three insurance product categories.

Although Renters applications had the highest average processing time, the difference between product categories was relatively small.

Management could investigate whether certain application types, documentation requirements, or operational workflows contribute to longer processing times.

## 7. Recommendations

- Monitor application processing time by product.
- Investigate applications that take significantly longer than the average.
- Identify opportunities to reduce processing delays.
- Establish processing time targets for future performance monitoring.

## 8. Limitations

- Pending applications without a decision date were excluded.
- Processing time represents calendar days, not business days.
- The analysis identifies differences but does not establish the reasons for processing delays.
- No service-level target was provided for comparison.

## 9. SQL Skills Demonstrated

- `SELECT` and `FROM`
- `WHERE`
- `COUNT`
- `AVG`
- `MIN` and `MAX`
- `DATE_DIFF`
- `GROUP BY`
- `ORDER BY`

## 10. Conclusion

The analysis shows that average application processing times were similar across Auto, Home, and Renters insurance products, ranging from 9.16 to 9.89 calendar days. This information can help management monitor operational efficiency and identify opportunities to improve application processing.
