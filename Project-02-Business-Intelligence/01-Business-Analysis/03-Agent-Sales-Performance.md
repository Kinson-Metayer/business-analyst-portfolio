# Agent Sales Performance Analysis

## Project
Atlantic Shield Insurance — Business Intelligence and Data Analysis

## Business Question
Which agents generate the most issued insurance policies?

## SQL Query

```sql
SELECT
    Agent_ID,
    Agent_Name,
    COUNTIF(Application_Status = 'Policy Issued') AS issued_policies,
    ROUND(
        SUM(IF(Application_Status = 'Policy Issued', Premium_Amount, 0)),
        2
    ) AS total_issued_premium
FROM
    `atlantic-shield-portfolio.insurance_analysis.insurance_applications`
GROUP BY
    Agent_ID,
    Agent_Name
ORDER BY
    issued_policies DESC;
```

## Results

| Rank | Agent | Issued Policies | Total Issued Premium |
|---:|---|---:|---:|
| 1 | Taylor Brown | 38 | $70,327.84 |
| 2 | Casey Wilson | 33 | $55,667.59 |
| 3 | Morgan Davis | 29 | $47,035.17 |
| 4 | Riley Johnson | 29 | $48,673.04 |
| 5 | Cameron Garcia | 27 | $40,011.42 |
| 6 | Jordan Smith | 27 | $42,214.20 |
| 7 | Reese Robinson | 27 | $36,422.62 |
| 8 | Avery Martinez | 26 | $42,745.40 |
| 9 | Drew Anderson | 25 | $29,888.80 |
| 10 | Quinn Thomas | 23 | $34,708.03 |

## Key Findings

- Taylor Brown ranked first with 38 issued policies and $70,327.84 in issued premium.
- Casey Wilson ranked second with 33 issued policies.
- Quinn Thomas had the lowest issued policy count, with 23.
- Morgan Davis and Riley Johnson both issued 29 policies, but Riley generated more premium.
- Agent production varied across the 10 agents.

## Business Interpretation

This analysis provides management with a comparison of agent production based on issued policy volume and associated premium.

Management could use these results to identify high-performing agents, evaluate differences in premium generation, and determine where additional coaching or sales support may be appropriate.

Issued premium represents the premium associated with issued policies; it should not be interpreted as collected revenue.

## Data Source

BigQuery table: `atlantic-shield-portfolio.insurance_analysis.insurance_applications`

Dataset: 500 fictional insurance application records created for this portfolio project.

## Analysis Status

Completed. SQL query executed successfully, and results were reviewed for all 10 agents.
