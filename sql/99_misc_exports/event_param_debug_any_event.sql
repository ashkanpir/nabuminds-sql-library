-- QUERY_NAME: event_param_debug_any_event
-- THEME: misc_exports
-- PURPOSE: Explore all event params of any given event_name.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';
DECLARE TARGET_EVENT STRING DEFAULT 'registration';

SELECT
  event_name,
  param.key AS param_name,
  param.value.string_value AS string_value,
  param.value.int_value AS int_value,
  param.value.float_value AS float_value,
  param.value.double_value AS double_value
FROM `nabuminds.${DATASET_ID}.events_*`,
UNNEST(event_params) AS param
WHERE event_name = TARGET_EVENT
ORDER BY param_name;
