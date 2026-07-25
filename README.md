# bank-customer-churn-portfolio
End-to-end data analyst portfolio project analyzing bank customer churn — SQL analysis, Power BI dashboard, Python EDA, and a predictive model, using a 10,000-customer banking dataset.

# Bank Customer Churn — Data Analyst Portfolio

End-to-end analysis of customer churn at a bank, using a 10,000-customer 
dataset, approached through four different tools to demonstrate a full 
analyst skillset: SQL, Power BI, Python, and predictive modeling.

## The Story
Across every method used, the same pattern holds: **churn is driven by 
structural account factors, not transaction behavior.** Customers with 
3-4 products churn at 85-100%, older customers (46-60) churn at over 
50%, and Germany churns at roughly double the rate of France or Spain. 
This was independently confirmed through SQL aggregation, a Python 
correlation analysis, and a Microsoft Copilot cross-check in Excel.

## Project Components

### 1. SQL Analysis (`bank_sql_analysis.sql`)
Joins, subqueries, window functions, and CTEs answering real business 
questions about churn drivers, using a customer table and a linked 
transaction log.

### 2. Power BI Dashboard (`bank_churn_dashboard.pbix`)
Interactive dashboard with a linked data model, DAX measures, and 
country-level filtering, visualizing churn rate by geography and 
product count.

### 3. Python EDA (`bank_eda.ipynb`)
Exploratory analysis using pandas, matplotlib, and seaborn — distribution 
analysis, correlation heatmap, and a demonstration of where linear 
correlation misses a real non-linear churn driver (product count).

### 4. Predictive Model (included in `bank_eda.ipynb`)
Logistic regression predicting churn, with a deliberate comparison 
between a baseline model (81% accuracy, 20% recall on churners) and a 
class-weighted model (72% accuracy, 71% recall) — chosen for the 
business reason that catching at-risk customers matters more than 
raw accuracy.

## Data
`Bank_Churn.csv` — 10,000-customer base table (Maven Analytics, public dataset)
`Bank_Transactions.csv` — synthetic linked transaction log for SQL join practice

## Tools
SQL (SQLite), Power BI, Python (pandas, scikit-learn, seaborn), 
Microsoft Copilot in Excel
