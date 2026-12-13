# Bank Customer Churn — SQL Analysis

## Overview
Analysis of a 10,000-customer bank dataset (customers + transaction history) 
to identify churn drivers, using SQL joins, subqueries, window functions, and CTEs.

## Data Dictionary
- `CustomerId`: A unique identifier for each customer.
- `Surname`: The customer's last name.
- `CreditScore`: A numerical value representing the customer's credit score.
- `Geography`: The country where the customer resides: France, Spain, or Germany.
- `Gender`: The customer's gender: Male or Female.
- `Age`: The customer's age.
- `Tenure`: The number of years the customer has been with the bank.
- `Balance`: The customer's account balance.
- `NumOfProducts`: The number of bank products the customer uses, such as a savings account or credit card.
- `HasCrCard`: Whether the customer has a credit card (`1` = yes, `0` = no).
- `IsActiveMember`: Whether the customer is an active member (`1` = yes, `0` = no).
- `EstimatedSalary`: The estimated salary of the customer.
- `Exited`: Whether the customer has churned (`1` = yes, `0` = no).

### Transactions
- `TransactionId`: A unique identifier for each transaction.
- `CustomerId`: Links to `CustomerId` in `Bank_Churn.csv` and is the join key for customer transactions.
- `TransactionDate`: The date when the transaction occurred.
- `TransactionType`: The transaction category: Deposit, POS Purchase, Bill Payment, Withdrawal, or Transfer.
- `Amount`: The monetary transaction value; negative amounts indicate funds leaving the account.

## Key Findings
1. **Germany churns at ~32%** — roughly double France and Spain (~16%)
2. **Product count is the strongest churn driver**: customers with 1 product churn
   at 27.71%; 2 products at 7.58%, 3 products at 82.71%, and 4 products at 100%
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