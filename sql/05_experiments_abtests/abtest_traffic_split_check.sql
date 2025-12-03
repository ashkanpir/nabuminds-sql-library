-- QUERY_NAME: abtest_traffic_split_check
-- THEME: experiments_abtests
-- PURPOSE: Verify that traffic split into experiment variants is balanced.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'experiment_id') AS experiment_id,
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'experiment_variant') AS variant,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'session_start'
  AND EXISTS (
      SELECT * FROM UNNEST(user_properties) WHERE key = 'experiment_variant'
  )
GROUP BY experiment_id, variant
ORDER BY experiment_id, unique_users DESC;
