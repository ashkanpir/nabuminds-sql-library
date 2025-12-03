-- QUERY_NAME: ga4_registration_event_patterns
-- THEME: ga4_behavior_events
-- PURPOSE: Identify events likely connected to registration by keyword matching.
-- STATUS: draft

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT DISTINCT event_name
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE REGEXP_CONTAINS(event_name, r'(reg|signup|register|account)')
ORDER BY event_name;
