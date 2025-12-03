-- QUERY_NAME: auth_errors_window_sample
-- THEME: authentication_login
-- PURPOSE: Quick sample of authentication-related GA4 errors.
-- STATUS: curated

DECLARE DATASET_ID STRING DEFAULT 'analytics_374934400';

SELECT
  event_name,
  TIMESTAMP_MICROS(event_timestamp) AS ts,
  user_pseudo_id
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name IN ('login', 'login_submit', 'login_error', 'authentication_error')
ORDER BY ts DESC;
