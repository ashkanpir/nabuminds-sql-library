-- QUERY_NAME: auth_param_key_value_scan
-- THEME: authentication_login
-- PURPOSE: Inspect keys and values associated with authentication events.
-- STATUS: curated

DECLARE DATASET_ID STRING DEFAULT 'analytics_374934400';

SELECT DISTINCT
  event_name,
  p.key AS param_key,
  p.value.string_value AS param_string,
  p.value.int_value AS param_int,
  p.value.double_value AS param_double
FROM `nabuminds.${DATASET_ID}.events_*`,
UNNEST(event_params) AS p
WHERE event_name IN ('login','login_submit','login_error')
ORDER BY event_name, param_key;
