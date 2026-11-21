# SQL Data Model and Analysis

## 1. Overview

PostgreSQL is used to store the staging data and create a small
analytical model for sales and customer analysis.

**Database:** `RCSA_DB`\
**Staging tables:** `stg_transactions`, `stg_customers`\
**Analytical tables:** `dim_customer`, `fact_sales`

The staging tables are loaded by `03_sql_analytical_model.ipynb` using
`pandas.to_sql()`. The database setup script runs after these staging
tables are available.

## 2. Analytical Model

### `dim_customer`

-   One row per identified customer.
-   `customer_id` is the primary key.
-   Contains the assigned customer country.
-   Country is selected as the most frequently observed country for that
    customer.
-   If counts tie, the SQL orders by country to make the selection
    deterministic.

### `fact_sales`

-   Transaction-line grain: one row per cleaned transaction line.
-   Includes invoice, stock code, description, quantity, invoice date,
    unit price, customer ID and country.
-   Calculates `revenue = quantity * unit_price`.
-   `customer_id` references `dim_customer.customer_id` when populated.
-   Customer ID may be null for transactions that cannot be assigned to
    an identified customer.

### Relationship

`dim_customer[customer_id]` 1 → \* `fact_sales[customer_id]`

The documented validation found zero orphan rows among non-null customer
IDs.

## 3. Indexes

The setup script creates indexes on: - `fact_sales(customer_id)` -
`fact_sales(invoice_date)` - `fact_sales(stock_code)`

These support common customer, date and product query patterns.

## 4. SQL Script Inventory

| Script | Purpose |
|---|---|
| `01_database_setup.sql` | Drops previous analytical tables, creates `dim_customer` and `fact_sales`, and adds primary/foreign keys and indexes |
| `02_data_validation.sql` | Checks staging data, multi-country customers, dimension grain, fact row count, null IDs, referential integrity and revenue calculation |
| `03_sales_analysis.sql` | Calculates sales KPIs, monthly/yearly performance, top revenue months, YoY monthly comparisons and high/low AOV months |
| `04_customer_analysis.sql` | Analyses purchase frequency, customer AOV, recency, repeat rate, revenue concentration, top customers, historical customer value and revenue bands |
| `05_geographic_analysis.sql` | Calculates customer-attributed revenue, orders, units and AOV by country |
| `06_product_analysis.sql` | Ranks products by revenue and units and calculates average selling price, with and without selected non-product codes |

## 5. Validation Approach

The validation script includes checks for: - Total and non-null customer
IDs in staging. - Customers associated with multiple countries. -
Dimension row count and distinct customer count. - Fact table row
count. - Null customer IDs in the fact table. - Non-null fact customer
IDs without a matching dimension record. - Revenue calculation
consistency. - Summary row counts for the analytical tables.

The project handover records zero orphan customer rows. The full SQL
validation script contains the detailed checks.

## 6. Analytical Definitions

| Metric | Definition used in the SQL analysis |
|---|---|
| Revenue | Sum of transaction-line revenue |
| Orders | Count of distinct invoice identifiers |
| Units sold | Sum of quantity |
| Average Order Value | Revenue divided by distinct orders |
| Customer purchase frequency | Distinct invoice count per identified customer |
| Customer recency | Most recent invoice date per identified customer |
| Repeat customer | Identified customer with more than one distinct invoice |
| Historical customer value | Sum of observed revenue for a customer |
| Country revenue | Revenue joined to the assigned customer country |
| Product revenue | Revenue grouped by stock code and description |

## 7. Interpretation Notes

-   The fact table includes rows with null customer IDs; customer-level
    and customer-attributed geographic analyses cannot assign those rows
    to a known customer.
-   `dim_customer` assigns one country per customer using the most
    frequently observed country. Country analysis therefore uses this
    customer-level assignment.
-   Customer lifetime value in this project is historical revenue, not a
    prediction of future value.
-   Product-only rankings apply business-specific code exclusions where
    documented; the underlying transaction dataset is not globally
    stripped of all non-catalogue records.
-   The SQL queries are analytical extracts and summaries; the project
    does not describe them as a production data warehouse or real-time
    system.
