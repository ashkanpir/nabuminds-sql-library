-- QUERY_NAME: ga4_missing_player_id_check
-- THEME: ga4_avos_matching
-- PURPOSE: Identify GA4 events that should contain player_id but do not.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    event_name,
    COUNT(*) AS missing_player_id_events
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name IN ('login', 'deposit_initiated', 'deposit_success', 'deposit_failed')
  AND (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') IS NULL
GROUP BY event_name
ORDER BY missing_player_id_events DESC;
