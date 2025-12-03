-- QUERY_NAME: ga4_daily_event_counts_intobet
-- THEME: ga4_behavior_events
-- PURPOSE: Daily event counts for Intobet GA4 dataset.
-- PRIMARY_TABLE: nabuminds.analytics_476027509.events_*
-- GRAIN: 1 row per date per event_name
-- STATUS: stable

SELECT
    DATE(TIMESTAMP_MICROS(event_timestamp)) AS event_date,
    event_name,
    COUNT(*) AS event_count
FROM `nabuminds.analytics_476027509.events_*`
GROUP BY event_date, event_name
ORDER BY event_date, event_name;
