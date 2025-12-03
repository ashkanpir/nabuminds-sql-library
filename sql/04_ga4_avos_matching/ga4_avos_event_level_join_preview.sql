-- QUERY_NAME: ga4_avos_event_level_join_preview
-- THEME: ga4_avos_matching
-- PURPOSE: Preview how GA4 events join to AVOS users at the event level.
-- STATUS: preview

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4 AS (
  SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    event_name,
    SAFE_CAST((SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') AS INT64) AS player_id
  FROM `nabuminds.${DATASET_ID}.events_*`
),

avos AS (
  SELECT
    user_id,
    registered_at,
    business_unit_name
  FROM `nabuminds.site_ods.avos_player_registration`
)

SELECT
  ga4.ts,
  ga4.event_name,
  ga4.player_id,
  avos.business_unit_name AS brand,
  avos.registered_at
FROM ga4
LEFT JOIN avos ON ga4.player_id = avos.user_id
ORDER BY ts DESC
LIMIT 500;
