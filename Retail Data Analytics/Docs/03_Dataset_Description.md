# Dataset Description

## 1. Source

**Dataset:** UCI Online Retail II\
**Creator:** Daqing Chen\
**Source:** [UCI Machine Learning Repository --- Online Retail
II](https://archive.ics.uci.edu/dataset/502/online%2Bretail%2Bii)\
**DOI:** [10.24432/C5CG6D](https://doi.org/10.24432/C5CG6D)\
**Licence:** Creative Commons Attribution 4.0 (CC BY 4.0)

The dataset contains transactions from a UK-based, registered, non-store
online retailer between **1 December 2009 and 9 December 2011**. The
original UCI dataset contains **1,067,371 transaction records**.

## 2. Source Fields

| Source field | Description |
|---|---|
| `Invoice` / `InvoiceNo` | Invoice identifier; cancellation invoices are indicated by a `C` prefix in the source convention |
| `StockCode` | Product or item code |
| `Description` | Product or item description |
| `Quantity` | Quantity recorded on the transaction line |
| `InvoiceDate` | Date and time of the transaction |
| `Price` / `UnitPrice` | Unit price in pounds sterling |
| `Customer ID` / `CustomerID` | Customer identifier; missing values occur in the source |
| `Country` | Country associated with the customer/transaction |

The project's cleaned and staging schemas use field names such as
`Invoice`, `StockCode`, `InvoiceDate`, `Price` and `Customer ID`.

## 3. Project Data Volumes and Baseline Metrics

| Metric | Project baseline |
|---|---:|
| Original source records | 1,067,371 |
| Cleaned transaction rows | 1,007,913 |
| Identified customers | 5,878 |
| Total revenue | £20,476,260.45 |
| Total orders | 40,077 |
| Units sold | 11,205,148 |
| Average order value | £511.08 |

These are the documented project baseline values. Revenue is calculated
at transaction-line level as quantity multiplied by unit price and then
aggregated.

## 4. Processed Data Files

| File | Purpose |
|---|---|
| `cleaned_transactions_data.xlsx` | Cleaned transaction-level dataset |
| `cleaned_customer_analysis_data.xlsx` | Prepared customer-analysis dataset |
| `dim_customer.xlsx` | Customer dimension export for Power BI |
| `fact_sales.xlsx` | Sales fact export for Power BI |
| `rfm_customer_analysis.xlsx` | Customer-level RFM output |
| `cohort_analysis.xlsx` | Cohort retention output |
| `lifecycle_retention_analysis.xlsx` | Lifecycle and retention summary output |

## 5. Coverage and Interpretation Limitations

-   The observed period starts on 1 December 2009 and ends on 9 December
    2011.
-   December 2009 is the partial starting month and December 2011 is the
    partial ending month.
-   Annual comparisons involving 2009 or 2011 must account for their
    partial coverage; they should not be interpreted as equivalent
    full-year periods.
-   Some transactions have no customer identifier. They can contribute
    to transaction-level sales totals but cannot be reliably assigned to
    an identified customer.
-   Country-level figures in the project's customer analysis are based
    on transactions linked to identified customers and the country
    assignment in `dim_customer`.
-   The data is historical and does not represent current trading
    conditions.

## 6. Dataset Attribution

Chen, D. (2012). *Online Retail II* \[Dataset\]. UCI Machine Learning
Repository. https://doi.org/10.24432/C5CG6D. The dataset is licensed
under CC BY 4.0; retain attribution when redistributing or adapting the
source data.
