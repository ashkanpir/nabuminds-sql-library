-- QUERY_NAME: ga4_engagement_time_breakdown
-- THEME: ga4_behavior_events
-- PURPOSE: Summarise engagement_time_msec by user and day.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    DATE(TIMESTAMP_MICROS(event_timestamp)) AS dt,
    user_pseudo_id,
    SUM((SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'engagement_time_msec')) AS total_engagement_ms
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'user_engagement'
GROUP BY dt, user_pseudo_id
ORDER BY dt DESC;
