-- ============================================================
-- Top Products by Revenue
-- ============================================================
-- Identifies the products generating the highest revenue.
-- ============================================================
SELECT
    f.stock_code,
    f.description,
    SUM(f.revenue) AS revenue,
    SUM(f.quantity) AS units_sold,
    COUNT(DISTINCT f.invoice) AS orders
FROM fact_sales f
GROUP BY
    f.stock_code,
    f.description
ORDER BY revenue DESC
LIMIT 10;

-- ============================================================
-- Top Products by Units Sold
-- ============================================================
-- Identifies products with the highest sales volume.
-- ============================================================
SELECT
    f.stock_code,
    f.description,
    SUM(f.quantity) AS units_sold,
    SUM(f.revenue) AS revenue,
    COUNT(DISTINCT f.invoice) AS orders
FROM fact_sales f
GROUP BY
    f.stock_code,
    f.description
ORDER BY units_sold DESC
LIMIT 10;

-- ============================================================
-- Product Average Selling Price — including all Non-Product Items
-- ============================================================
-- Calculates the average revenue generated per unit sold
-- for each product.
-- ============================================================
SELECT
    f.stock_code,
    f.description,
    SUM(f.quantity) AS units_sold,
    SUM(f.revenue) AS revenue,
    ROUND(
        (SUM(f.revenue) / SUM(f.quantity))::numeric,
        2
    ) AS average_unit_price
FROM fact_sales f
GROUP BY
    f.stock_code,
    f.description
HAVING SUM(f.quantity) > 0
ORDER BY average_unit_price DESC
LIMIT 10;

-- ============================================================
-- Product Average Selling Price — Excluding Non-Product Items
-- ============================================================
-- Calculates the average revenue generated per unit sold
-- for genuine product stock codes.
-- Non-product codes such as fees, postage, and adjustments
-- are excluded from the analysis.
-- ============================================================
SELECT
    f.stock_code,
    f.description,
    SUM(f.quantity) AS units_sold,
    SUM(f.revenue) AS revenue,
    ROUND(
        (SUM(f.revenue) / SUM(f.quantity))::numeric,
        2
    ) AS average_unit_price
FROM fact_sales f
WHERE f.stock_code NOT IN (
    'B',
    'AMAZONFEE',
    'ADJUST',
    'ADJUST2',
    'DOT',
    'POST'
)
GROUP BY
    f.stock_code,
    f.description
HAVING SUM(f.quantity) > 0
ORDER BY average_unit_price DESC
LIMIT 10;