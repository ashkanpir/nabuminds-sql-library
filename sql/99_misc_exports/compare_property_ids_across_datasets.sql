-- QUERY_NAME: compare_property_ids_across_datasets
-- THEME: misc_exports
-- PURPOSE: Compare GA4 property IDs across multiple analytics_xxx datasets.
-- STATUS: stable

SELECT
  dataset_id,
  COUNT(*) AS total_events
FROM (
  SELECT
    _TABLE_SUFFIX AS table_suffix,
    REGEXP_EXTRACT(_TABLE_SUFFIX, r'events_(.*)') AS day,
    REGEXP_EXTRACT(_TABLE_PREFIX, r'analytics_(.*)') AS dataset_id
  FROM `nabuminds.analytics_*.*`
)
GROUP BY dataset_id
ORDER BY dataset_id;
