-- ============================================================
-- Sales Performance by Country
-- ============================================================
-- Calculates revenue, orders, and units sold by customer country.
-- Transactions without a Customer ID are excluded because they
-- cannot be assigned to dim_customer.
-- ============================================================
SELECT
    d.country,
    SUM(f.revenue) AS revenue,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.quantity) AS units_sold
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY d.country
ORDER BY revenue DESC;

-- ============================================================
-- Country Average Order Value
-- ============================================================
-- Compares average order value across customer countries.
-- ============================================================
SELECT
    d.country,
    SUM(f.revenue) AS revenue,
    COUNT(DISTINCT f.invoice) AS orders,
    ROUND(
        (SUM(f.revenue) / COUNT(DISTINCT f.invoice))::numeric,
        2
    ) AS average_order_value
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    d.country
HAVING COUNT(DISTINCT f.invoice) >= 10
ORDER BY average_order_value DESC;
