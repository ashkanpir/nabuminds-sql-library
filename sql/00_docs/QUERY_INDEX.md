# QUERY_INDEX

Use this as the **table of contents** for the entire repo.

---

## 00_docs

Documentation and high-level notes.

- `QUERY_INDEX.md` ← **You are here.**

---

## 01_authentication_login

**Focus:** login behaviour, failures, error types, and GA4 vs AVOS alignment.

**Core tables:**

- `nabuminds.site_ods.avos_authentication`
- `nabuminds.site_ods.avos_session`
- GA4 `events_*` for `login` / `login_error` (various `analytics_*` datasets)

### Curated queries

- `auth_failure_rate_by_type.sql`  
  Failure rate by `failure_type`, with counts and ratios.

- `auth_failure_summary_special_status.sql`  
  Summary of failures with “special” statuses / edge cases.

- `auth_failures_120d_by_failure_type_brand.sql`  
  120-day window of auth failures by failure type and brand.

- `auth_failures_by_country.sql`  
  Breakdown of failures by country / geo.

- `auth_failures_by_credential_type.sql`  
  Counts by credential type (email, username, etc.).

- `auth_failures_by_type_for_brand.sql`  
  Failure counts by `failure_type` for a single brand (e.g. `REXBET.COM`).

- `auth_failures_null_credential_by_type.sql`  
  Detects missing or null credentials, grouped by type.

- `auth_login_vs_login_error_daily.sql`  
  Daily comparison of login vs `login_error` volumes.

- `auth_session_only_users.sql`  
  Users who have sessions but **no** successful authentication (potential mapping issues).

- `auth_status_intobet_ga4.sql`  
  Intobet-specific auth vs GA4 comparison for sanity checks.

- `auth_user_multiple_logins.sql`  
  Users with more than one successful login (multi-login customers).

- `auth_users_with_single_failed_attempt.sql`  
  Opposite side: users who only ever failed once.

- `auth_errors_window_sample.sql`  
  Quick GA4 sample of login-related events, useful as a jump-off query.

- `auth_param_key_value_scan.sql`  
  Scans GA4 event params (`login`, `login_submit`, etc.) and lists key/value combos.

- `auth_multi_failure_reg_join.sql`  
  Users with multiple failed logins joined to registration info (AVOS).

- `auth_failed_users_session_join.sql`  
  Failed auth users joined to their sessions.

- `auth_userid_playerid_inconsistency_check.sql`  
  Check where `user_id` and `player_id` differ or are missing (ID alignment issues).

### original/

Contains `_original.sql` versions of the above, with the raw / historical logic preserved.

---

## 02_deposits_ftd_ltv

**Focus:** deposits, FTDs, provider KPIs, and LTV baselines.

**Core tables:**

- `nabuminds.site_ods.avos_player_deposits`
- AVOS registration & players
- GA4 events for deposit flows (where applicable)

### Curated queries

- `deposit_event_key_inventory.sql`  
  Exploration of deposit-related event keys (GA4 side).

- `deposit_initiation_rate_jetbahis.sql`  
  Jetbahis deposit initiation vs success rates.

- `deposit_match_enriched_10m_30m.sql`  
  Enriched match of deposit events within 10- and 30-minute windows.

- `deposit_match_flattened_24h.sql`  
  Flattened daily view of deposits for 24-hour windows (per player).

- `deposit_match_kpis_by_provider.sql`  
  Provider-level KPIs (attempts, successes, failure rates).

- `deposit_provider_leaderboard_6h_10m_30m.sql`  
  Leaderboard of providers across multiple time windows.

- `deposit_total_by_brand.sql`  
  Total deposit volumes per brand.

- `deposit_totals_by_brand_month.sql`  
  Monthly deposit totals by brand.

- `jetbahis_deposits_2day_window_sample.sql`  
  Smaller 2-day sample window for hands-on debugging.

- `ftd_windows_user_level.sql`  
  User-level FTD (First-Time Deposit) windows and timing.

- `ltv_summary_by_brand.sql`  
  Early LTV summary per brand (links deposit totals and registration cohorts).

- `registration_baseline_reg_success_ftd.sql`  
  Registrations linked to FTDs at a baseline level.

### original/

Contains original formulations used while iterating.

---

## 03_ga4_behavior_events

**Focus:** GA4 behaviour events, counts, and exploration across brands.

**Core tables:**

Various GA4 datasets, e.g.

- `analytics_479167499.events_*`
- `analytics_298828340.events_*`
- (and other `analytics_*` datasets)

### Curated queries

- `ga4_active_users_diagnostic.sql`  
  Diagnostic breakdown of `activeUsers` across events / time.

- `ga4_event_counts_overall.sql`  
  `event_name`-level counts and distinct users.

- `ga4_daily_event_counts_intobet.sql`  
  Daily event counts for Intobet property.

- `ga4_hourly_event_counts_intobet.sql`  
  Hourly breakdown for Intobet (short windows).

- `ga4_event_param_frequency.sql`  
  How frequently each event param appears.

- `ga4_event_param_key_value_flattened.sql`  
  Flattened view of event parameters (wide shape).

- `ga4_event_schema_explorer.sql`  
  Generic query to explore the GA4 schema.

- `ga4_event_key_inventory.sql`  
  Inventory of parameter keys per `event_name` (schema map).

- `ga4_device_os_distribution.sql`  
  OS / device splits (desktop / mobile / OS types).

- `ga4_distinct_interaction_events.sql`  
  Distinct “interaction” events and counts.

- `ga4_engagement_time_breakdown.sql`  
  Engagement time metrics (e.g. `engagement_time_msec`).

- `ga4_interaction_event_details.sql`  
  Detailed view of key interaction events (props, device, etc.).

- `ga4_page_load_time_vs_page_view.sql`  
  Compare page load timings against `page_view` counts.

- `ga4_page_view_debug.sql`  
  Debug view of `page_view` events (raw properties visible).

- `ga4_registration_event_patterns.sql`  
  Registration-related events from GA4 perspective.

- `ga4_session_start_debug.sql`  
  Debug sessions: `session_start` events and IDs.

- `ga4_users_vs_players.sql`  
  Cross-comparison of GA4 users vs AVOS players.

- `ga4_visit_length_zero_seconds.sql`  
  Special case visits with 0 seconds length (quality flag).

- `ga4_forgot_password_events.sql`  
  Slice of forgot-password behaviour from GA4.

- `ga4_event_vs_user_frequency.sql`  
  Event vs user frequency distributions.

- `ga4_active_vs_new_users.sql`  
  Combined look at `activeUsers` vs `newUsers` by event/time.

### original/

Raw/historical versions where needed.

---

## 04_ga4_avos_matching

**Focus:** joining GA4 to AVOS / Site ODS, mapping players to GA4 users and ensuring alignment.

### Curated queries

- `ga4_avos_event_level_join_preview.sql`  
  Event-level preview of GA4 ↔ AVOS joins.

- `ga4_avos_multi_brand_sanity_join.sql`  
  Sanity check join across multiple brands / GA4 properties.

- `ga4_avos_player_id_mapping.sql`  
  Player-ID mapping between GA4 and AVOS identifiers.

- `ga4_avos_registration_alignment.sql`  
  Registration alignment between the two systems.

- `ga4_avos_user_mapping_sample.sql`  
  Small sample mapping users with GA4 identifiers.

- `ga4_missing_player_id_check.sql`  
  Missing player ID detections.

### original/

Early versions of the mappings.

---

## 05_experiments_abtests

**Focus:** A/B test-related queries, exposure & conversion checks.

### Curated queries

- `abtest_conversion_comparison.sql`  
  Baseline conversion comparison between variants.

- `abtest_exposure_summary.sql`  
  Exposure counts / coverage across variants.

- `abtest_traffic_split_check.sql`  
  Traffic split sanity checks (e.g. 50/50, 90/10).

### original/

Prior versions of the above.

---

## 06_diagnostics_data_quality

**Focus:** data quality, anomalies, mapping gaps, and consistency.

### Curated queries

- `missing_player_id_check.sql`  
  Check for missing `player_id` in critical tables.

- `missing_registration_fields.sql`  
  Registration records with important fields missing (e.g. country, DOB).

- `country_mapping_issues.sql`  
  Inconsistent / unmapped country codes.

- `session_count_anomalies.sql`  
  Users/players with impossible or suspicious session counts.

### original/

Diagnostic versions with more verbose outputs.

---

## ga4_reg  *(GA4 Registration & Funnels)*

**Focus:** registration funnel work in GA4 and reg + deposit links.  
(This directory name is `ga4_reg` – it contains the reg-funnel queries you added.)

### Curated queries

- `analytics_298828340_event_structure_overview.sql`  
  Structure/volume overview for Betroad GA4 property.

- `analytics_298828340_reg_events_overview.sql`  
  Registration-related events for Betroad (`event_name` + counts).

- `analytics_479167499_monthly_reg_funnel.sql`  
  Monthly registration funnel summary for the `analytics_479167499` property.

- `analytics_271552729_debug_registration_events_20251101.sql`  
  Jetbahis registration debug for a specific date (including `player_id` / step / country).

- `rexbet_email_verification_daily_funnel.sql`  
  Daily reg funnel & error metrics for Rexbet email verification experiment.

- `hitpot_registration_deposit_daily_funnel.sql`  
  HITPOT: combined registration + deposit + FTD funnel per day.

- `reg_auth_session_deposit_journey_per_player.sql`  
  Site ODS journey from registration → auth → session → deposit, per player.

### original/

Mirror of the above queries as originally written.

---

## 99_misc_exports

**Focus:** exports, samples, and ad-hoc one-offs that are still useful.

### Curated queries

- `compare_property_ids_across_datasets.sql`  
  Compare property IDs across datasets (consistency check).

- `event_param_debug_any_event.sql`  
  Generic param debug query for any GA4 event.

- `export_deposit_raw_flattened.sql`  
  Export flattened deposit data for external tools.

- `export_error_logs_sample.sql`  
  Sample of error logs with the most relevant fields.

- `export_registration_full_dump.sql`  
  Full registration dump for external analysis / snapshots.

- `export_user_id_email_list.sql`  
  Export `user_id` + email combinations.

- `sample_10k_events_any_table.sql`  
  Template query: sample 10k rows from any GA4 `events_*` table.

- `adhoc_player_deposits_lookup.sql`  
  Parameterised lookup of deposit totals for a list of `player_id`s.

### original/

Where present, contains the raw / un-parameterised versions (e.g. with hard-coded lists).

---

## How to Use This Library

1. **Start with a folder** matching your question:

   - “Why are logins failing?” → `01_authentication_login/`  
   - “What’s happening with deposits?” → `02_deposits_ftd_ltv/`  
   - “What does GA4 see?” → `03_ga4_behavior_events/` or `ga4_reg/`  
   - “Is something broken?” → `06_diagnostics_data_quality/`

2. **Use the curated version** as your working base.  
   These are cleaned and safe to adapt.

3. **Drop into `original/`** if you ever need to:
   - Recreate an exact historical run  
   - Find an old hack  
   - See the thought process before refactoring

4. **New work in 2026+**
   - Prefer adding new queries to the existing folders.  
   - If a new theme emerges (e.g. `provider_realtime`, `marketing_utm`), create a `07_*` folder, etc.
