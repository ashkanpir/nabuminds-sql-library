-- QUERY_NAME: ga4_active_users_diagnostic
-- THEME: ga4_behavior_events
-- PURPOSE: Inspect activeUsers metric vs actual event counts.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    DATE(TIMESTAMP_MICROS(event_timestamp)) AS dt,
    COUNT(DISTINCT user_pseudo_id) AS observed_users,
    SUM(IF(event_name = 'user_engagement', 1, 0)) AS engagement_events
FROM `nabuminds.${DATASET_ID}.events_*`
GROUP BY dt
ORDER BY dt DESC;
