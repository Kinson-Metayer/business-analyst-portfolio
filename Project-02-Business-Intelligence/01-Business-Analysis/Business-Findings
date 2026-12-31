# Monthly Application Volume Analysis

## Project
Atlantic Shield Insurance — Business Intelligence and Data Analysis

## Business Question
How many applications did Atlantic Shield Insurance receive each month in 2026?

## SQL Query

```sql
SELECT
  FORMAT_DATE('%Y-%m', Application_Date) AS application_month,
  COUNT(*) AS total_applications
FROM
  `atlantic-shield-portfolio.insurance_analysis.insurance_applications`
GROUP BY
  application_month
ORDER BY
  application_month;
```

## Results

| Month | Applications |
|---|---:|
| January | 40 |
| February | 43 |
| March | 39 |
| April | 33 |
| May | 39 |
| June | 43 |
| July | 36 |
| August | 39 |
| September | 43 |
| October | 50 |
| November | 38 |
| December | 57 |
| **Total** | **500** |

## Key Findings

- Total applications received: 500.
- Highest application volume: December, with 57 applications.
- Lowest application volume: April, with 33 applications.
- Average monthly application volume: approximately 41.7 applications.
- October and December showed higher application activity than the monthly average.

## Business Interpretation

Application volume varied throughout 2026, with December recording the highest number of applications and April recording the lowest.

Management could use this information to evaluate seasonal demand, plan staffing levels, and identify periods when additional sales or processing capacity may be needed.

## Data Source

BigQuery table: `atlantic-shield-portfolio.insurance_analysis.insurance_applications`

Dataset: 500 fictional insurance application records created for this portfolio project.

## Analysis Status

Completed. SQL query executed successfully, and results verified against the 500-record dataset.
