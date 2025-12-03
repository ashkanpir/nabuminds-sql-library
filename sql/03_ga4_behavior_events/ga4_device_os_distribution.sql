-- QUERY_NAME: ga4_device_os_distribution
-- THEME: ga4_behavior_events
-- PURPOSE: Count users by mobile operating system.
-- PRIMARY_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per device OS
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    device.operating_system AS os,
    COUNT(*) AS event_count,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `nabuminds.${DATASET_ID}.events_*`
GROUP BY os
ORDER BY unique_users DESC;
