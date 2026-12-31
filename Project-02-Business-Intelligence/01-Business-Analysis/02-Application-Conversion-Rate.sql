-- Project: Atlantic Shield Insurance
-- Analysis: Application Conversion Rate
-- Business Question: What percentage of applications become issued policies?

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
