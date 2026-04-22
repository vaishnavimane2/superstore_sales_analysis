CREATE OR REPLACE VIEW vw_daily_sales AS
SELECT
    order_date,
    ROUND(SUM(sales), 2) AS daily_sales
FROM orders
GROUP BY order_date
ORDER BY order_date;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    order_year,
    order_month,
    order_month_name,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM orders
GROUP BY order_year, order_month, order_month_name
ORDER BY order_year, order_month;

CREATE OR REPLACE VIEW vw_region_sales AS
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

CREATE OR REPLACE VIEW vw_category_sales AS
SELECT
    category,
    ROUND(SUM(sales), 2) AS category_sales
FROM orders
GROUP BY category
ORDER BY category_sales DESC;

CREATE OR REPLACE VIEW vw_sub_category_sales AS
SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS sub_category_sales
FROM orders
GROUP BY sub_category
ORDER BY sub_category_sales DESC;

CREATE OR REPLACE VIEW vw_segment_sales AS
SELECT
    segment,
    ROUND(SUM(sales), 2) AS segment_sales
FROM orders
GROUP BY segment
ORDER BY segment_sales DESC;

CREATE OR REPLACE VIEW vw_top_customers AS
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC;

CREATE OR REPLACE VIEW vw_last_7_days_sales AS
SELECT
    order_date,
    ROUND(SUM(sales), 2) AS daily_sales
FROM orders
WHERE order_date >= (
    SELECT MAX(order_date) - INTERVAL 7 DAY FROM orders
)
GROUP BY order_date
ORDER BY order_date;
