-- =========================================
-- PROJECT: SUPERSTORE SQL DATA ANALYSIS
-- =========================================

--1. Window Functions (Ranking Products by Profit)
SELECT
    "category",
    "Product Name",
    "profit",
    RANK() OVER (PARTITION BY "category" ORDER BY "profit" DESC) as profit_rank
FROM "Superstore"
WHERE "Order Date" >= '2017-01-01';

-- INSIGHT:
-- Ranks products by profitability within their respective categories

--2. TOTAL SALES & PROFIT
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM "Superstore";

-- INSIGHT:
-- Provides an overall view of business performance

--3. TOP 10 CUSTOMERS
SELECT
    "Customer Name" AS customer_name,
    SUM(sales) AS total_sales
FROM "Superstore"
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- INSIGHT:
-- Identifies high-value customers driving revenue



--4. SALES BY REGION
SELECT
    region,
    SUM(sales) AS total_sales
FROM "Superstore"
GROUP BY region
ORDER BY total_sales DESC;

-- INSIGHT:
-- Highlights top-performing geographic regions

--5. SALES & PROFIT BY CATEGORY
SELECT
    "category",
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM "Superstore"
GROUP BY "category";

-- INSIGHT:
-- Compares revenue vs profitability across categories



--7. LOSS-MAKING PRODUCTS
SELECT
    "Product Name" AS product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM "Superstore"
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- INSIGHT:
-- Identifies products generating losses despite revenue

--8. MONTHLY SALES TREND
SELECT
    DATE_TRUNC('month', "Order Date") AS month,
    SUM(sales) AS total_sales
FROM "Superstore"
GROUP BY month
ORDER BY month;

-- INSIGHT:
-- Reveals sales trends and seasonality over time

--9. REPEAT CUSTOMERS
SELECT
    "Customer Name" AS customer_name,
    COUNT(*) AS repeat_count
FROM "Superstore"
GROUP BY "Customer Name"
HAVING COUNT(*) > 1;

SELECT
    "Customer Name" AS customer_name,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM "Superstore"
GROUP BY customer_name
HAVING COUNT(DISTINCT "Order ID") > 1
ORDER BY total_orders DESC;

-- INSIGHT:
-- Identifies loyal and repeat customers

--10. CUSTOMER SALES RANK (WINDOW FUNCTION)
SELECT
    "Customer Name" AS customer_name,
    SUM(sales) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM "Superstore"
GROUP BY customer_name;

-- INSIGHT:
-- Ranks customers by contribution to revenue

--11. COMPARISON OF CUSTOMER TRANSACTIONS AGAINST TOTAL SALES PER REGION (CTE AND JOIN)
WITH regional_performance AS (
    SELECT "region", SUM("sales") as total_sales
    FROM "Superstore"
    GROUP BY 1
)
SELECT s."Customer Name", s."sales", rp.total_sales,
       (s."sales" / rp.total_sales) * 100 as percent_of_regional_revenue
FROM "Superstore" s
JOIN regional_performance rp ON s."region" = rp."region";

-- INSIGHT:
-- Ranks customers by contribution to revenue