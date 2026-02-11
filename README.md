📊 Myntra Sales Analytics Project (SQL)

📌 Project Overview

This project analyzes Myntra e-commerce sales data using SQL to generate actionable business insights across:

1.Customer Growth & Engagement

2.Sales & Revenue Performance

3.Regional Performance

4.Customer Loyalty & Pareto Analysis

The goal of this project is to simulate real-world business scenarios and answer strategic questions that growth, marketing, finance, CRM, and regional teams would ask.

🛠️ Tech Stack

SQL (SQL Server)

Relational Database (dbo schema)

Window Functions

CTEs (Common Table Expressions)

Aggregations

Joins

Ranking & Analytical Functions

🗂️ Database Schema

The analysis is based on the following tables:

Customers

Orders

Products

Partners

Key Relationships

Customers → Orders (1:M)

Orders → Products (M:1)

Products → Partners (M:1)

🔹 1️⃣ Customer Growth & Engagement Analysis

This section focuses on customer acquisition, retention, engagement, and lifecycle.

Key Business Questions Solved:
📈 Growth Metrics

Total number of customers

Yearly customer acquisition trend

Monthly signup seasonality

Customer distribution by city

Top 5 cities by customer base

🔁 Engagement & Retention

Customers with no orders (Dormant users)

Repeat customers

Customers with 5+ orders (High engagement segment)

Most recent order per customer

Days since last order (Churn indicator)

Customer lifetime (First vs Last order gap)

Monthly Active Users (MAU)

🔹 2️⃣ Sales & Revenue Performance

This section focuses on financial performance and revenue breakdown.

💰 Revenue Analysis

Total Revenue

Revenue by Category

Revenue by Brand/Partner

Top 10 Products by Revenue

Average Order Value (AOV)

Top 10 Customers by Spend

📊 Revenue Distribution

Category-wise Revenue Contribution (% share)

Monthly Revenue (2025)

Cumulative Revenue Trend (Running Total)

City-level Revenue

State-level Revenue

🔹 3️⃣ Advanced Analytics
📌 Pareto Analysis (80/20 Rule)

Identified customers contributing top 20% of total revenue using:

CTEs

Window Functions

RANK()

Running Cumulative Revenue

Percentage Contribution Calculation

This helps identify high-value customers for CRM targeting and loyalty campaigns.

🧠 SQL Concepts Applied

This project demonstrates strong command over:

✅ INNER JOIN / LEFT JOIN

✅ GROUP BY & HAVING

✅ Aggregate Functions (SUM, COUNT, AVG, MIN, MAX)

✅ Window Functions (RANK, SUM OVER)

✅ Running Totals

✅ CTEs

✅ Date Functions (YEAR, MONTH, DATENAME, DATEDIFF)

✅ Subqueries

✅ Business KPI calculations

📊 Business Impact

This analysis can help Myntra teams:

Improve customer retention strategies

Identify high-value customers

Track revenue growth trends

Detect churn risks

Optimize product & category strategy

Focus on high-performing regions

🚀 Project Highlights

Solved 25+ real-world business queries

Applied analytical SQL techniques

Simulated cross-functional stakeholder requirements

Structured business-driven query approach

📌 Key KPIs Calculated

Total Revenue

Monthly Active Users (MAU)

Average Order Value (AOV)

Customer Lifetime (Days)

Revenue Share by Category

Top 20% Revenue-Contributing Customers

📁 How to Use

Import Myntra dataset into SQL Server

Create required tables (Customers, Orders, Products, Partners)

Run the SQL queries provided in the project file

Analyze outputs for insights

🎯 Future Improvements

Add Power BI dashboard

Create customer segmentation using RFM

Add cohort analysis

Implement churn prediction logic

Optimize queries for performance

👩‍💻 Author

Boyapati Pavithra
SQL | Data Analytics | Business Intelligence
