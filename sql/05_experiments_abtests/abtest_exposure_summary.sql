-- QUERY_NAME: abtest_exposure_summary
-- THEME: experiments_abtests
-- PURPOSE: Summarise how many users were exposed to each experiment variant.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    (SELECT value.string_value FROM UNNEST(user_properties)
        WHERE key = 'experiment_id') AS experiment_id,
    (SELECT value.string_value FROM UNNEST(user_properties)
        WHERE key = 'experiment_variant') AS variant,
    COUNT(*) AS exposures,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name IN ('session_start', 'page_view')
  AND EXISTS (
        SELECT * FROM UNNEST(user_properties) 
        WHERE key = 'experiment_id'
  )
GROUP BY experiment_id, variant
ORDER BY experiment_id, exposures DESC;
