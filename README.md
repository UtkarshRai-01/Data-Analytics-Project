# Retail Data Analytics

**An End-to-End Retail Analytics and Business Intelligence Project Using Python, PostgreSQL, SQL and Power BI**

## 1. Project Overview

Retail Data Analytics is an end-to-end data analytics and business intelligence project that transforms historical retail transaction data into meaningful business insights.

The project uses the **UCI Online Retail II dataset (2009–2011)** to investigate sales performance, customer purchasing behaviour, retention patterns, product performance and geographic revenue distribution.

The workflow combines Python-based data cleaning and analysis, PostgreSQL data modelling, SQL-based validation and analytics, and interactive Power BI reporting.

The objective is to provide a structured, data-driven view of business performance and translate analytical findings into actionable business recommendations.

## 2. Project Objectives

The project focuses on five key analytical areas:

- **Sales Performance:** Analyse revenue, order volume, average order value, monthly trends and seasonality.
- **Customer Intelligence:** Understand purchasing behaviour, customer value, purchase frequency and RFM segmentation.
- **Customer Retention & Lifecycle:** Evaluate customer retention through cohort analysis and identify lifecycle opportunities.
- **Product Performance:** Identify revenue-generating products, sales volume and product contribution.
- **Geographic Performance:** Examine revenue and customer distribution across countries.

The final Power BI report brings these analytical areas together through interactive reporting, detailed customer and product investigation, and a dedicated insights and recommendations section.

## 3. Dataset Description

**Source:** UCI Machine Learning Repository – Online Retail II

**Period:** 1 December 2009 – 9 December 2011

**Original Records:** 1,067,371

The dataset contains historical transaction records from a UK-based, non-store online retailer.

Key attributes include:

| Column | Description |
|---|---|
| Invoice | Unique invoice identifier |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Number of units purchased |
| InvoiceDate | Transaction date and time |
| Price | Unit price in GBP |
| Customer ID | Customer identifier |
| Country | Customer's country |

The dataset contains missing values, duplicate records and cancellation transactions, requiring data cleaning and preparation before analysis.

**Dataset reference:** https://doi.org/10.24432/C5CG6D

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas & NumPy | Data manipulation |
| Jupyter Notebook | Analytical workflow |
| PostgreSQL | Relational database and modelling |
| SQL | Data validation and business analysis |
| Excel | Data exchange and analytical outputs |
| Power BI Desktop | Data modelling and reporting |
| DAX | Measures and business calculations |

## 5. Project Workflow

The project follows an end-to-end analytical workflow:

1. **Data Understanding & Cleaning:** Inspect the raw dataset, handle duplicates, cancellations, missing descriptions and invalid transaction values.

2. **Sales Performance Analysis:** Calculate revenue, orders, units sold, average order value and monthly sales trends using Python.

3. **PostgreSQL Data Modelling:** Load the cleaned datasets into staging tables and create the customer dimension and sales fact table.

4. **SQL Validation & Analysis:** Validate the analytical model and perform sales, customer, product and geographic analysis.

5. **Customer Analytics:** Perform RFM segmentation, cohort retention and lifecycle analysis using Python.

6. **Power BI Data Pipeline:** Export the PostgreSQL analytical tables and prepare the customer analytics outputs for Power BI.

7. **Power BI Reporting:** Develop a nine-page interactive report covering sales, customer, retention, product and geographic performance, detailed investigation and business insights.

8. **Business Insights & Recommendations:** Translate analytical findings into practical business recommendations presented in the final report section.

## 6. Data Model

The PostgreSQL analytical model consists of two primary tables.

**dim_customer**

- Contains one record per identified customer.
- Stores customer identifiers and customer attributes.
- Primary key: `customer_id`.

**fact_sales**

- Contains transaction-line-level sales records.
- Includes invoice, product, quantity, price, customer and transaction date information.
- References `dim_customer` through `customer_id`.
- Includes derived revenue.

Revenue is calculated as:

```text
Revenue = Quantity × Unit Price
```

The model uses a one-to-many relationship between `dim_customer` and `fact_sales`.

## 7. Analytical Areas

### Sales Performance Analysis

- Total revenue and order volume
- Average order value
- Monthly and yearly sales performance
- Revenue trends and seasonality
- Year-over-year revenue comparisons
- Revenue and order-volume relationships

### Customer Intelligence

- Customer purchasing behaviour
- Customer revenue contribution
- Purchase frequency
- RFM customer segmentation
- Customer segment distribution
- Revenue contribution by customer segment

### Customer Retention & Lifecycle

- Customer cohort identification
- Monthly cohort retention
- Retention at key milestones
- Customer lifecycle classification
- Customer retention opportunities
- Recommended lifecycle actions

### Product Performance

- Product revenue analysis
- Product sales volume
- Top-performing products
- Product contribution and rankings

### Geographic Performance

- Revenue by country
- Customer distribution by country
- Geographic sales performance
- Country-level comparisons

## 8. Power BI Report

The Power BI report consists of six main analytical pages, a Customer Detail page, a Product Detail drillthrough page and a final Insights & Recommendations page.

**Report Page Structure**

| Page | Report Section |
|---|---|
| 1 | Executive Overview |
| 2 | Sales Performance |
| 3 | Customer Intelligence |
| 4 | Customer Retention & Lifecycle |
| 5 | Product Performance |
| 6 | Geographic Performance |
| 7 | Customer Detail |
| 8 | Product Detail (Drillthrough) |
| 9 | Insights & Recommendations |

The report uses DAX measures, interactive visualisations, data relationships, filtering and drillthrough functionality to support business analysis.

### Power BI Dashboard Preview

![Executive Overview](./Retail%20Data%20Analytics/Screenshots/Power%20BI%20Report%20Pages/Page_01_Executive_Overview.png)

## 9. Project Baseline

The following metrics establish the analytical baseline:

| Metric | Value |
|---|---:|
| Original source records | 1,067,371 |
| Cleaned transaction rows | 1,007,913 |
| Identified customers | 5,878 |
| Total revenue | £20,476,260.45 |
| Total orders | 40,077 |
| Units sold | 11,205,148 |
| Average order value | £511.08 |

These figures are based on the cleaned transaction dataset and provide reference values for validating the SQL analysis and Power BI measures.

## 10. Repository Structure

```text
Retail Data Analytics/
│
├── Data/
│   ├── Raw/
│   │   └── UCI Online Retail II Dataset (2009-2011).xlsx
│   │
│   └── Processed/
│       ├── dim_customer.xlsx
│       ├── fact_sales.xlsx
│       ├── cleaned_customer_analysis_data.xlsx
│       ├── cleaned_transactions_data.xlsx
│       ├── cohort_analysis.xlsx
│       ├── lifecycle_retention_analysis.xlsx
│       └── rfm_customer_analysis.xlsx
│
├── Docs/
│   ├── 01_Project_Overview.md
│   ├── 02_Business_Problem_and_Objectives.md
│   ├── 03_Dataset_Description.md
│   ├── 04_Data_Cleaning_and_Preparation.md
│   ├── 05_SQL_Data_Model_and_Analysis.md
│   ├── 06_Customer_Analytics_Methodology.md
│   ├── 07_PowerBI_Report_Documentation.md
│   ├── 08_Key_Findings_and_Business_Recommendations.md
│   ├── 09_Technical_Implementation.md
│   ├── 10_Project_Conclusion.md
│   └── Project Documentation.pdf
├── Notebooks/
│   ├── 01_data_understanding_and_cleaning.ipynb
│   ├── 02_sales_performance_analysis.ipynb
│   ├── 03_sql_analytical_model.ipynb
│   ├── 04_powerbi_data_pipeline.ipynb
│   ├── 05_rfm_customer_analysis.ipynb
│   ├── 06_cohort_analysis.ipynb
│   └── 07_lifecycle_retention_analysis.ipynb
│
├── Power BI/
│   ├── Retail Data Analytics.pbix
│   └── Retail Data Analytics.pdf
│
├── Screenshots/
│   ├── Analysis Charts/
│   │   ├── Customer_Cohort_Retention_Heatmap.png
│   │   ├── Monthly_Average_Order_Value.png
│   │   ├── Monthly_Order_Volume.png
│   │   └── Monthly_Revenue_Trend.png
│   │
│   └── Power BI Report Pages/
│       ├── Page_01_Executive_Overview.png
│       ├── Page_02_Sales_Performance.png
│       ├── Page_03_Customer_Intelligence.png
│       ├── Page_04_Customer_Retention_Lifecycle.png
│       ├── Page_05_Product_Performance.png
│       ├── Page_06_Geographic_Performance.png
│       ├── Page_07_Customer_Detail.png
│       ├── Page_08_Product_Detail.png
│       └── Page_09_Insights_Recommendations.png
│
├── SQL/
│   ├── 01_database_setup.sql
│   ├── 02_data_validation.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_geographic_analysis.sql
│   └── 06_product_analysis.sql
│
└── README.md
```

## Project Resources

- [Detailed Project Documentation (PDF)](./Retail%20Data%20Analytics/Docs/Project%20Documentation.pdf)
- [Power BI Report (PDF)](./Retail%20Data%20Analytics/Power%20BI/Retail%20Data%20Analytics.pdf)
- [Power BI Dashboard (PBIX)](./Retail%20Data%20Analytics/Power%20BI/Retail%20Data%20Analytics.pbix)
- [Power BI Report Screenshots](./Retail%20Data%20Analytics/Screenshots/Power%20BI%20Report%20Pages/)
- [Data Analysis Charts](./Retail%20Data%20Analytics/Screenshots/Analysis%20Charts/)
- [Jupyter Notebooks](./Retail%20Data%20Analytics/Notebooks/)
- [SQL Analysis Scripts](./Retail%20Data%20Analytics/SQL/)

## 11. Running the Project

### Prerequisites

- Python 3.15.1
- Jupyter Notebook
- PostgreSQL
- Power BI Desktop
- Required Python libraries:
  - Pandas 3.1.0
  - NumPy 2.5.4
  - SQLAlchemy 2.1.6
  - Matplotlib 3.11.2
  - OpenPyXL 3.1.5
  - A compatible PostgreSQL database driver

### Execution Sequence

1. Place the original dataset in `Data/Raw/`.
2. Run `01_data_understanding_and_cleaning.ipynb` to generate the cleaned datasets.
3. Run `02_sales_performance_analysis.ipynb` to perform Python-based sales analysis.
4. Configure the PostgreSQL connection and run `03_sql_analytical_model.ipynb` to load the cleaned data into the database.
5. Execute the SQL scripts in the following order:
   - `01_database_setup.sql`
   - `02_data_validation.sql`
   - `03_sales_analysis.sql`
   - `04_customer_analysis.sql`
   - `05_geographic_analysis.sql`
   - `06_product_analysis.sql`
6. Run the RFM, cohort and lifecycle analysis notebooks to generate customer analytics outputs.
7. Run `04_powerbi_data_pipeline.ipynb` to export the PostgreSQL analytical tables.
8. Import the exported tables and customer analytics outputs into Power BI Desktop, configure the data model and DAX measures, and develop the report.
9. Validate the report against the SQL analytical results and finalize the business insights and recommendations.

**Note:** Update database connection settings and file paths to match your local environment before execution.

## 12. Important Limitations

- The dataset contains partial periods at both ends: December 2009 and December 2011. Annual comparisons must account for this.
- Some transactions have missing customer identifiers and cannot be attributed to identified customers.
- Customer segmentation and lifecycle analysis are based on historical purchasing behaviour.
- RFM and cohort analysis are descriptive techniques, not predictive models.
- The project does not implement machine-learning forecasting or predictive customer lifetime value.

## 13. Expected Outcomes

The project demonstrates an end-to-end analytical workflow, from raw data preparation to interactive business reporting.

It provides:

- A cleaned and structured retail transaction dataset.
- A relational PostgreSQL analytical model.
- SQL-based validation and business analysis.
- Customer segmentation and retention analysis.
- Product and geographic performance analysis.
- An interactive nine-page Power BI report.
- Evidence-based business insights and recommendations.

## 14. Conclusion

Retail Data Analytics demonstrates how data analytics technologies can be combined to transform historical retail transactions into meaningful business intelligence.

By integrating Python, PostgreSQL, SQL and Power BI, the project establishes a structured analytical workflow that supports the investigation of sales performance, customer behaviour, retention, product contribution and geographic trends.

The final Power BI report brings these analytical findings together and translates them into business insights and actionable recommendations.
