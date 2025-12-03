-- QUERY_NAME: ga4_event_vs_user_frequency
-- THEME: ga4_behavior_events
-- PURPOSE: Compare how often events occur vs how many users produce them.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    event_name,
    COUNT(*) AS event_count,
    COUNT(DISTINCT user_pseudo_id) AS user_count,
    SAFE_DIVIDE(COUNT(*), COUNT(DISTINCT user_pseudo_id)) AS events_per_user
FROM `nabuminds.${DATASET_ID}.events_*`
GROUP BY event_name
ORDER BY event_count DESC;
