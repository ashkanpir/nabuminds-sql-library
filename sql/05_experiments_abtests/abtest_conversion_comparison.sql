-- QUERY_NAME: abtest_conversion_comparison
-- THEME: experiments_abtests
-- PURPOSE: Compare conversion (e.g., registration or deposit success) between variants.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH base AS (
  SELECT
    user_pseudo_id,
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'experiment_id') AS experiment_id,
    (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'experiment_variant') AS variant,
    ANY_VALUE(event_name) = 'registration_success' AS converted
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE EXISTS (
      SELECT * FROM UNNEST(user_properties)
      WHERE key = 'experiment_id'
  )
  GROUP BY user_pseudo_id, experiment_id, variant
)

SELECT
  experiment_id,
  variant,
  COUNT(*) AS users,
  SUM(converted) AS conversions,
  SAFE_DIVIDE(SUM(converted), COUNT(*)) AS conversion_rate
FROM base
GROUP BY experiment_id, variant
ORDER BY experiment_id, conversion_rate DESC;
