-- ============================================================
-- Customer Purchase Frequency
-- ============================================================
-- Identifies customers with the highest number of orders.
-- ============================================================
SELECT
    f.customer_id,
    d.country,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.revenue) AS revenue,
    SUM(f.revenue) / COUNT(DISTINCT f.invoice) AS average_order_value
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    f.customer_id,
    d.country
ORDER BY orders DESC
LIMIT 10;

-- ============================================================
-- Customer Average Order Value
-- ============================================================
-- Calculates revenue, orders, and average order value
-- for each customer.
-- ============================================================
SELECT
    f.customer_id,
    d.country,
    SUM(f.revenue) AS revenue,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.revenue) / COUNT(DISTINCT f.invoice) AS average_order_value
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    f.customer_id,
    d.country
HAVING COUNT(DISTINCT f.invoice) > 0
ORDER BY average_order_value DESC
LIMIT 10;

-- ============================================================
-- Customer Recency
-- ============================================================
-- Identifies the most recent purchase date for each customer.
-- ============================================================
SELECT
    f.customer_id,
    d.country,
    MAX(f.invoice_date) AS last_purchase_date,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.revenue) AS revenue
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    f.customer_id,
    d.country
ORDER BY last_purchase_date DESC;

-- ============================================================
-- Customer Purchase Frequency Distribution
-- ============================================================
-- Counts customers by the number of distinct orders they made.
-- ============================================================
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS orders
    FROM fact_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT
    orders,
    COUNT(*) AS customer_count
FROM customer_orders
GROUP BY orders
ORDER BY orders;

-- ============================================================
-- Repeat Customer Rate
-- ============================================================
-- Calculates the number and percentage of customers
-- who made more than one order.
-- ============================================================
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS orders
    FROM fact_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE orders > 1) AS repeat_customers,
    COUNT(*) FILTER (WHERE orders = 1) AS one_time_customers,
    ROUND(
        (
            COUNT(*) FILTER (WHERE orders > 1)::NUMERIC
            / COUNT(*) * 100
        ),
        2
    ) AS repeat_customer_percentage
FROM customer_orders;

-- ============================================================
-- Customer Revenue Concentration
-- ============================================================
-- Measures the contribution of the top 10 customers
-- to total customer-attributed revenue.
-- ============================================================
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(revenue) AS revenue
    FROM fact_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT
        customer_id,
        revenue,
        ROW_NUMBER() OVER (ORDER BY revenue DESC) AS revenue_rank
    FROM customer_revenue
),
revenue_totals AS (
    SELECT
        SUM(revenue) AS total_customer_revenue,
        SUM(revenue) FILTER (WHERE revenue_rank <= 10) AS top_10_revenue
    FROM ranked_customers
)
SELECT
    total_customer_revenue,
    top_10_revenue,
    ROUND(
        ((top_10_revenue / total_customer_revenue) * 100)::numeric,
        2
    ) AS top_10_revenue_percentage
FROM revenue_totals;

-- ============================================================
-- Top Customers by Revenue
-- ============================================================
-- Identifies the highest-value customers based on
-- total revenue generated.
-- ============================================================
SELECT
    f.customer_id,
    d.country,
    SUM(f.revenue) AS revenue,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.quantity) AS units_sold
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    f.customer_id,
    d.country
ORDER BY revenue DESC
LIMIT 10;

-- ============================================================
-- Top Customers by Average Order Value
-- ============================================================
-- Identifies customers with the highest average revenue
-- per order.
-- ============================================================
SELECT
    f.customer_id,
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
    f.customer_id,
    d.country
HAVING COUNT(DISTINCT f.invoice) >= 2
ORDER BY average_order_value DESC
LIMIT 10;

-- ============================================================
-- Customer Lifetime Value
-- ============================================================
-- Calculates historical customer value using total revenue
-- generated across the customer's observed purchase history.
-- ============================================================
SELECT
    f.customer_id,
    d.country,
    MIN(f.invoice_date) AS first_purchase_date,
    MAX(f.invoice_date) AS last_purchase_date,
    COUNT(DISTINCT f.invoice) AS orders,
    SUM(f.quantity) AS units_sold,
    SUM(f.revenue) AS lifetime_revenue
FROM fact_sales f
INNER JOIN dim_customer d
    ON f.customer_id = d.customer_id
GROUP BY
    f.customer_id,
    d.country
ORDER BY lifetime_revenue DESC
LIMIT 10;

-- ============================================================
-- Customer Revenue Segmentation
-- ============================================================
-- Groups customers into revenue bands based on
-- their total historical revenue.
-- ============================================================
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(revenue) AS lifetime_revenue
    FROM fact_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN lifetime_revenue < 100 THEN 'Under £100'
        WHEN lifetime_revenue < 500 THEN '£100–£499'
        WHEN lifetime_revenue < 1000 THEN '£500–£999'
        WHEN lifetime_revenue < 5000 THEN '£1,000–£4,999'
        WHEN lifetime_revenue < 10000 THEN '£5,000–£9,999'
        ELSE '£10,000+'
    END AS revenue_band,
    COUNT(*) AS customer_count,
    SUM(lifetime_revenue) AS revenue
FROM customer_revenue
GROUP BY
    CASE
        WHEN lifetime_revenue < 100 THEN 'Under £100'
        WHEN lifetime_revenue < 500 THEN '£100–£499'
        WHEN lifetime_revenue < 1000 THEN '£500–£999'
        WHEN lifetime_revenue < 5000 THEN '£1,000–£4,999'
        WHEN lifetime_revenue < 10000 THEN '£5,000–£9,999'
        ELSE '£10,000+'
    END
ORDER BY
    MIN(lifetime_revenue);
