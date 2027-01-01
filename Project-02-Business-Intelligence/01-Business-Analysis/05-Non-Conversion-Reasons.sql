SELECT
    Non_Conversion_Reason,
    COUNT(*) AS Total_Applications,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS Percentage_of_Non_Conversions

FROM
    `atlantic-shield-portfolio.insurance_analysis.insurance_applications`

WHERE
    Application_Status IN ('Declined', 'Withdrawn')
    AND Non_Conversion_Reason IS NOT NULL

GROUP BY
    Non_Conversion_Reason

ORDER BY
    Total_Applications DESC;
