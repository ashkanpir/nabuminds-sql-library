-- QUERY_NAME: ga4_event_counts_overall
-- THEME: ga4_behavior_events
-- PURPOSE: Count all events and unique users for each distinct event_name in a GA4 dataset.
-- PRIMARY_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per event_name
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    event_name,
    COUNT(*) AS event_count,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `nabuminds.${DATASET_ID}.events_*`
GROUP BY event_name
ORDER BY event_count DESC;
