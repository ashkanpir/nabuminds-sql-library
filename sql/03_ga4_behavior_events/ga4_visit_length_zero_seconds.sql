-- QUERY_NAME: ga4_visit_length_zero_seconds
-- THEME: ga4_behavior_events
-- PURPOSE: Identify sessions with visit_length <= 1 second (often bots or accidental landings).
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    user_pseudo_id,
    event_name,
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'session_engaged') AS engaged,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'engagement_time_msec') AS engagement_ms
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'session_start'
  AND (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'engagement_time_msec') <= 1000
ORDER BY ts DESC;
