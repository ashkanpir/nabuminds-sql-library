-- QUERY_NAME: ga4_event_param_frequency
-- THEME: ga4_behavior_events
-- PURPOSE: Count how frequently each event parameter appears.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    p.key AS param_key,
    COUNT(*) AS occurrences
FROM `nabuminds.${DATASET_ID}.events_*`,
UNNEST(event_params) AS p
GROUP BY param_key
ORDER BY occurrences DESC;
