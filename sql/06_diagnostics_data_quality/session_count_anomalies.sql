-- QUERY_NAME: session_count_anomalies
-- THEME: diagnostics_data_quality
-- PURPOSE: Detect sudden spikes/drops in session counts by hour.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  event_date,
  event_timestamp,
  FORMAT_TIMESTAMP('%Y-%m-%d %H:00:00', TIMESTAMP_MICROS(event_timestamp)) AS hour,
  COUNT(*) AS session_starts
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'session_start'
GROUP BY event_date, event_timestamp
ORDER BY hour DESC;
