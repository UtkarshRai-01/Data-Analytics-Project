# Retail Data Analytics

## 1. Project Overview

Retail Data Analytics is an end-to-end, historical retail analytics and business intelligence project. It transforms transaction-level data from the UCI Online Retail II dataset into a structured analytical model and an
interactive Power BI reporting solution.

The project combines Python-based data preparation, PostgreSQL data modelling, SQL analysis and Power BI reporting. It examines sales performance, customer behaviour and value, customer retention, product performance and geographic performance.

## 2. Objectives

-   Measure revenue, order volume, units sold and average order value
    (AOV).
-   Examine monthly and annual sales patterns and seasonality.
-   Understand customer purchasing frequency and repeat behaviour.
-   Segment customers using Recency, Frequency and Monetary (RFM)
    analysis.
-   Evaluate customer retention through cohort and lifecycle analysis.
-   Identify products that contribute strongly to revenue and sales
    volume.
-   Compare customer-attributed revenue across countries.
-   Present findings and business recommendations in Power BI.

## 3. Technology Stack

| Technology | Role |
|---|---|
| Python, Pandas and NumPy | Data inspection, cleaning, transformation and customer analysis |
| Jupyter Notebook | Organised analytical workflow |
| PostgreSQL | Relational storage and analytical data model |
| SQL | Data validation and business analysis |
| Excel | Intermediate and Power BI-ready data extracts |
| Power BI | Data modelling, DAX measures, interactive reporting and drillthrough |

## 4. End-to-End Workflow

1.  Acquire and inspect the raw Online Retail II workbook.
2.  Clean and prepare transaction and customer-analysis datasets in
    Python.
3.  Load staging data into PostgreSQL.
4.  Create the customer dimension and sales fact table.
5.  Validate row counts, keys, relationships and revenue calculations.
6.  Run SQL analyses for sales, customers, products and geography.
7.  Generate RFM, cohort and lifecycle analysis outputs.
8.  Export reporting datasets for Power BI.
9.  Build the Power BI model, measures, report pages and drillthrough
    pages.
10. Interpret the results and document recommendations and limitations.

## 5. Project Scope

This is a descriptive and diagnostic analytics project based on
historical transactions. It does not implement machine-learning models,
predictive sales forecasting or predictive customer lifetime value.
Customer value refers to observed historical purchasing and revenue.

## 6. Main Deliverables

-   Seven Jupyter notebooks covering cleaning, sales, SQL modelling,
    Power BI data preparation, RFM, cohort and lifecycle analysis.
-   Six SQL scripts for database setup, validation and analytical
    queries.
-   Raw and processed Excel datasets.
-   PostgreSQL analytical tables: `dim_customer` and `fact_sales`.
-   Power BI report with seven analytical pages and two
    detail/drillthrough pages, as documented in the project
    architecture.
-   Project documentation and repository README.

## 7. Project Outcome

The project provides a repeatable analytical workflow from raw retail
transactions to validated datasets, SQL analysis and interactive
reporting. It demonstrates practical data preparation, relational
modelling, business analysis and visual communication.
