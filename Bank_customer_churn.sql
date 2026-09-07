CREATE DATABASE banking_churn;
USE banking_churn;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/banking_churn_sql.csv'
INTO TABLE banking_churn.bank_customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM banking_churn.bank_customers;

SELECT COUNT(DISTINCT CustomerId) AS unique_customers
FROM banking_churn.bank_customers;

SELECT
    CustomerId,
    COUNT(*) AS row_count
FROM banking_churn.bank_customers
GROUP BY CustomerId
HAVING COUNT(*) > 1
ORDER BY row_count DESC;

CREATE TABLE bank_customers_clean AS
SELECT DISTINCT *
FROM bank_customers;

SELECT COUNT(*) AS total_rows
FROM bank_customers_clean;

DROP TABLE IF EXISTS bank_customers_clean;

CREATE TABLE bank_customers_clean AS
SELECT *
FROM (
    SELECT
        bc.*,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerId
            ORDER BY RowNumber
        ) AS rn
    FROM bank_customers bc
) x
WHERE rn = 1;

SELECT COUNT(*) AS total_rows
FROM bank_customers_clean;

SELECT
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS overall_churn_rate_pct
FROM bank_customers_clean;

SELECT
    Geography,
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM bank_customers_clean
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

SELECT
    IsActiveMember,
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM bank_customers_clean
GROUP BY IsActiveMember
ORDER BY churn_rate_pct DESC;

SELECT
    NumOfProducts,
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM bank_customers_clean
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

SELECT
    CASE
        WHEN Age <= 30 THEN '18-30'
        WHEN Age <= 40 THEN '31-40'
        WHEN Age <= 50 THEN '41-50'
        WHEN Age <= 60 THEN '51-60'
        ELSE '61+'
    END AS age_group,
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM bank_customers_clean
GROUP BY
    CASE
        WHEN Age <= 30 THEN '18-30'
        WHEN Age <= 40 THEN '31-40'
        WHEN Age <= 50 THEN '41-50'
        WHEN Age <= 60 THEN '51-60'
        ELSE '61+'
    END
ORDER BY churn_rate_pct DESC;

SELECT
    CASE
        WHEN Age <= 30 THEN '18-30'
        WHEN Age <= 40 THEN '31-40'
        WHEN Age <= 50 THEN '41-50'
        WHEN Age <= 60 THEN '51-60'
        ELSE '61+'
    END AS age_group,
    IsActiveMember,
    COUNT(CustomerId) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM bank_customers_clean
GROUP BY
    CASE
        WHEN Age <= 30 THEN '18-30'
        WHEN Age <= 40 THEN '31-40'
        WHEN Age <= 50 THEN '41-50'
        WHEN Age <= 60 THEN '51-60'
        ELSE '61+'
    END,
    IsActiveMember
ORDER BY churn_rate_pct DESC;