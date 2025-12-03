-- QUERY_NAME: ga4_session_start_debug
-- THEME: ga4_behavior_events
-- PURPOSE: Inspect session_start events and extract core engagement parameters.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    user_pseudo_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'engagement_time_msec') AS engagement_ms,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'session_engaged') AS is_engaged
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'session_start'
ORDER BY ts DESC;
