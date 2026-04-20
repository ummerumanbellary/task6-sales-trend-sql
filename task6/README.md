Task 6: Sales Trend Analysis Using Aggregations
📌 Overview
This project performs monthly sales trend analysis on an online sales dataset using PostgreSQL. The goal is to analyze revenue patterns and order volume over time using SQL aggregation techniques.

🎯 Objective

Analyze monthly revenue and order volume
Identify top-performing months by sales
Filter and group data across specific time periods


🛠️ Tools Used

Database: PostgreSQL
Interface: pgAdmin / psql terminal
Language: SQL

Project Structure
task6-sales-trend-sql/
│
├── sales_analysis.sql      # All SQL queries (create, insert, analysis)
├── screenshots/
│   ├── monthly_revenue.png      # Query 1 result
│   ├── top3_months.png          # Query 2 result
│   └── filtered_period.png      # Query 3 result
└── README.md

🗄️ Dataset
Table: orders
ColumnTypeDescriptionorder_idSERIALUnique order identifierorder_dateDATEDate the order was placedamountNUMERICRevenue from the orderproduct_idINTProduct identifier

💡 Key Concepts Learned

EXTRACT() — pulls year/month values from a date column
GROUP BY — collapses rows into groups for aggregation
SUM() — calculates total revenue per group
COUNT(DISTINCT) — counts unique orders, avoiding duplicates
ORDER BY + LIMIT — sorts results and retrieves top N records
WHERE with date range — filters data for specific time periods
NULL handling — aggregate functions like SUM and COUNT automatically ignore NULL values; use COALESCE() to replace NULLs when needed

