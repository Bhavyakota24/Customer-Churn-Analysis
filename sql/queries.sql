-- Query 1: Overall Churn Rate
SELECT 
    ChurnLabel,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers), 2) AS percentage
FROM customers
GROUP BY ChurnLabel;

-- Query 2: Churn by Contract Type
SELECT 
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Query 3: Churn by Internet Service Type
SELECT 
    InternetType,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY InternetType
ORDER BY churn_rate_pct DESC;

-- Query 4: Churn by Payment Method
SELECT 
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN ChurnLabel = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Query 5: Top Churn Reasons
SELECT 
    ChurnReason,
    COUNT(*) AS customer_count
FROM customers
WHERE ChurnLabel = 'Yes'
GROUP BY ChurnReason
ORDER BY customer_count DESC
LIMIT 10;