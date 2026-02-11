/*Business Scenarios**/


--Customer Growth & Engagement
/*
Q1 — Total customers acquired
👉 Growth team wants the current customer base size.

*/

SELECT COUNT(*) AS total_customers
FROM dbo.Customers;


/*
Q2 — Yearly signups
👉 Growth wants to track customer acquisition trend.*/

SELECT YEAR(signup_date) AS signup_year, COUNT(*) AS customers_signed,
cast(COUNT(*)*100/(select count(*) from Customers) as decimal(10,2)) as Pct_of_total
FROM dbo.Customers
GROUP BY YEAR(signup_date)
ORDER BY signup_year;

/*Q3 — Monthly signups
👉 Marketing wants seasonality of new customers.*/

SELECT MONTH(signup_date) AS signup_month, DATENAME(MONTH, signup_date) AS month_name,
       COUNT(*) AS signups
FROM dbo.Customers
GROUP BY MONTH(signup_date), DATENAME(MONTH, signup_date)
ORDER BY signups DESC;

/*
Q4 — Customers by city
👉 Regional team wants geographic spread.
*/

SELECT city, COUNT(*) AS customers
FROM dbo.Customers
GROUP BY city
ORDER BY customers DESC;

/*Q5 — Top 5 cities by customers
👉 Growth team wants to identify top urban markets.*/

SELECT TOP 5 city, COUNT(*) AS customers
FROM dbo.Customers
GROUP BY city
ORDER BY customers DESC;

/*Q6 — Customers with no orders
👉 Ops team wants dormant signups.*/

SELECT c.customer_id, c.customer_name
FROM dbo.Customers c
LEFT JOIN dbo.Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

/*Q7 — Repeat customers
👉 CRM wants loyalty metrics.*/

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS orders_count
FROM dbo.Customers c
JOIN dbo.Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

/*Q8 — Customers with 5+ orders
👉 CRM team wants to target high-engagement users.*/


SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS orders_count
FROM dbo.Customers c
JOIN dbo.Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 5;

/*Q9 — Most recent order per customer
👉 CRM wants to send re-engagement campaigns.*/
WITH last_order AS (
  SELECT o.customer_id, o.order_date,
         RANK() OVER (PARTITION BY o.customer_id ORDER BY o.order_date DESC) AS rnk
  FROM dbo.Orders o
)
SELECT lo.customer_id, c.customer_name, lo.order_date AS last_order_date
FROM last_order lo
JOIN dbo.Customers c ON lo.customer_id = c.customer_id
WHERE rnk = 1;



/*Q10 — Days since last order
👉 Churn prediction feature.*/

SELECT c.customer_id, c.customer_name,
       DATEDIFF(DAY MAX(o.order_date), CAST(GETDATE() AS date)) AS days_since_last_order
FROM dbo.Customers c
LEFT JOIN dbo.Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY days_since_last_order DESC;

/*
Q11 — First vs last order gap
👉 Customer lifecycle analysis.
*/

SELECT c.customer_id, c.customer_name,
       DATEDIFF(day, MIN(o.order_date), MAX(o.order_date)) AS lifetime_days
FROM dbo.Customers c
JOIN dbo.Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

/*
Q12 — Active customers per month (MAU)
👉 Engagement metric for product team.
*/

SELECT YEAR(order_date) AS yr, MONTH(order_date) AS mth,
       COUNT(DISTINCT customer_id) AS mau
FROM dbo.Orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY yr, mth;


-------2) Sales & Revenue Performance

/*Q13 — Total revenue
👉 Finance wants overall sales performance.*/


SELECT SUM(o.quantity * p.price) AS total_revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id;

/*
Q14 — Revenue by category
👉 Category managers want to know winners.
*/

SELECT p.category, SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


/*
Q15 — Revenue by partner (brand)
👉 Partnerships want brand contribution.
*/


SELECT pr.partner_name, SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
JOIN dbo.Partners pr ON p.partner_id = pr.partner_id
GROUP BY pr.partner_name
ORDER BY revenue DESC;


/*Q16 — Top 10 products by revenue
👉 Merchandising wants product winners.
*/

SELECT TOP 10 p.product_name, SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

/*Q17 — Average order value (AOV)
👉 Finance metric.*/

SELECT AVG(order_total) AS avg_order_value
FROM (
  SELECT o.order_id, SUM(o.quantity * p.price) AS order_total
  FROM dbo.Orders o
  JOIN dbo.Products p ON o.product_id = p.product_id
  GROUP BY o.order_id
) t;

/*Q18 — Top 10 customers by spend
👉 CRM loyalty list.*/

SELECT TOP 10 c.customer_name, SUM(o.quantity * p.price) AS total_spent
FROM dbo.Orders o
JOIN dbo.Customers c ON o.customer_id = c.customer_id
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;


/*Q19 — Category share of revenue
👉 Finance wants % contribution.*/
SELECT p.category, SUM(o.quantity * p.price) as Share,
       100.0 * SUM(o.quantity * p.price) /
       (SELECT SUM(o2.quantity * p2.price) FROM dbo.Orders o2 JOIN dbo.Products p2 ON o2.product_id = p2.product_id) AS pct_share
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY p.category;


/*Q20 — Monthly revenue 2025
👉 Finance wants monthly breakdown.*/

SELECT MONTH(order_date) AS month_num, DATENAME(MONTH, order_date) AS month_name,
       SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
WHERE YEAR(order_date) = 2025
GROUP BY MONTH(order_date), DATENAME(MONTH, order_date)
ORDER BY month_num;


/*Q21 — Cumulative revenue trend
👉 Finance wants running sales total.*/

SELECT o.order_date,
       SUM(o.quantity * p.price) AS daily_revenue,
       SUM(SUM(o.quantity * p.price)) OVER (ORDER BY o.order_date) AS cumulative_revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY o.order_date
ORDER BY o.order_date;
-------------with CTE----------------
with cte1 as (SELECT o.order_date,
       SUM(o.quantity * p.price) AS daily_revenue
FROM dbo.Orders o
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY o.order_date
)
select *,  SUM(daily_revenue) OVER (ORDER BY order_date) AS cumulative_revenue
from cte1;

/*Q24 — City-level revenue
👉 Regional managers want top revenue cities.*/

SELECT c.city, SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Customers c ON o.customer_id = c.customer_id
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;

/*Q25 — State-level revenue
👉 Regional managers want top revenue states*/

SELECT c.state, SUM(o.quantity * p.price) AS revenue
FROM dbo.Orders o
JOIN dbo.Customers c ON o.customer_id = c.customer_id
JOIN dbo.Products p ON o.product_id = p.product_id
GROUP BY c.state
ORDER BY revenue DESC;



/*Q26 — Customers contributing top 20% revenue (Pareto)
👉 Finance wants Pareto analysis.*/

WITH cust_rev AS (
  SELECT c.customer_id, c.customer_name, SUM(o.quantity * p.price) AS revenue
  FROM dbo.Orders o
  JOIN dbo.Customers c ON o.customer_id = c.customer_id
  JOIN dbo.Products p ON o.product_id = p.product_id
  GROUP BY c.customer_id, c.customer_name
),
ranked AS (
  SELECT *, RANK() OVER (ORDER BY revenue DESC) AS rnk,
            SUM(revenue) OVER (ORDER BY revenue DESC ROWS UNBOUNDED PRECEDING) AS cum_revenue,
            SUM(revenue) OVER () AS total_revenue
  FROM cust_rev
)
SELECT customer_id, customer_name, revenue,
       100.0 * cum_revenue / NULLIF(total_revenue,0) AS cum_pct
FROM ranked
WHERE cum_revenue <= 0.2 * total_revenue;

WITH cust_rev AS (
  SELECT c.customer_id, c.customer_name, SUM(o.quantity * p.price) AS revenue
  FROM dbo.Orders o
  JOIN dbo.Customers c ON o.customer_id = c.customer_id
  JOIN dbo.Products p ON o.product_id = p.product_id
  GROUP BY c.customer_id, c.customer_name
),
ranked AS (
  SELECT *, RANK() OVER (ORDER BY revenue DESC) AS rnk,
            SUM(revenue) OVER (ORDER BY revenue DESC) AS cum_revenue,
            SUM(revenue) OVER () AS total_revenue
  FROM cust_rev
)
SELECT customer_id, customer_name, revenue,rnk,cum_revenue,total_revenue,
        cum_revenue *100/ NULLIF(total_revenue,0) AS cum_pct
FROM ranked
WHERE cum_revenue <= 0.2 * total_revenue;


WITH cust_rev AS (
    -- revenue per customer
    SELECT c.customer_id, c.customer_name,
           SUM(o.quantity * p.price) AS revenue
    FROM dbo.Orders o
    JOIN dbo.Customers c ON o.customer_id = c.customer_id
    JOIN dbo.Products p ON o.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
),
ranked AS (
    SELECT *,
           RANK() OVER (ORDER BY revenue DESC) AS rnk,
           SUM(revenue) OVER (ORDER BY revenue DESC
                              ROWS UNBOUNDED PRECEDING) AS cum_revenue,
           SUM(revenue) OVER () AS total_revenue
    FROM cust_rev
)
SELECT
    customer_id,
    customer_name,
    revenue,
    cum_revenue,
    CAST(100.0 * cum_revenue / NULLIF(total_revenue, 0) AS DECIMAL(6,2)) AS cum_pct
FROM ranked
-- include rows up to and including the row that causes the cumulative sum to cross 20%
WHERE cum_revenue <= 0.2 * total_revenue
   OR (cum_revenue - revenue) < 0.2 * total_revenue
ORDER BY revenue DESC;
































