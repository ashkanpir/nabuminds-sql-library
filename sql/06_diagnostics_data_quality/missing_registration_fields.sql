-- QUERY_NAME: missing_registration_fields
-- THEME: diagnostics_data_quality
-- PURPOSE: Identify registration events missing key fields.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  event_date,
  COUNTIF(email IS NULL) AS missing_email,
  COUNTIF(country IS NULL) AS missing_country,
  COUNTIF(campaign IS NULL) AS missing_campaign,
  COUNT(*) AS total
FROM (
  SELECT
    event_date,
    (SELECT value.string_value FROM UNNEST(event_params)
      WHERE key = 'email') AS email,
    (SELECT value.string_value FROM UNNEST(event_params)
      WHERE key = 'country') AS country,
    (SELECT value.string_value FROM UNNEST(event_params)
      WHERE key = 'utm_campaign') AS campaign
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE event_name = 'registration'
)
GROUP BY event_date
ORDER BY event_date DESC;
