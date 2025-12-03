-- QUERY_NAME: ga4_forgot_password_events
-- THEME: ga4_behavior_events
-- PURPOSE: Count all password reset–related events and extract relevant parameters.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    event_name,
    user_pseudo_id,
    (SELECT p.value.string_value FROM UNNEST(event_params) p WHERE key = 'method' LIMIT 1) AS method,
    (SELECT p.value.string_value FROM UNNEST(event_params) p WHERE key = 'step' LIMIT 1) AS step,
    (SELECT p.value.string_value FROM UNNEST(event_params) p WHERE key = 'status' LIMIT 1) AS status
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name LIKE '%forgot%'
   OR event_name LIKE '%password%'
ORDER BY ts DESC;
