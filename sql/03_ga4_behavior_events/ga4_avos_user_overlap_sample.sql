-- QUERY_NAME: ga4_avos_user_overlap_sample
-- THEME: ga4_behavior_events
-- PURPOSE: Quick sample to compare GA4 and AVOS users.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    event_name,
    user_pseudo_id,
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') AS player_id
FROM `nabuminds.${DATASET_ID}.events_*`
ORDER BY ts DESC
LIMIT 1000;
