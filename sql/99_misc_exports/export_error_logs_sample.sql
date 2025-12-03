-- QUERY_NAME: export_error_logs_sample
-- THEME: misc_exports
-- PURPOSE: Take a sample of error events for debugging.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  *
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name LIKE '%error%'
ORDER BY event_timestamp DESC
LIMIT 5000;
