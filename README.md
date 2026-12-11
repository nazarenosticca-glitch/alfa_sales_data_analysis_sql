# Sales Data Analysis & Executive Reporting (SQL)

An end-to-end commercial data analysis project built in SQL on a multi-table dataset comprising **5,000 orders**, **160 customers**, **8 sales agents**, and **14 products/services** (period: January – October 2026)

This repository simulates a complete analytical workflow: from raw CSV ingestion and **Data Cleaning / Quality Auditing** to building relational analytical views and executive KPI reports for the **Board of Directors (CDA)** covering revenue, gross margin, and sales team performance

---

## Project Objectives

1. **Data Quality & Cleaning:** Audit raw records to handle missing values, filter out canceled orders, flag pricing/discount anomalies, and investigate potential duplicate entries
2. **Relational Data Modeling:** Integrate multiple data sources (`vendite`, `clienti`, `agenti`, `listino`) using `LEFT JOIN` logic to enrich every transaction with geographic, channel, and product cost details
3. **Executive KPI Reporting:**
   - Monthly breakdown of net revenue, direct costs, and gross margin (`%` and absolute) across regions, product categories, and sales channels
   - Sales agent target attainment and estimated commission calculations
   - Product profitability ranking and average discount impact analysis

---

## Repository Structure

```text
sales-data-analysis-sql/
├── data/
│   ├── raw/                        # Original raw datasets in CSV format (';' delimiter)
│   │   ├── agenti.csv
│   │   ├── clienti.csv
│   │   ├── listino.csv
│   │   └── vendite.csv
│   └── processed/                  # Cleaned & aggregated CSV reports exported from SQL views
│       ├── report_cda.csv
│       ├── performance_agenti.csv
│       └── top_prodotti.csv
├── sql/
│   ├── 01_schema_e_import.sql      # Staging table definitions and CSV import instructions
│   ├── 02_data_cleaning_e_check.sql # Data quality checks, NULL/anomaly handling, and enriched views
│   └── 03_report_cda_e_kpi.sql     # Analytical SQL views for executive, agent, and product reporting
└── README.md
