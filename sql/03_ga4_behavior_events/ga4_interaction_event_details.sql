-- QUERY_NAME: ga4_interaction_event_details
-- THEME: ga4_behavior_events
-- PURPOSE: Display user interaction events with details extracted from event_params.
-- PRIMARY_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per event
-- STATUS: draft

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    event_name,
    user_pseudo_id,
    (SELECT p.value.string_value FROM UNNEST(event_params) p WHERE p.key = 'interaction_type' LIMIT 1) AS interaction_type,
    (SELECT p.value.string_value FROM UNNEST(event_params) p WHERE p.key = 'element' LIMIT 1) AS element_name
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name LIKE '%interaction%'
   OR event_name LIKE '%click%'
ORDER BY ts DESC;
