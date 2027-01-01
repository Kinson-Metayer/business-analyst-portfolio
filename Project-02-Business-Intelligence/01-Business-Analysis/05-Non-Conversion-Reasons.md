# Non-Conversion Reasons Analysis

## 1. Business Question

Why are insurance applications not converting into issued policies, and what are the most common reasons?

## 2. Business Objective

Identify and measure the most common reasons associated with declined and withdrawn applications. Use the findings to identify opportunities to improve the application process and reduce preventable non-conversions.

## 3. Data and Methodology

- **Source:** `insurance_applications` BigQuery table.
- **Records analyzed:** 171 applications with a recorded non-conversion reason.
- **Application statuses:** Declined and Withdrawn.
- **Grouping:** Non-conversion reason.
- **Calculation:** Percentage of applications within the 171 reason-coded records.
- **Exclusions:** Pending applications and records without a recorded non-conversion reason.

## 4. Results

| Non-Conversion Reason | Total Applications | Percentage |
|---|---:|---:|
| Insufficient Information | 34 | 19.88% |
| Eligibility Criteria Not Met | 34 | 19.88% |
| Coverage Not Available | 27 | 15.79% |
| Risk Assessment | 22 | 12.87% |
| Customer Declined | 17 | 9.94% |
| Unable to Contact | 14 | 8.19% |
| No Longer Interested | 13 | 7.60% |
| Selected Another Provider | 10 | 5.85% |
| **Total** | **171** | **100%** |

## 5. Key Business Findings

1. Insufficient Information and Eligibility Criteria Not Met were tied as the leading reasons, each accounting for 19.88%.
2. Together, these two categories represented 39.76% of applications with recorded reasons.
3. Coverage Not Available represented 15.79%.
4. Risk Assessment accounted for 12.87%.
5. Customer Declined, Unable to Contact, No Longer Interested, and Selected Another Provider represented the remaining recorded reasons.

## 6. Business Interpretation

The results indicate that application information, eligibility requirements, and coverage availability are important areas to investigate.

The high percentage associated with insufficient information suggests an opportunity to examine application instructions and information collection practices.

The eligibility and coverage findings may indicate that earlier screening and clearer communication about available products could help customers understand their options.

## 7. Recommendations

- Review application instructions to identify common information gaps.
- Evaluate opportunities to check eligibility earlier in the application process.
- Improve communication about available insurance coverage.
- Review follow-up procedures for customers who cannot be reached.
- Monitor non-conversion reasons over time to identify changing trends.

## 8. Limitations

- The analysis includes only declined and withdrawn applications with recorded reasons.
- The percentages are based on 171 records, not the entire 500-application dataset.
- Pending applications were excluded.
- Applications without a recorded reason were excluded.
- The analysis identifies patterns but does not establish the underlying causes of non-conversion.

## 9. SQL Skills Demonstrated

- `SELECT`
- `COUNT`
- `WHERE`
- `GROUP BY`
- `ORDER BY`
- `ROUND`
- `SUM() OVER()`
- Window functions
- Percentage calculations

## 10. Conclusion

The analysis identified insufficient information and eligibility criteria not met as the two most common recorded reasons for non-conversion, each representing 19.88% of the analyzed applications.

These findings provide management with opportunities to investigate application information requirements, eligibility screening, coverage availability, and customer follow-up processes.
