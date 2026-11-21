# Technical Implementation

## 1. Repository Structure

``` text
Retail Data Analytics/
│
├── Data/
│   ├── Raw/
│   │   └── UCI Online Retail II Dataset (2009-2011).xlsx
│   │
│   └── Processed/
│       ├── cleaned_transactions_data.xlsx
│       ├── cleaned_customer_analysis_data.xlsx
│       ├── dim_customer.xlsx
│       ├── fact_sales.xlsx
│       ├── rfm_customer_analysis.xlsx
│       ├── cohort_analysis.xlsx
│       └── lifecycle_retention_analysis.xlsx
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
│   └── 10_Project_Conclusion.md
│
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
│       ├── Page_03_Customer_Analytics.png
│       ├── Page_04_Customer_Retention.png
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

## 2. Python Notebook Responsibilities

| Notebook | Responsibility |
|---|---|
| `01_data_understanding_and_cleaning.ipynb` | Inspect, clean and prepare source data |
| `02_sales_performance_analysis.ipynb` | Explore sales KPIs, trends and performance |
| `03_sql_analytical_model.ipynb` | Load staging data into PostgreSQL and execute the analytical model workflow |
| `04_powerbi_data_pipeline.ipynb` | Export PostgreSQL analytical tables for Power BI |
| `05_rfm_customer_analysis.ipynb` | Calculate customer RFM attributes, scores and segments |
| `06_cohort_analysis.ipynb` | Build customer cohort and retention analysis |
| `07_lifecycle_retention_analysis.ipynb` | Summarise customer lifecycle and retention outputs |

## 3. SQL Responsibilities

The six SQL scripts are documented in
`05_SQL_Data_Model_and_Analysis.md`. The setup script expects
`stg_transactions` and `stg_customers` to have been loaded first by the
SQL modelling notebook.

## 4. Data Flow

``` text
          UCI ONLINE RETAIL II DATASET
                       │
                       ▼
              PYTHON DATA CLEANING
                       │
                       ▼
                 CLEANED DATA
                       │
                       ▼
                  POSTGRESQL
                       │
                       ▼
              SQL VALIDATION & ANALYSIS
                       │
          ┌────────────┼─────────────┐
          ▼            ▼             ▼              
        SALES       CUSTOMER      PRODUCT & 
       ANALYSIS     ANALYSIS      GEOGRAPHIC
          │            │           ANALYSIS 
          │            │             │              
          │            ▼             │              
          │       RFM ANALYSIS       │              
          │       COHORT ANALYSIS    │             
          │       LIFECYCLE &        │              
          │       RETENTION          │              
          │            │             │              
          └────────────┼─────────────┘
                       │
                       ▼
              PROCESSED OUTPUTS
                       │
                       ▼
                  POWER BI DATA
                     PIPELINE
                       │
                       ▼
                 POWER BI MODEL
                       │
                       ▼
                POWER BI REPORT
                       │
                       ▼
          BUSINESS INSIGHTS & RECOMMENDATIONS
```

## 5. Suggested Execution Sequence

The documented dependency order is:

1.  Place the raw UCI workbook in `Data/Raw/`.
2.  Run `01_data_understanding_and_cleaning.ipynb`.
3.  Run `02_sales_performance_analysis.ipynb`.
4.  Run `03_sql_analytical_model.ipynb` to load staging tables and
    create the PostgreSQL analytical model.
5.  Execute the SQL validation and analysis scripts as required.
6.  Run `04_powerbi_data_pipeline.ipynb` to generate Power BI data
    exports.
7.  Run `05_rfm_customer_analysis.ipynb`.
8.  Run `06_cohort_analysis.ipynb`.
9.  Run `07_lifecycle_retention_analysis.ipynb`.
10. Refresh or import the resulting datasets in Power BI and validate
    the report.

The precise order of the Power BI import/refresh steps should follow the
notebook dependencies and final PBIX setup.

## 6. Database Configuration

The PostgreSQL database is named `RCSA_DB`. The SQL setup script expects
staging tables to exist before it runs.

Database credentials should be stored outside notebooks and
source-controlled files. Do not commit passwords, connection strings
containing secrets or private credentials to the repository.

## 7. Reproducibility and Validation

To reproduce the project: - Use the same source workbook and documented
cleaning workflow. - Load the staging tables before running
`01_database_setup.sql`. - Run validation checks after creating the
analytical tables. - Compare headline SQL and Power BI metrics against
the documented baseline. - Regenerate analytical Excel outputs when
upstream data or logic changes. - Check report relationships, filters
and drillthrough behaviour after refreshing.

## 8. Environment Details

The project was developed using the following tools and technologies:

| Component | Version |
|---|---|
| System Architecture | ARM64 (64-bit) |
| Python | 3.15.1 |
| Pandas | 3.1.0 |
| NumPy | 2.5.4 |
| SQLAlchemy | 2.1.6 |
| Matplotlib | 3.11.2 |
| OpenPyXL | 3.1.5 |
| SciPy | 1.18.1 |
| IPython | 9.17.1 |
| pip | 26.2.2 |

**Additional Tools and Technologies:**
- PostgreSQL – Relational database management.
- Jupyter Notebook – Python development and analysis.
- Microsoft Power BI – Data modelling, visualization and reporting.
- Microsoft Excel (.xlsx) – Intermediate data storage and analytical outputs.
