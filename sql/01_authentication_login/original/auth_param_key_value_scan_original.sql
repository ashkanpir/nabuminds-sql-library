SELECT DISTINCT
  event_name,
  param.key,
  param.value.string_value,
  param.value.int_value,
  param.value.double_value
FROM `nabuminds.analytics_374934400.events_*`,
UNNEST(event_params) AS param
ORDER BY event_name, param.key;
