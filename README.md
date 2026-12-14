# Sales Data Analysis & Reporting (SQL)

An end-to-end SQL project analyzing 5,000 sales orders across 160 customers, 8 sales agents, and 14 products (Jan–Oct 2026)

The goal is to clean raw CSV exports, enrich sales records with customer sector/city and catalog data, and generate monthly KPI reports for management on revenue, margins, and sales team performance

## Repository Structure

* **data/**
  * **raw/** — Original raw datasets in CSV format (`;` delimiter): `agenti.csv`, `clienti.csv`, `listino.csv`, `vendite.csv`
  * **processed/** — Cleaned and aggregated CSV reports exported from SQL views: `report_cda.csv`, `performance_agenti.csv`, `analisi_prodotti.csv`, `clienti_puliti.csv`, `vendite_arricchite.csv`
* **sql/**
  * `01_schema_e_import.sql` — Staging table definitions and CSV import instructions
  * `02_data_cleaning_e_check.sql` — Data quality checks, NULL/anomaly handling, and enriched views
  * `03_report_cda_e_kpi.sql` — Analytical SQL views for executive, agent, and product reporting
* `README.md`

## Data Cleaning & Project Notes

* **Canceled orders (292 rows):** Filtered out (`stato <> 'Annullato'`) so they don't inflate revenue or margins
* **Missing customer emails (22 of 160):** Replaced empty/null fields with 'Da richiedere' and standardized valid emails to lowercase
* **100% discounts (18 orders):** Flagged for review instead of deleting them, keeping full traceability
* **Duplicate check (14 cases):** Order IDs are unique, while 14 pairs of orders share identical customer, product, quantity, amount, and date on the same day Flagged for review
* **Safe division:** Used `NULLIF` and `COALESCE` in percentage formulas to avoid division-by-zero errors on 100%-discounted rows
* **Ready-to-use outputs:** I exported all SQL views as CSV files inside `data/processed/` so anyone reviewing this repo can inspect the final tables directly without having to run the database first
* **DB Browser sorting note:** If you run the scripts in DB Browser for SQLite, keep in mind that the `DESC` sorting only shows up in the **Execute SQL** output panel—if you open the views from the **Browse Data** tab, SQLite displays them in their default unsorted order

## Key Results

Excluding canceled orders ('4,708' valid orders out of '5,000'), here are the main highlights:

* **Total net revenue:** € 5,517,907.45(with € 2,685,191.45 gross margin)
* **Top agent:** 'Bianchi' led the team in total revenue and exceeded his sales target
* **Top product:** 'Licenza Pro' generated the highest gross margin overall

The full monthly breakdowns and rankings are saved as CSV files in `data/processed/` (`report_cda.csv`, `performance_agenti.csv`, and `analisi_prodotti.csv`).

## Takeaways

* Review the 18 orders with a 100% discount to confirm whether they were valid promos or entry mistakes
* Fill in the 22 missing customer emails in the CRM
* Add a warning in the order system when the same customer gets an identical order twice on the same day

## How to Run

1. Open **DB Browser for SQLite** and create a new database
2. Run `sql/01_schema_e_import.sql`, then import the 4 CSVs from `data/raw/` using ';' as delimiter
3. Run `sql/02_data_cleaning_e_check.sql` to create the cleaned views
4. Run `sql/03_report_cda_e_kpi.sql` and export the results to `data/processed/`
