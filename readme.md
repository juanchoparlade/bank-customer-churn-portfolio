# Bank Customer Churn — SQL Analysis

## Overview
Analysis of a 10,000-customer bank dataset (customers + transaction history) 
to identify churn drivers, using SQL joins, subqueries, window functions, and CTEs.

## Key Findings
1. **Germany churns at ~32%** — roughly double France and Spain (~16%)
2. **Product count is the strongest churn driver**: customers with 1 product churn 
   at ~43%, but customers with 3+ products churn at 85-100%
3. **Age compounds the risk**: churn peaks at 51% for the 46-60 age group, vs. 
   7.6% for customers under 30
4. **Highest-risk segment**: 46-60 year-olds in Germany with 3 products — 100% churned
5. Transaction *behavior* (frequency, net amount) showed no meaningful difference 
   between churned and retained customers — the churn signal lives in account 
   structure, not day-to-day activity

## Techniques Used
Joins, correlated subqueries, window functions (RANK), CTEs, conditional 
aggregation (CASE + GROUP BY), HAVING filters

## Files
- `bank_sql_analysis.sql` — full query file
- `Bank_Churn.csv`, `Bank_Transactions.csv` — source data