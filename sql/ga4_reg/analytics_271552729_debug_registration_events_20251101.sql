SELECT
  event_name,
  event_timestamp,
  user_pseudo_id,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'player_id') AS player_id,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'step') AS step,
  (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'amount') AS amount,
  (SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'country') AS country
FROM `nabuminds.analytics_271552729.events_20251101`
WHERE event_name IN (
  'registration',
  'registration_error',
  'reg_form_submit',
  'regsitration_form_start',
  'registation_submit'
)
LIMIT 2000;
