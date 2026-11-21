# Power BI Report Documentation

## 1. Purpose

Power BI is the reporting layer of the Retail Data Analytics
project. It combines sales, customer, retention, product and geographic
analysis into an interactive report.

The report architecture documented for the project contains seven main
analytical pages and two detail/drillthrough pages.

## 2. Data Pipeline

The notebook `04_powerbi_data_pipeline.ipynb` exports the PostgreSQL
analytical tables to Excel:

-   `dim_customer.xlsx`
-   `fact_sales.xlsx`

Additional analytical outputs are imported from: -
`rfm_customer_analysis.xlsx` - `cohort_analysis.xlsx` -
`lifecycle_retention_analysis.xlsx`

## 3. Model Tables

The documented Power BI model contains:

| Table | Role |
|---|---|
| `dim_customer` | Customer attributes and customer identifier |
| `fact_sales` | Transaction-level sales |
| `RFM Customers` | Customer-level RFM scores and segment |
| `RFM Summary` | Aggregated RFM segment metrics |
| `Lifecycle Summary` | Lifecycle segment counts, revenue and actions |
| `Cohort Retention` | Retention by cohort month and elapsed month |
| `Cohort Sizes` | Cohort population counts |
| `Retention Checkpoints` | Retention values at selected milestones |
| `Customer Type` | Customer-type classification/filter table |

## 4. Relationships and Disconnected Tables

The supplied model documentation records these active relationships:

-   `fact_sales[customer_id]` (\*) → `dim_customer[customer_id]` (1)
-   `RFM Customers[customer_id]` (\*) → `dim_customer[customer_id]` (1)
-   `RFM Customers[customer_segment]` (\*) ↔
    `RFM Summary[customer_segment]` (1), with bidirectional filtering
-   `RFM Summary[customer_segment]` (1) ↔
    `Lifecycle Summary[customer_segment]` (1), with bidirectional
    filtering

The following tables are documented as disconnected from the
relationship diagram and used as independent visual/filter tables:

-   `Cohort Retention`
-   `Cohort Sizes`
-   `Retention Checkpoints`
-   `Customer Type`

Confirm the current Power BI Model view if relationships are changed
after the documented model snapshot.

## 5. Main Report Pages

| Page | Purpose |
|---|---|
| 1. Executive Overview | Headline sales, customer, product and geographic KPIs |
| 2. Sales Performance | Revenue, orders, AOV and sales trends |
| 3. Customer Intelligence | Customer purchasing behaviour, value and RFM segments |
| 4. Customer Retention & Lifecycle | Cohort retention, retention checkpoints and lifecycle summaries |
| 5. Product Performance | Product revenue, units sold and product comparisons |
| 6. Geographic Performance | Country-level revenue and sales activity |
| 7. Customer Detail | Customer-level drillthrough investigation |
| 8. Product Detail | Product-level drillthrough investigation |
| 9. Insights & Recommendations | Evidence-based findings and recommended business actions |

Pages 7 and 8 are intended as detail/drillthrough pages rather than
ordinary report pages.

## 6. Core Measures

The supplied fields documentation lists the following DAX measures:

-   Active Customers
-   Average Order Value
-   Average Revenue per Unit
-   Countries Served
-   Customer Type Count
-   International Revenue
-   One-Time Customers
-   Repeat Customer Rate
-   Repeat Customers
-   Total Customers
-   Total Orders
-   Total Revenue
-   Units per Order
-   Units Sold

The project baseline for core measures is:

| Measure | Baseline |
|---|---:|
| Total Revenue | £20,476,260.45 |
| Total Orders | 40,077 |
| Units Sold | 11,205,148 |
| Average Order Value | £511.08 |
| Total Customers | 5,878 |

The exact DAX expressions should be copied from the final PBIX or the
project's measure definitions. Measure names alone are not sufficient to
reproduce the calculations.

## 7. Important Field Groups

### `fact_sales`

`country`, `customer_id`, `description`, `invoice`, `invoice_date`,
`quantity`, `revenue`, `stock_code`, `unit_price`

### `dim_customer`

`country`, `customer_id`

### `RFM Customers`

`customer_id`, `customer_segment`, `f_score`, `frequency`,
`last_purchase_date`, `m_score`, `monetary`, `r_score`, `recency`,
`rfm_score`

### `RFM Summary`

`avg_frequency`, `avg_monetary`, `avg_recency`, `customer_percentage`,
`customer_segment`, `customers`, `revenue_percentage`, `total_revenue`

### `Lifecycle Summary`

`customer_percentage`, `customer_segment`, `customers`,
`lifecycle_priority`, `recommended_action`, `revenue_percentage`,
`total_revenue`

### `Cohort Retention`

`Cohort Month`, `Months Since First Purchase`, `Retention Rate`

### `Cohort Sizes`

`Cohort Month`, `cohort_size`

### `Retention Checkpoints`

`average_retention_percentage`, `Checkpoint Order`, `cohort_index`

## 8. Reporting and Interaction Notes

-   Keep customer counts distinct from active customers in a selected
    transaction context.
-   Repeat-customer status depends on the analysis period and filter
    context.
-   Use `Checkpoint Order` to sort retention milestone labels in the
    intended sequence.
-   Product rankings should apply documented non-product exclusions
    consistently.
-   Country analysis should be labelled as customer-attributed where it
    is based on the customer dimension.
-   Use drillthrough to navigate from summary visuals to the relevant
    customer or product detail page.
-   Check filters, sorting, tooltips, cross-filtering and drillthrough
    behaviour during final report QA.

## 9. Design Notes

The project documentation describes a 16:9 QHD canvas (2560 × 1440). The
design objective is consistent spacing, readable labels, concise titles,
clear visual hierarchy and limited unnecessary chart decoration.
