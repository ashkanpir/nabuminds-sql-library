-- QUERY_NAME: ga4_hourly_event_counts_intobet
-- THEME: ga4_behavior_events
-- PURPOSE: Hourly event counts for Intobet GA4 dataset.
-- PRIMARY_TABLE: nabuminds.analytics_476027509.events_*
-- GRAIN: 1 row per hour per event_name
-- STATUS: stable

SELECT
    TIMESTAMP_TRUNC(TIMESTAMP_MICROS(event_timestamp), HOUR) AS hour_ts,
    event_name,
    COUNT(*) AS event_count
FROM `nabuminds.analytics_476027509.events_*`
GROUP BY hour_ts, event_name
ORDER BY hour_ts, event_name;
