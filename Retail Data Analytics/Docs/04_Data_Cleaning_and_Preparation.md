# Data Cleaning and Preparation

## 1. Objective

The data preparation stage converts the raw Online Retail II workbook
into transaction and customer-analysis datasets suitable for SQL
modelling and business analysis.

**Primary notebook:** `01_data_understanding_and_cleaning.ipynb`

## 2. Preparation Areas

The documented cleaning process addresses:

-   Duplicate transaction records.
-   Cancellation invoices.
-   Invalid or non-positive quantities.
-   Invalid prices.
-   Missing product descriptions.
-   Missing customer identifiers.
-   Additional filtering required for customer-specific analysis.

The cleaned transaction dataset contains **1,007,913 rows**.

## 3. Transaction Revenue

Revenue is calculated at transaction-line level:

``` text
Revenue = Quantity × Unit Price
```

The resulting line-level revenue is aggregated for sales, customer,
product and geographic analysis as appropriate.

## 4. Treatment of Missing Customer IDs

Missing customer IDs are not treated as if they belonged to a known
customer. The documented `fact_sales` table contains **228,488 rows with
missing customer IDs**.

These records can remain relevant to transaction-level sales analysis,
but they cannot be attributed to an identified customer. Customer-level
analyses therefore exclude or separately handle records without a
customer identifier, depending on the calculation.

## 5. Cleaning Versus Analytical Exclusions

A key design principle is to distinguish general data cleaning from
analysis-specific exclusions.

For example, non-catalogue transaction codes such as manual, postage,
fee or adjustment items may be inappropriate for a catalogue-product
ranking. That does not automatically mean their underlying transactions
should be deleted from the cleaned transaction dataset.

The project documentation specifically records that stock code `M`
represents manual transactions and is excluded from the Executive
Overview's Top 5 Products visual at the visual level, rather than being
removed from all transaction data.

The product SQL also excludes selected non-product codes for the
genuine-product average selling price analysis. The exclusion list is
defined in `06_product_analysis.sql`.

## 6. Outputs

-   `cleaned_transactions_data.xlsx`
-   `cleaned_customer_analysis_data.xlsx`

The cleaned transaction output feeds the PostgreSQL staging and
analytical workflow. The customer-analysis output supports the customer
analytics workflow.

## 7. Validation Baseline

The prepared data is checked against the documented project baseline:

-   1,007,913 cleaned transaction rows.
-   5,878 identified customers.
-   £20,476,260.45 total revenue.
-   40,077 distinct orders.
-   11,205,148 units sold.
-   £511.08 average order value.

## 8. Reproducibility Note

The notebook is the primary record of the actual Python cleaning steps.
This document summarises the documented cleaning categories and
decisions; exact code-level parameters, row counts after each individual
cleaning operation and package versions should be taken from the
executed notebook if they are required in a technical appendix.
