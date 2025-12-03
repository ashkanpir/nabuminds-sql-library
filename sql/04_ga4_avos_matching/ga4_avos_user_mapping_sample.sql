-- QUERY_NAME: ga4_avos_user_mapping_sample
-- THEME: ga4_avos_matching
-- PURPOSE: Sample raw GA4 rows with extracted player_id for quick inspection.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    event_name,
    user_pseudo_id,
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') AS player_id
FROM `nabuminds.${DATASET_ID}.events_*`
ORDER BY ts DESC
LIMIT 500;
