-- QUERY_NAME: ga4_avos_registration_alignment
-- THEME: ga4_avos_matching
-- PURPOSE: Compare registration attempts captured in GA4 vs actual AVOS registrations.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4_regs AS (
  SELECT DISTINCT
    SAFE_CAST((SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') AS INT64) AS player_id
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE event_name IN ('registration', 'registration_submit', 'registration_error')
),

avos_regs AS (
  SELECT DISTINCT user_id AS player_id
  FROM `nabuminds.site_ods.avos_player_registration`
)

SELECT
  CASE
    WHEN ga4.player_id IS NULL THEN 'ga4_missing_player_id'
    WHEN ga4.player_id IN (SELECT player_id FROM avos_regs) THEN 'match'
    ELSE 'no_avos_record'
  END AS alignment_status,
  COUNT(*) AS count
FROM ga4_regs ga4
GROUP BY alignment_status;
