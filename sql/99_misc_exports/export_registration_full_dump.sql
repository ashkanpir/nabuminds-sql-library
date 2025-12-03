-- QUERY_NAME: export_registration_full_dump
-- THEME: misc_exports
-- PURPOSE: Export full registration details for debugging or enrichment.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  event_date,
  event_timestamp,
  user_pseudo_id,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'email') AS email,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'country') AS country,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'utm_campaign') AS utm_campaign,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'player_id') AS player_id
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'registration'
ORDER BY event_timestamp DESC;
