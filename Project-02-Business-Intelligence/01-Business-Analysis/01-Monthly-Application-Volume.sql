-- Project: Atlantic Shield Insurance
-- Analysis: Monthly Application Volume
-- Business Question: How many applications were received each month in 2026?

SELECT
    FORMAT_DATE('%Y-%m', Application_Date) AS application_month,
    COUNT(*) AS total_applications
FROM
    `atlantic-shield-portfolio.insurance_analysis.insurance_applications`
GROUP BY
    application_month
ORDER BY
    application_month;
