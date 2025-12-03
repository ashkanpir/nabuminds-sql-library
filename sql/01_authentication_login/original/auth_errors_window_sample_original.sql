SELECT
  *
FROM `nabuminds.analytics_374934400.events_*`
WHERE event_name IN ('login','login_submit','login_error','authentication_error')
ORDER BY event_timestamp DESC;
