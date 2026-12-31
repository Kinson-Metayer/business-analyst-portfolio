-- Project: Atlantic Shield Insurance
-- Analysis: Agent Sales Performance
-- Business Question: Which agents generate the most issued policies?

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
