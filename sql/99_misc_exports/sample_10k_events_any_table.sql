-- QUERY_NAME: sample_10k_events_any_table
-- THEME: misc_exports
-- PURPOSE: Take a random 10K sample from GA4 events.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT *
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE RAND() < 0.001
LIMIT 10000;
