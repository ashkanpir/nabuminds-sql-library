-- QUERY_NAME: ga4_distinct_interaction_events
-- THEME: ga4_behavior_events
-- PURPOSE: List all event names that relate to user interaction (button clicks, input, UI interactions).
-- PRIMARY_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per event_name
-- STATUS: draft

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT DISTINCT event_name
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name LIKE '%click%'
   OR event_name LIKE '%input%'
   OR event_name LIKE '%interaction%'
ORDER BY event_name;
