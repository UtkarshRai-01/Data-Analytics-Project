-- ============================================================
-- Retail Data Analytics
-- Phase 5: SQL Analytical Model
-- ============================================================

-- NOTE:
-- Staging tables are loaded by
-- 03_sql_analytical_model.ipynb using pandas.to_sql().
--
-- This SQL script starts AFTER:
--   stg_transactions
--   stg_customers
-- have been loaded into PostgreSQL.


-- ============================================================
-- Clean up previous analytical tables
-- ============================================================

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_customer;


-- ============================================================
-- Dimension table: one row per customer
-- Country = most frequently observed country
-- ============================================================

CREATE TABLE dim_customer AS

WITH customer_country_counts AS (

    SELECT
        "Customer ID"::BIGINT AS customer_id,
        "Country" AS country,
        COUNT(*) AS transaction_count

    FROM stg_customers

    WHERE "Customer ID" IS NOT NULL

    GROUP BY
        "Customer ID",
        "Country"
),

ranked_countries AS (

    SELECT
        customer_id,
        country,
        transaction_count,

        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY
                transaction_count DESC,
                country
        ) AS country_rank

    FROM customer_country_counts
)

SELECT
    customer_id,
    country

FROM ranked_countries

WHERE country_rank = 1;


-- CustomerID uniquely identifies each customer
ALTER TABLE dim_customer
ADD PRIMARY KEY (customer_id);


-- ============================================================
-- Fact table: one row per cleaned transaction line
-- ============================================================

CREATE TABLE fact_sales AS

SELECT
    t."Invoice" AS invoice,
    t."StockCode" AS stock_code,
    t."Description" AS description,
    t."Quantity" AS quantity,
    t."InvoiceDate" AS invoice_date,
    t."Price" AS unit_price,
    t."Customer ID"::BIGINT AS customer_id,
    t."Country" AS country,

    -- Derived revenue
    t."Quantity" * t."Price" AS revenue

FROM stg_transactions AS t;


-- ============================================================
-- Foreign key: fact_sales → dim_customer
-- ============================================================

ALTER TABLE fact_sales
ADD CONSTRAINT fk_fact_sales_customer
FOREIGN KEY (customer_id)
REFERENCES dim_customer(customer_id);

-- ============================================================
-- Analytical Indexes
-- ============================================================
-- Improves performance for common customer, date, and product queries.
-- ============================================================
CREATE INDEX idx_fact_sales_customer_id
ON fact_sales(customer_id);

CREATE INDEX idx_fact_sales_invoice_date
ON fact_sales(invoice_date);

CREATE INDEX idx_fact_sales_stock_code
ON fact_sales(stock_code);