CREATE DATABASE saas_churn_analytics;

USE saas_churn_analytics;

SELECT COUNT(*) AS total_rows
FROM telco_customer_churn;

SELECT *
FROM telco_customer_churn
LIMIT 5;


SHOW COLUMNS FROM telco_customer_churn;


SELECT
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customer_churn;


SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(`Churn Value`) AS churned_customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;


SELECT
    ROUND(SUM(`Monthly Charges`),2) AS monthly_revenue_lost
FROM telco_customer_churn
WHERE `Churn Value` = 1;


SELECT
    ROUND(SUM(`Monthly Charges`),2) AS monthly_revenue_lost
FROM telco_customer_churn
WHERE `Churn Value` = 1;


SELECT
    `Churn Reason`,
    COUNT(*) AS churned_customers
FROM telco_customer_churn
WHERE `Churn Value` = 1
AND `Churn Reason` IS NOT NULL
GROUP BY `Churn Reason`
ORDER BY churned_customers DESC
LIMIT 10;


SELECT
    Contract,
    ROUND(AVG(CLTV),0) AS avg_cltv,
    COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Contract
ORDER BY avg_cltv DESC;


SELECT
    `Payment Method`,
    COUNT(*) AS total_customers,
    SUM(`Churn Value`) AS churned_customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY `Payment Method`
ORDER BY churn_rate_pct DESC;



SELECT
    CASE
        WHEN `Tenure Months` <= 12 THEN '0-12 Months'
        WHEN `Tenure Months` <= 24 THEN '13-24 Months'
        WHEN `Tenure Months` <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(`Churn Value`) AS churned_customers,

    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct

FROM telco_customer_churn

GROUP BY tenure_group

ORDER BY churn_rate_pct DESC;


SELECT
    `Senior Citizen`,
    COUNT(*) AS total_customers,
    SUM(`Churn Value`) AS churned_customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY `Senior Citizen`;


SELECT
    Partner,
    COUNT(*) AS total_customers,
    SUM(`Churn Value`) AS churned_customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY Partner;


SELECT
    Contract,
    ROUND(SUM(`Monthly Charges`),2) AS monthly_revenue
FROM telco_customer_churn
GROUP BY Contract
ORDER BY monthly_revenue DESC;


SELECT
    Contract,
    `Internet Service`,
    ROUND(AVG(CLTV),0) AS avg_cltv,
    COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Contract, `Internet Service`
ORDER BY avg_cltv DESC
LIMIT 10;