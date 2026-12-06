-- PIZZA SALES ANALYSIS
-- Database: PostgreSQL
-- Client: pgAdmin 4
-- Table: pizza_sales
--
-- Expected columns:
-- order_id, order_date, pizza_name, pizza_category,
-- pizza_size, quantity, total_price

-- A. KEY PERFORMANCE INDICATORS (KPIs)

-- 1. Total Revenue
SELECT
    ROUND(SUM(total_price)::numeric, 2) AS total_revenue
FROM pizza_sales;

-- 2. Average Order Value
SELECT
    ROUND(
        SUM(total_price)::numeric / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM pizza_sales;

-- 3. Total Pizzas Sold
SELECT
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

-- 4. Total Orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

-- 5. Average Pizzas Per Order
SELECT
    ROUND(
        SUM(quantity)::numeric / COUNT(DISTINCT order_id),
        2
    ) AS average_pizzas_per_order
FROM pizza_sales;


-- B. DAILY TREND FOR TOTAL ORDERS
-- EXTRACT(ISODOW) provides a stable weekday number:
-- Monday = 1 ... Sunday = 7.

SELECT
    TRIM(TO_CHAR(order_date, 'Day')) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY
    EXTRACT(ISODOW FROM order_date),
    TRIM(TO_CHAR(order_date, 'Day'))
ORDER BY
    EXTRACT(ISODOW FROM order_date);


-- C. MONTHLY TREND FOR ORDERS
-- Group and sort by month number to keep calendar order.

SELECT
    TO_CHAR(order_date, 'FMMonth') AS month_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY
    EXTRACT(MONTH FROM order_date),
    TO_CHAR(order_date, 'FMMonth')
ORDER BY
    EXTRACT(MONTH FROM order_date);


-- D. PERCENTAGE OF SALES BY PIZZA CATEGORY

SELECT
    pizza_category,
    ROUND(SUM(total_price)::numeric, 2) AS total_revenue,
    ROUND(
        SUM(total_price)::numeric * 100
        / NULLIF((SELECT SUM(total_price) FROM pizza_sales), 0),
        2
    ) AS percentage_of_sales
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_revenue DESC;


-- E. PERCENTAGE OF SALES BY PIZZA SIZE

SELECT
    pizza_size,
    ROUND(SUM(total_price)::numeric, 2) AS total_revenue,
    ROUND(
        SUM(total_price)::numeric * 100
        / NULLIF((SELECT SUM(total_price) FROM pizza_sales), 0),
        2
    ) AS percentage_of_sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size;


-- F. TOTAL PIZZAS SOLD BY CATEGORY IN FEBRUARY

SELECT
    pizza_category,
    SUM(quantity) AS total_quantity_sold
FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) = 2
GROUP BY pizza_category
ORDER BY total_quantity_sold DESC;


-- G. TOP 5 PIZZAS BY REVENUE

SELECT
    pizza_name,
    ROUND(SUM(total_price)::numeric, 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;


-- H. BOTTOM 5 PIZZAS BY REVENUE

SELECT
    pizza_name,
    ROUND(SUM(total_price)::numeric, 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;


-- I. TOP 5 PIZZAS BY QUANTITY SOLD

SELECT
    pizza_name,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold DESC
LIMIT 5;


-- J. BOTTOM 5 PIZZAS BY QUANTITY SOLD

SELECT
    pizza_name,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold ASC
LIMIT 5;


-- K. TOP 5 PIZZAS BY NUMBER OF ORDERS

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;


-- L. BOTTOM 5 PIZZAS BY NUMBER OF ORDERS

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;


-- M. BOTTOM 5 PIZZAS BY NUMBER OF ORDERS
-- FILTERED TO THE CLASSIC CATEGORY

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
WHERE pizza_category = 'Classic'
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;
