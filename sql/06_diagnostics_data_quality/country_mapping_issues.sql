-- QUERY_NAME: country_mapping_issues
-- THEME: diagnostics_data_quality
-- PURPOSE: Detect invalid or unknown country codes in user properties.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  country,
  COUNT(DISTINCT user_pseudo_id) AS affected_users
FROM (
  SELECT
    user_pseudo_id,
    (SELECT value.string_value
     FROM UNNEST(user_properties)
     WHERE key = 'country') AS country
  FROM `nabuminds.${DATASET_ID}.events_*`
)
WHERE country IS NULL
   OR country NOT IN (
      'TR','BR','MX','CL','AR','CO','PE','EC','VE','UY','PY','BO','CR','DO','GT','HN','NI','PA','SV','ES','PT'
   )
GROUP BY country
ORDER BY affected_users DESC;
