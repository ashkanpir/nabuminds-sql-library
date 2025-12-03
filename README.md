# nabuminds SQL library

This repository is a curated library of reusable SQL queries for the **nabuminds** BigQuery environment.

It focuses on:

- `nabuminds.site_ods` – AVOS / ODS tables (authentication, registration, deposits, sessions, NRC/NDC, etc.)
- `nabuminds.analytics_*` – GA4 event datasets across multiple brands

The goal is to turn ad-hoc queries into a **documented, reusable library** grouped by analytical theme.

## Structure

All SQL lives under `sql/`:

- `01_authentication_login/` – Authentication & login failures, status breakdowns, GA4 vs AVOS login checks
- `02_deposits_ftd_ltv/` – Deposits, FTD, LTV, deposit-match windows, provider performance
- `03_ga4_behavior_events/` – GA4 event counts, device OS, visit length, interaction patterns
- `04_ga4_avos_matching/` – Identity and record matching between GA4 and AVOS
- `05_experiments_abtests/` – Baseline and analysis queries for experiments (SiteSpect, etc.)
- `06_diagnostics_data_quality/` – Null investigations, currency checks, sanity samples
- `99_misc_exports/` – One-off exports and legacy helper queries
- `00_docs/QUERY_INDEX.md` – Index of queries with a short description for each

## Conventions

- **One query per file.**
- File names are **snake_case** and describe the intent, e.g.  
  `auth_failure_rate_by_type.sql`, `deposit_totals_by_brand_month.sql`.
- Each query starts with a small metadata header:

```sql
-- QUERY_NAME: auth_failure_rate_by_type
-- THEME: authentication_login
-- PURPOSE: Distribution of authentication failures by failure_type across all brands.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per failure_type
-- STATUS: draft | stable
-- NOTES: Optional free-text notes.
