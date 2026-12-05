
# Advanced SQL Customer Analytics

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-19.0-336791)
![SQL](https://img.shields.io/badge/SQL-Advanced-blue)
![Data Quality](https://img.shields.io/badge/Data_Quality-Validated-success)
![Status](https://img.shields.io/badge/Status-Complete-success)

## Project Overview

An end-to-end PostgreSQL analytics project investigating
customer purchasing behaviour, retention, inactivity and
historical customer lifetime value using real-world
Brazilian e-commerce data.

The project demonstrates advanced SQL, relational database
design, data quality validation and query performance
optimisation within a reproducible analytical workflow.

## Key Results

| Metric | Result |
|---|---:|
| Imported database records | 451,535 |
| Relational tables | 7 |
| Eligible orders | 96,477 |
| Unique eligible customers | 93,357 |
| Total customer spend | R$15,422,461.77 |
| Average customer spend | R$165.20 |
| Repeat purchase rate | 3.00% |
| Repeat customers | 2,801 |
| Average time to second purchase | 81.20 days |
| Top 10% customer spending share | 38.25% |
| Mean query execution time reduction | 92.19% |
| Mean query execution speedup | 12.80x |

## Business Objectives

- Understand customer purchasing behaviour.
- Measure repeat purchasing and retention.
- Identify customer inactivity patterns.
- Quantify historical customer value.
- Assess customer spending concentration.
- Improve database query performance.
- Translate analytical findings into business recommendations.

## Dataset

**Brazilian E-Commerce Public Dataset by Olist**

- Source: [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- Provider: Olist
- Licence: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)
- Raw observation period: September 2016 to October 2018
- Analytical observation period: October 2016 to August 2018
- Cohort and inactivity analysis cutoff: July 2018

The dataset contains anonymised historical e-commerce
transactions, customer information, products, sellers,
payments and order details.

Seven of the nine available CSV files were imported.
Geolocation and review data were excluded because they
were not essential to the selected analytical objectives.

Raw data is not distributed with this repository.
Analytical outputs are derived from the original dataset
and remain subject to its applicable licence conditions.

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL 19.0 | Relational database management |
| SQL | Data transformation and analysis |
| psql | Database execution and CSV export |
| Mermaid | Entity relationship documentation |
| PowerShell | Workflow execution |
| PyCharm | Development environment |
| Git and GitHub | Version control |

The analytical workflow is SQL-first and does not require
Python or external analytical libraries.

## Database Architecture

| Table | Records |
|---|---:|
| customers | 99,441 |
| orders | 99,441 |
| order_items | 112,650 |
| order_payments | 103,886 |
| products | 32,951 |
| sellers | 3,095 |
| category_translation | 71 |
| Total | 451,535 |

The relational schema incorporates:

- Primary and foreign keys.
- Composite primary keys.
- Appropriate data types.
- NOT NULL and CHECK constraints.
- Referential integrity.
- Fixed-precision monetary values.
- A reusable analytical view.

[View the Entity Relationship Diagram](docs/entity_relationship_diagram.md)

## Advanced SQL Techniques

- Common table expressions (CTEs).
- Multi-stage transformations.
- Inner and outer joins.
- Correlated subqueries and anti-joins.
- Conditional aggregation using FILTER.
- ROW_NUMBER, LAG and LEAD.
- NTILE and cumulative window functions.
- Explicit window frames.
- CROSS JOIN LATERAL.
- GENERATE_SERIES.
- Temporal calculations.
- Partial covering B-tree indexes.
- EXPLAIN ANALYZE and buffer analysis.

## Data Quality Validation

All seven imported tables matched their expected
record counts.

Ten additional data quality checks examined customer
identifiers, order status, missing relationships,
delivery chronology and monetary values.

| Validation check | Result |
|---|---:|
| Missing customer identifiers | 0 |
| Orders without items | 775 |
| Orders without payments | 1 |
| Delivered orders missing delivery dates | 8 |
| Products without category translations | 623 |
| Invalid delivery chronology | 0 |
| Zero-payment orders | 3 |

A reusable analytical view restricts the customer
analytics population to delivered orders with associated
items and positive recorded payments.

Payment and item records are aggregated separately
before joining to prevent duplicate order-level values.

## Customer Analytics

### 1. Customer Purchasing Behaviour

Of 93,357 eligible customers, 90,556 made only one
observed purchase and 2,801 made repeat purchases.

The observed repeat purchase rate was 3.00%.

[View results](results/01_customer_behaviour.csv)

### 2. Purchase Sequence Analysis

Advanced window functions were used to examine
consecutive purchases and subsequent purchase rates.

The average interval between the first and second
observed purchase was 81.20 days.

[View results](results/02_purchase_intervals.csv)

### 3. Cohort Retention Analysis

Monthly acquisition cohorts were constructed using
each customer's first observed eligible purchase.

A generated monthly calendar distinguishes observed
zero-retention periods from unobserved future periods.

The analysis produced 232 cohort-period observations.
Monthly retention was consistently below 1% across
substantial customer cohorts after acquisition.

[View results](results/03_cohort_retention.csv)

### 4. Customer Inactivity Analysis

Customer inactivity was evaluated using three
thresholds and threshold-specific eligibility criteria.

| Threshold | Eligible customers | Inactivity rate |
|---|---:|---:|
| 90 days | 69,405 | 99.37% |
| 180 days | 49,451 | 98.82% |
| 365 days | 17,607 | 97.46% |

Inactivity represents a proxy for churn rather than
confirmed permanent customer loss.

[View results](results/04_customer_churn.csv)

### 5. Historical Customer Lifetime Value

Customers were ranked into ten spending deciles
using NTILE and cumulative window functions.

| Customer segment | Share of expenditure |
|---|---:|
| Top 10% | 38.25% |
| Top 20% | 53.53% |
| Top 50% | 80.76% |
| Bottom 50% | 19.24% |

Historical customer value is defined as cumulative
observed customer expenditure, not predicted lifetime
value or customer profitability.

[View results](results/05_customer_lifetime_value.csv)

## Query Performance Optimisation

A partial covering B-tree index was implemented to
optimise delivered-order date-range queries.

| Metric | Before | After |
|---|---:|---:|
| Mean execution time | 5.0495 ms | 0.3945 ms |
| Shared buffers accessed | 1,840 | 22 |
| Result rows | 1,382 | 1,382 |
| Scan method | Sequential | Index-only |
| Separate sorting | Required | Eliminated |

Across two local benchmark runs:

- Mean execution time decreased by 92.19%.
- Mean execution speedup was 12.80x.
- Shared buffer accesses decreased by 98.80%.
- Both indexed queries required zero heap fetches.

These results are specific to the query, hardware and
database configuration tested.

[View Performance Documentation](docs/query_performance.md)

## Business Recommendations

- Test targeted second-purchase incentives.
- Evaluate post-purchase engagement campaigns.
- Establish customer inactivity monitoring.
- Prioritise high-value customer retention.
- Validate interventions through controlled experiments.
- Implement targeted indexes for recurring queries.

[View Full Business Insights](docs/business_insights.md)

## Repository Structure

```text
sql-customer-analytics/
|-- data/
|   `-- raw/                     # Local, excluded from Git
|-- sql/
|   |-- setup/
|   |   |-- 01_create_schema.sql
|   |   |-- 02_import_data.sql
|   |   `-- 03_analytical_view.sql
|   |-- validation/
|   |   |-- 01_row_counts.sql
|   |   `-- 02_data_quality.sql
|   |-- analysis/
|   |   |-- 01_customer_behaviour.sql
|   |   |-- 02_purchase_intervals.sql
|   |   |-- 03_cohort_retention.sql
|   |   |-- 04_customer_churn.sql
|   |   `-- 05_customer_lifetime_value.sql
|   `-- optimisation/
|       |-- 01_baseline_performance.sql
|       `-- 02_indexed_performance.sql
|-- results/
|   |-- 01_customer_behaviour.csv
|   |-- 02_purchase_intervals.csv
|   |-- 03_cohort_retention.csv
|   |-- 04_customer_churn.csv
|   `-- 05_customer_lifetime_value.csv
|-- docs/
|   |-- entity_relationship_diagram.md
|   |-- query_performance.md
|   `-- business_insights.md
|-- .gitignore
`-- README.md
```

## Reproduction Instructions

### 1. Prerequisites

- PostgreSQL with psql available through PATH.
- Git.
- Access to the Olist public dataset.
- A local PostgreSQL account with database creation
  privileges.

The project was developed and tested using PostgreSQL
19.0 on Windows.

### 2. Clone the repository

```powershell
git clone https://github.com/Declwa/sql-customer-analytics.git
cd sql-customer-analytics
```

### 3. Download the dataset

Download the CSV archive from the linked Kaggle dataset.

Create the local raw data directory:

```powershell
New-Item -ItemType Directory -Force -Path data/raw
```

Extract the CSV files into `data/raw/`.

### 4. Create the database

```powershell
psql -U postgres -h localhost -c "CREATE DATABASE sql_customer_analytics;"
```

### 5. Execute the database setup

Run from the repository root:

```powershell
psql -U postgres -h localhost -d sql_customer_analytics -v ON_ERROR_STOP=1 -f sql/setup/01_create_schema.sql

psql -U postgres -h localhost -d sql_customer_analytics -v ON_ERROR_STOP=1 -f sql/setup/02_import_data.sql

psql -U postgres -h localhost -d sql_customer_analytics -v ON_ERROR_STOP=1 -f sql/setup/03_analytical_view.sql
```

Initial setup requires a new, empty database.

### 6. Run data quality validation

```powershell
Get-ChildItem sql/validation/*.sql |
    Sort-Object Name |
    ForEach-Object {
        psql -U postgres -h localhost -d sql_customer_analytics `
            -P pager=off -v ON_ERROR_STOP=1 -f $_.FullName

        if ($LASTEXITCODE -ne 0) {
            throw "Validation execution failed: $($_.Name)"
        }
    }
```

### 7. Run analyses and export results

```powershell
Get-ChildItem sql/analysis/*.sql |
    Sort-Object Name |
    ForEach-Object {
        $output = "results/$($_.BaseName).csv"

        psql -U postgres -h localhost -d sql_customer_analytics `
            --csv -P pager=off -v ON_ERROR_STOP=1 `
            -f $_.FullName -o $output

        if ($LASTEXITCODE -ne 0) {
            throw "Analysis execution failed: $($_.Name)"
        }
    }
```

### 8. Reproduce the performance benchmark

```powershell
psql -U postgres -h localhost -d sql_customer_analytics -P pager=off -v ON_ERROR_STOP=1 -f sql/optimisation/01_baseline_performance.sql

psql -U postgres -h localhost -d sql_customer_analytics -P pager=off -v ON_ERROR_STOP=1 -f sql/optimisation/02_indexed_performance.sql
```

Database passwords must be entered locally and should
never be committed to version control.

## Analytical Limitations

- Customer observation periods differ.
- First observed purchases may not represent actual
  customer acquisition.
- Inactivity does not establish permanent churn.
- Historical expenditure does not predict future value.
- Customer spend includes freight and is not equivalent
  to company revenue or profitability.
- Conversion funnel analysis is unavailable because
  browsing and abandoned-cart events are absent.
- Small customer groups limit statistical interpretation.
- Business recommendations require experimental validation.
- Performance benchmarks are query-specific.

## Professional Portfolio

This is Project 2 of a broader Data Analytics,
Data Science and Statistical Analysis portfolio.

| Project | Status |
|---|---|
| Retail Commercial Analytics | Completed |
| Advanced SQL Customer Analytics | Completed |
| TfL Transport Analytics | Planned |
| Predictive Modelling | Planned |
| Statistical Research and Meta-Analysis | Planned |
| Automated Data Quality Pipeline | Planned |

[Project 1: Retail Commercial Analytics](https://github.com/Declwa/retail-commercial-analytics)

## Author

**Declwa**

- MSc Health Data Analytics and Machine Learning —
  Imperial College London
- Data Analytics Career Accelerator —
  London School of Economics
- MSc Clinical Optometry — Cardiff University
- Research and commercial analytics experience

[GitHub Profile](https://github.com/Declwa)

## Acknowledgements

Thanks to Olist for making its anonymised e-commerce
dataset publicly available for analytical research.

This independent, non-commercial portfolio project
is not affiliated with or endorsed by Olist.
