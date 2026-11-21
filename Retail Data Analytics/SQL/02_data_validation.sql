-- ============================================================
-- 1. Validate stg_customers
-- ============================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT("Customer ID") AS non_null_customer_ids,
    COUNT(DISTINCT "Customer ID") AS unique_customers

FROM stg_customers;


-- ============================================================
-- 2. Identify customers associated with multiple countries
-- ============================================================

SELECT
    "Customer ID" AS customer_id,
    COUNT(DISTINCT "Country") AS country_count

FROM stg_customers

WHERE "Customer ID" IS NOT NULL

GROUP BY "Customer ID"

HAVING COUNT(DISTINCT "Country") > 1

ORDER BY country_count DESC, customer_id;


-- ============================================================
-- 3. Count customers with multiple countries
-- ============================================================

SELECT
    COUNT(*) AS multi_country_customers,
    SUM(country_count) AS country_assignments

FROM (

    SELECT
        "Customer ID",
        COUNT(DISTINCT "Country") AS country_count

    FROM stg_customers

    WHERE "Customer ID" IS NOT NULL

    GROUP BY "Customer ID"

    HAVING COUNT(DISTINCT "Country") > 1

) AS multi_country;


-- ============================================================
-- 4. Example investigation: customer with multiple countries
-- ============================================================

SELECT
    "Customer ID",
    "Country",
    COUNT(*) AS transaction_rows

FROM stg_customers

WHERE "Customer ID" = 12423

GROUP BY
    "Customer ID",
    "Country"

ORDER BY transaction_rows DESC;


-- ============================================================
-- 5. Validate dim_customer grain
-- ============================================================

SELECT
    COUNT(*) AS dimension_rows,
    COUNT(DISTINCT customer_id) AS unique_customers

FROM dim_customer;


-- ============================================================
-- 6. Validate fact_sales row count
-- ============================================================

SELECT
    COUNT(*) AS fact_rows

FROM fact_sales;


-- ============================================================
-- 7. Validate transactions without Customer ID
-- ============================================================

SELECT
    COUNT(*) AS null_customer_ids

FROM fact_sales

WHERE customer_id IS NULL;

-- ============================================================
-- 8. Validate fact_sales → dim_customer relationship
-- ============================================================

SELECT
    COUNT(*) AS unmatched_non_null_customers

FROM fact_sales f

LEFT JOIN dim_customer d
    ON f.customer_id = d.customer_id

WHERE f.customer_id IS NOT NULL
  AND d.customer_id IS NULL;

-- ============================================================
-- 9. Validate fact_sales revenue calculation
-- ============================================================

SELECT
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (
        WHERE revenue = quantity * unit_price
    ) AS correct_revenue_rows,

    COUNT(*) FILTER (
        WHERE revenue <> quantity * unit_price
    ) AS incorrect_revenue_rows

FROM fact_sales;

-- ============================================================
-- 10. Analytical Table Row Counts
-- ============================================================
SELECT
    (SELECT COUNT(*) FROM dim_customer) AS dim_customer_rows,
    (SELECT COUNT(*) FROM fact_sales) AS fact_sales_rows;

-- ============================================================
-- 11. Customer Primary Key Uniqueness
-- ============================================================
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS distinct_customer_ids
FROM dim_customer;

-- ============================================================
-- 12. Foreign Key Integrity
-- ============================================================
SELECT
    COUNT(*) AS orphan_customer_rows
FROM fact_sales f
LEFT JOIN dim_customer d
    ON f.customer_id = d.customer_id
WHERE f.customer_id IS NOT NULL
  AND d.customer_id IS NULL;

-- ============================================================
-- 13. Revenue Calculation Validation
-- ============================================================
SELECT
    COUNT(*) AS invalid_revenue_rows
FROM fact_sales
WHERE revenue IS DISTINCT FROM quantity * unit_price;

-- ============================================================
-- 14. Null Customer IDs
-- ============================================================
SELECT
    COUNT(*) AS null_customer_id_rows
FROM fact_sales
WHERE customer_id IS NULL;