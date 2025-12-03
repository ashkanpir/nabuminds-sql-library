-- QUERY_NAME: ga4_event_param_key_value_flattened
-- THEME: ga4_behavior_events
-- PURPOSE: Flatten all event param keys & values for debugging / discovery.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    event_name,
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    user_pseudo_id,
    p.key AS param_key,
    p.value.string_value AS param_string,
    p.value.int_value AS param_int,
    p.value.double_value AS param_double
FROM `nabuminds.${DATASET_ID}.events_*`,
UNNEST(event_params) AS p
ORDER BY ts DESC;
