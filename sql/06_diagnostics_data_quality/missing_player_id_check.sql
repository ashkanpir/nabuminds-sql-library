-- QUERY_NAME: missing_player_id_check
-- THEME: diagnostics_data_quality
-- PURPOSE: Detect events missing player_id when it should be present.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  event_date,
  event_name,
  COUNT(*) AS events_missing_player_id
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE NOT EXISTS (
  SELECT *
  FROM UNNEST(event_params)
  WHERE key = 'player_id'
)
AND event_name IN ('registration', 'deposit_success', 'login')
GROUP BY event_date, event_name
ORDER BY event_date DESC, event_name;
