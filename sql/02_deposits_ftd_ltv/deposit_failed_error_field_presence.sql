-- QUERY_NAME: deposit_failed_error_field_presence
-- THEME: deposits_ftd_ltv
-- PURPOSE: Inspect GA4 deposit_failed events and whether error info is captured in params or user_properties.
-- PRIMARY_TABLE: nabuminds.analytics_271552729.events_*
-- GRAIN: 1 row per event
-- STATUS: diagnostic

WITH events AS (
  SELECT
    event_name,
    user_id,
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    (SELECT p.value.string_value 
       FROM UNNEST(event_params) p
       WHERE p.key IN ('error', 'error_message', 'description', 'reason', 'message')
       LIMIT 1) AS error_param,
    (SELECT up.value.string_value
       FROM UNNEST(user_properties) up
       WHERE up.key IN ('error', 'error_message', 'description', 'reason', 'message')
       LIMIT 1) AS error_property
  FROM `nabuminds.analytics_271552729.events_*`
  WHERE event_name = 'deposit_failed'
)

SELECT
  *,
  CASE 
    WHEN error_param IS NULL AND error_property IS NULL THEN 'no_error_info'
    ELSE 'has_error_info'
  END AS error_status
FROM events
ORDER BY ts DESC;
