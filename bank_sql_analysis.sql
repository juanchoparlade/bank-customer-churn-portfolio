-- Query 1: Customers by geography
SELECT Geography, COUNT(*) AS customer_count
FROM customers
GROUP BY Geography
ORDER BY customer_count DESC;

-- Query 2: Top 10 most active customers by transaction count,
-- joining customer info with their transaction history
SELECT c.CustomerId, c.Geography, c.Exited, 
       COUNT(t.TransactionId) AS total_transactions,
       SUM(t.Amount) AS net_transaction_amount
FROM customers c
JOIN transactions t ON c.CustomerId = t.CustomerId
GROUP BY c.CustomerId
ORDER BY total_transactions DESC
LIMIT 10;
-- Query 3: Compare average transaction behavior between 
-- churned (Exited = 1) and retained (Exited = 0) customers
SELECT c.Exited,
       COUNT(DISTINCT c.CustomerId) AS num_customers,
       ROUND(AVG(t.txn_count), 2) AS avg_transactions_per_customer,
       ROUND(AVG(t.total_amount), 2) AS avg_net_amount_per_customer
FROM customers c
JOIN (
    SELECT CustomerId, 
           COUNT(*) AS txn_count, 
           SUM(Amount) AS total_amount
    FROM transactions
    GROUP BY CustomerId
) t ON c.CustomerId = t.CustomerId
GROUP BY c.Exited;

-- Query 4: Compare churn rate across customer segments 
-- (Geography, Age, and product count) to identify structural churn drivers
SELECT Geography,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;
-- Query 5: Compare churn rate by number of products held, for Germany specifically
SELECT NumOfProducts,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
WHERE Geography = 'Germany'
GROUP BY NumOfProducts
ORDER BY NumOfProducts;
-- Query 6: Rank customers by balance within each country,
-- to identify each country's highest-value customers
SELECT CustomerId, Geography, Balance, Exited,
       RANK() OVER (PARTITION BY Geography ORDER BY Balance DESC) AS balance_rank_in_country
FROM customers
WHERE Balance > 0
ORDER BY Geography, balance_rank_in_country
LIMIT 15;
-- Query 6b: Top 5 highest-balance customers within each country
SELECT CustomerId, Geography, Balance, Exited, balance_rank_in_country
FROM (
    SELECT CustomerId, Geography, Balance, Exited,
           RANK() OVER (PARTITION BY Geography ORDER BY Balance DESC) AS balance_rank_in_country
    FROM customers
    WHERE Balance > 0
) ranked
WHERE balance_rank_in_country <= 5
ORDER BY Geography, balance_rank_in_country;
-- Query 7: Using a CTE to summarize churn rate by age group
WITH age_groups AS (
    SELECT CustomerId, Exited,
           CASE 
               WHEN Age < 30 THEN 'Under 30'
               WHEN Age BETWEEN 30 AND 45 THEN '30-45'
               WHEN Age BETWEEN 46 AND 60 THEN '46-60'
               ELSE 'Over 60'
           END AS age_group
    FROM customers
)
SELECT age_group,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM age_groups
GROUP BY age_group
ORDER BY age_group;
-- Query 8: Identify high-risk customer segments by combining 
-- age group, geography, and product count into a single risk view
WITH risk_segments AS (
    SELECT CustomerId, Exited, Geography, NumOfProducts,
           CASE 
               WHEN Age < 30 THEN 'Under 30'
               WHEN Age BETWEEN 30 AND 45 THEN '30-45'
               WHEN Age BETWEEN 46 AND 60 THEN '46-60'
               ELSE 'Over 60'
           END AS age_group
    FROM customers
)
SELECT age_group, Geography, NumOfProducts,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM risk_segments
GROUP BY age_group, Geography, NumOfProducts
HAVING COUNT(*) >= 20
ORDER BY churn_rate_pct DESC
LIMIT 10;