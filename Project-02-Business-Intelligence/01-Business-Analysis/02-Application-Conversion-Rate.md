# Application Conversion Rate Analysis

## Project
Atlantic Shield Insurance — Business Intelligence and Data Analysis

## Business Question
What percentage of submitted applications become issued insurance policies?

## SQL Query

```sql
SELECT
    COUNT(*) AS total_applications,
    COUNTIF(Application_Status = 'Policy Issued') AS issued_policies,
    ROUND(
        SAFE_DIVIDE(
            COUNTIF(Application_Status = 'Policy Issued'),
            COUNT(*)
        ) * 100,
        2
    ) AS conversion_rate_percent
FROM
    `atlantic-shield-portfolio.insurance_analysis.insurance_applications`;
```

## Results

| Metric | Result |
|---|---:|
| Total Applications | 500 |
| Issued Policies | 284 |
| Conversion Rate | 56.8% |

## Key Findings

- 500 applications were submitted during 2026.
- 284 applications resulted in issued policies.
- The overall application conversion rate was 56.8%.
- The remaining 216 applications did not have an issued policy at the time represented in the dataset.

## Business Interpretation

The analysis indicates that approximately 56.8% of submitted applications resulted in issued insurance policies.

Management can use this metric to monitor sales conversion performance and investigate opportunities to improve application completion and policy issuance.

Further analysis of declined, withdrawn, and pending applications can help identify the primary reasons applications do not convert.

## Data Source

BigQuery table: `atlantic-shield-portfolio.insurance_analysis.insurance_applications`

Dataset: 500 fictional insurance application records created for this portfolio project.

## Analysis Status

Completed. SQL query executed successfully, and the conversion rate was verified against the dataset.
