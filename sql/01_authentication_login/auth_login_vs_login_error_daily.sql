-- QUERY_NAME: auth_login_vs_login_error_daily
-- THEME: authentication_login
-- PURPOSE: Compare daily login counts vs login_error counts for a GA4 property.
-- PRIMARY_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per day per event_name
-- STATUS: draft
-- NOTES: Replace DATASET_ID with your target GA4 dataset when running.

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    DATE(TIMESTAMP_MICROS(event_timestamp)) AS event_date,
    event_name,
    COUNT(*) AS event_count
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name IN ('login', 'login_error')
GROUP BY event_date, event_name
ORDER BY event_date, event_name;
