-- QUERY_NAME: export_deposit_raw_flattened
-- THEME: misc_exports
-- PURPOSE: Export raw deposit events with key identifiers in flat structure.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  event_timestamp,
  user_pseudo_id,
  (SELECT value.int_value    FROM UNNEST(event_params) WHERE key = 'amount') AS amount,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'currency') AS currency,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'provider') AS provider,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'player_id') AS player_id
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'deposit_success'
ORDER BY event_timestamp DESC;
