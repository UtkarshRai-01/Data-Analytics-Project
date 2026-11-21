# Customer Analytics Methodology

## 1. Overview

Customer analytics in this project describes historical purchasing
behaviour using customer-level transaction data. The work includes
repeat purchasing, RFM segmentation, cohort retention and lifecycle
analysis.

**Notebooks:** - `05_rfm_customer_analysis.ipynb` -
`06_cohort_analysis.ipynb` - `07_lifecycle_retention_analysis.ipynb`

**Related outputs:** - `rfm_customer_analysis.xlsx` -
`cohort_analysis.xlsx` - `lifecycle_retention_analysis.xlsx`

## 2. Customer Population

The documented customer dimension contains **5,878 identified
customers**.

Transactions without a customer ID cannot be linked to a known customer
and are not treated as identified customer activity in customer-level
calculations.

## 3. Repeat Purchasing

A customer is treated as a repeat customer when they have more than one
distinct recorded invoice over the observed dataset period.

| Customer type | Share |
|---|---:|
| Repeat customers | 72.41% |
| One-time customers | 27.59% |

These percentages describe observed purchasing over the dataset period.
They are not a forecast of future retention. The project notes that a
customer's classification can change when calculations are evaluated in
a narrower filter context, such as a selected month.

## 4. RFM Analysis

RFM represents three dimensions of historical customer behaviour:

-   **Recency (R):** how recently the customer last purchased.
-   **Frequency (F):** how often the customer purchased, measured using
    order activity.
-   **Monetary (M):** the customer's observed monetary contribution.

The notebook calculates RFM attributes and scores, then assigns
customers to six behavioural segments:

1.  Champions
2.  Loyalists
3.  Potential Loyalists
4.  New Customers
5.  At Risk
6.  Inactive

These segments are descriptive classifications based on historical
activity. They are not predictive model outputs.

The available project summary does not specify the complete numerical
score thresholds or every segment assignment rule. Those implementation
details should be referenced directly from the notebook rather than
inferred in this document.

## 5. Cohort Analysis

Cohort analysis groups customers by the month of their first recorded
purchase and examines subsequent purchasing activity over elapsed
months.

The project analyses monthly cohorts across the observed period and
presents retention by cohort month and months since first purchase.

The Power BI model includes: - `Cohort Retention` - `Cohort Sizes`

The retention output is intended to show how the share of a cohort
making subsequent purchases changes over time.

## 6. Retention Checkpoints

The project reports the following observed retention values:

| Milestone | Retention |
|---|---:|
| Month 1 | 21.17% |
| Month 3 | 21.62% |
| Month 6 | 17.82% |
| Month 12 | 18.24% |

Retention is similar at Months 1 and 3, lower at Month 6 and slightly
higher at Month 12 than at Month 6. The sequence is therefore **not
consistently declining at every checkpoint**.

These are observed milestone values from the project analysis. They
should not be described as a continuously declining curve.

## 7. Lifecycle Analysis

Lifecycle analysis groups customers into lifecycle-related categories
and summarises customer counts, customer percentages, revenue and
revenue percentages.

The Power BI model includes a `Lifecycle Summary` table with fields
for: - `customer_segment` - `customers` - `customer_percentage` -
`total_revenue` - `revenue_percentage` - `lifecycle_priority` -
`recommended_action`

The segment labels and recommended actions should be interpreted using
the actual exported table and notebook output. Do not assume that
lifecycle priority and RFM segment labels are interchangeable.

## 8. Business Use

The customer analysis supports differentiated engagement: - Encourage
another purchase from one-time customers. - Build loyalty among valuable
and consistently active customers. - Nurture Potential Loyalists. -
Review At Risk customers for possible re-engagement. - Consider targeted
win-back activity for Inactive customers.

These are recommendations based on descriptive segments, not
experimentally validated campaign effects.
