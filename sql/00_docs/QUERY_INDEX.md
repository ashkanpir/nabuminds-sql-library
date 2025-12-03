# 📚 Nabuminds SQL Library — Query Index

A structured, browsable index of all SQL queries in this repository.  
Queries are grouped by theme for clarity and fast navigation.

---

## 01 — Authentication & Login  
Location: `sql/01_authentication_login/`

- **auth_failure_rate_by_type.sql** — Failure rates grouped by type  
- **auth_failure_summary_special_status.sql** — Summary of special-case auth failures  
- **auth_failures_120d_by_failure_type_brand.sql** — Long-range (120-day) failure analysis  
- **auth_failures_by_country.sql** — Login failures by user country  
- **auth_failures_by_credential_type.sql** — Failures segmented by credential method  
- **auth_failures_null_credential_by_type.sql** — Null credential failures  
- **auth_login_vs_login_error_daily.sql** — Daily login vs failure comparison  
- **auth_session_only_users.sql** — Users who only generated session events  
- **auth_status_intobet_ga4.sql** — Intobet-focused auth performance  
- **auth_users_with_single_failed_attempt.sql** — Users with exactly one failed login attempt  

---

## 02 — Deposits, FTD, LTV  
Location: `sql/02_deposits_ftd_ltv/`

- **deposit_event_key_inventory.sql** — Deposit event structure reference  
- **deposit_initiation_rate_jetbahis.sql** — Deposit initiation analysis (Jetbahis)  
- **deposit_match_enriched_10m_30m.sql** — Enriched match logic for 10m/30m windows  
- **deposit_match_flattened_24h.sql** — Flattened 24-hour deposit match  
- **deposit_match_kpis_by_provider.sql** — Provider-level KPIs  
- **deposit_provider_leaderboard_6h_10m_30m.sql** — Leaderboard across multiple windows  
- **deposit_total_by_brand.sql** — Total deposit count by brand  
- **deposit_totals_by_brand_month.sql** — Monthly totals  
- **deposit_match_delta_histogram_60m.sql** — Delta histogram for 60-minute windows  
- **ftd_windows_user_level.sql** — User-level FTD windows  
- **jetbahis_deposits_2day_window_sample.sql** — Windowed Jetbahis sample  
- **ltv_summary_by_brand.sql** — Lifetime value summaries per brand  
- **registration_baseline_reg_success_ftd.sql** — Baseline reg->FTD success  

---

## 03 — GA4 Behaviour Events  
Location: `sql/03_ga4_behavior_events/`

- **ga4_avos_user_overlap_sample.sql**  
- **ga4_brand_event_counts_side_by_side.sql**  
- **ga4_daily_event_counts_intobet.sql**  
- **ga4_device_os_distribution.sql**  
- **ga4_distinct_interaction_events.sql**  
- **ga4_engagement_time_breakdown.sql**  
- **ga4_event_counts_overall.sql**  
- **ga4_event_param_frequency.sql**  
- **ga4_event_param_key_value_flattened.sql**  
- **ga4_event_schema_explorer.sql**  
- **ga4_event_vs_user_frequency.sql**  
- **ga4_forget_password_events.sql**  
- **ga4_hourly_event_counts_intobet.sql**  
- **ga4_interaction_event_details.sql**  
- **ga4_page_load_time_vs_page_view.sql**  
- **ga4_page_view_debug.sql**  
- **ga4_registration_event_patterns.sql**  
- **ga4_session_start_debug.sql**  
- **ga4_users_vs_players.sql**  
- **ga4_visit_length_zero_seconds.sql**

---

## 04 — GA4 ↔ AVOS Matching  
Location: `sql/04_ga4_avos_matching/`

- **ga4_avos_event_level_join_preview.sql** — Event-level join preview  
- **ga4_avos_multi_brand_sanity_join.sql** — Multi-brand join sanity check  
- **ga4_avos_player_id_mapping.sql** — GA4 ↔ AVOS user mapping  
- **ga4_avos_registration_alignment.sql** — Registration alignment  
- **ga4_avos_user_mapping_sample.sql** — Mapping sample  
- **ga4_missing_player_id_check.sql** — Missing ID crosscheck  

---

## 05 — Experiments & A/B Tests  
Location: `sql/05_experiments_abtests/`

- **abtest_exposure_summary.sql** — Variant exposure distribution  
- **abtest_conversion_comparison.sql** — Conversion rate by variant  
- **abtest_traffic_split_check.sql** — Experiment traffic validation  

---

## 06 — Diagnostics & Data Quality  
Location: `sql/06_diagnostics_data_quality/`

- **missing_player_id_check.sql** — Missing player IDs in key events  
- **missing_registration_fields.sql** — Missing registration metadata  
- **session_count_anomalies.sql** — Hourly session spikes/drops  
- **country_mapping_issues.sql** — Invalid/unknown country codes  

---

## 99 — Miscellaneous Exports  
Location: `sql/99_misc_exports/`

- **export_user_id_email_list.sql**  
- **export_registration_full_dump.sql**  
- **export_deposit_raw_flattened.sql**  
- **export_error_logs_sample.sql**  
- **event_param_debug_any_event.sql**  
- **sample_10k_events_any_table.sql**  
- **compare_property_ids_across_datasets.sql**  

---

# 📘 Note: 
  Nothing yet!!!
