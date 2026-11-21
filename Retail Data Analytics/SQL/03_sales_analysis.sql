-- ============================================================
-- Overall Sales KPIs
-- ============================================================
-- Calculates the core sales metrics from fact_sales.
--
-- Revenue      = total sales revenue
-- Orders       = unique invoices
-- Units Sold   = total quantity sold
-- AOV          = Revenue / Orders
-- ============================================================

SELECT
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value

FROM fact_sales;

-- ============================================================
-- Monthly Sales Performance
-- ============================================================
-- Calculates monthly revenue, order volume, and average
-- order value.
-- ============================================================

SELECT
    DATE_TRUNC('month', invoice_date) AS year_month,
    SUM(revenue) AS revenue,
    COUNT(DISTINCT invoice) AS orders,
    SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
FROM fact_sales
GROUP BY DATE_TRUNC('month', invoice_date)
ORDER BY year_month;

-- ============================================================
-- Yearly Sales Performance
-- ============================================================
-- Calculates annual revenue, order volume, and
-- average order value.
-- ============================================================
SELECT
    EXTRACT(YEAR FROM invoice_date)::INT AS year,
    SUM(revenue) AS revenue,
    COUNT(DISTINCT invoice) AS orders,
    SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
FROM fact_sales
GROUP BY EXTRACT(YEAR FROM invoice_date)
ORDER BY year;

-- ============================================================
-- Top Revenue Months
-- ============================================================
-- Identifies the highest-revenue months.
-- ============================================================
SELECT
    DATE_TRUNC('month', invoice_date) AS year_month,
    SUM(revenue) AS revenue,
    COUNT(DISTINCT invoice) AS orders,
    SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
FROM fact_sales
GROUP BY DATE_TRUNC('month', invoice_date)
ORDER BY revenue DESC
LIMIT 10;

-- ============================================================
-- Monthly Revenue Year-over-Year Comparison
-- ============================================================
-- Compares revenue for the same month across years.
-- ============================================================
WITH monthly_revenue AS (
    SELECT
        EXTRACT(YEAR FROM invoice_date)::INT AS year,
        EXTRACT(MONTH FROM invoice_date)::INT AS month,
        SUM(revenue) AS revenue
    FROM fact_sales
    GROUP BY
        EXTRACT(YEAR FROM invoice_date),
        EXTRACT(MONTH FROM invoice_date)
)
SELECT
    month,
    MAX(revenue) FILTER (WHERE year = 2009) AS revenue_2009,
    MAX(revenue) FILTER (WHERE year = 2010) AS revenue_2010,
    MAX(revenue) FILTER (WHERE year = 2011) AS revenue_2011,
    ROUND(
        (
            (
                MAX(revenue) FILTER (WHERE year = 2011) -
                MAX(revenue) FILTER (WHERE year = 2010)
            )
            / MAX(revenue) FILTER (WHERE year = 2010)
            * 100
        )::NUMERIC,
        2
    ) AS revenue_change_percentage
FROM monthly_revenue
GROUP BY month
ORDER BY month;

-- ============================================================
-- Highest Average Order Value Months
-- ============================================================
-- Identifies the months with the highest average order value.
-- ============================================================
WITH monthly_performance AS (
    SELECT
        DATE_TRUNC('month', invoice_date) AS year_month,
        SUM(revenue) AS revenue,
        COUNT(DISTINCT invoice) AS orders,
        SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
    FROM fact_sales
    GROUP BY DATE_TRUNC('month', invoice_date)
)
SELECT
    year_month,
    revenue,
    orders,
    average_order_value
FROM monthly_performance
ORDER BY average_order_value DESC
LIMIT 10;

-- ============================================================
-- Lowest Average Order Value Months
-- ============================================================
-- Identifies the months with the lowest average order value.
-- ============================================================
WITH monthly_performance AS (
    SELECT
        DATE_TRUNC('month', invoice_date) AS year_month,
        SUM(revenue) AS revenue,
        COUNT(DISTINCT invoice) AS orders,
        SUM(revenue) / COUNT(DISTINCT invoice) AS average_order_value
    FROM fact_sales
    GROUP BY DATE_TRUNC('month', invoice_date)
)
SELECT
    year_month,
    revenue,
    orders,
    average_order_value
FROM monthly_performance
ORDER BY average_order_value ASC
LIMIT 10;
