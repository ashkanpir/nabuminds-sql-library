-- QUERY_NAME: ga4_event_schema_explorer
-- THEME: ga4_behavior_events
-- PURPOSE: Explore all event_params keys & data types used in GA4 events.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT DISTINCT
    event_name,
    p.key AS param_key,
    p.value.string_value IS NOT NULL AS has_string,
    p.value.int_value IS NOT NULL AS has_int,
    p.value.double_value IS NOT NULL AS has_double
FROM `nabuminds.${DATASET_ID}.events_*`,
UNNEST(event_params) AS p
ORDER BY event_name, param_key;
