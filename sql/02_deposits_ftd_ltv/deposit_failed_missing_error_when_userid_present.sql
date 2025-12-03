-- QUERY_NAME: deposit_failed_missing_error_when_userid_present
-- THEME: deposits_ftd_ltv
-- PURPOSE: Identify deposit_failed events where user_id is present but error info is missing.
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
       WHERE p.key LIKE '%error%' OR p.key IN ('message', 'description', 'reason')
       LIMIT 1) AS error_param
  FROM `nabuminds.analytics_271552729.events_*`
  WHERE event_name = 'deposit_failed'
)

SELECT *
FROM events
WHERE user_id IS NOT NULL
  AND error_param IS NULL
ORDER BY ts DESC;
