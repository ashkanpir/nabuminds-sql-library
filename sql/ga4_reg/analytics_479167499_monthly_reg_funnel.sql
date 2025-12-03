WITH base AS (
  SELECT
    PARSE_DATE('%Y%m%d', event_date) AS day,
    event_name
  FROM `nabuminds.analytics_479167499.events_*`
  WHERE event_name IN (
    'registration',
    'registration_submit',
    'reg_form_submit',
    'reg_form_next',
    'registration_form_start',
    'registration_error'
  )
)

SELECT
  FORMAT_DATE('%Y-%m', day) AS year_month,
  COUNTIF(event_name = 'registration') AS reg_success_events,
  COUNTIF(event_name = 'registration_error') AS reg_error_events,
  COUNT(*) AS all_reg_funnel_events
FROM base
GROUP BY year_month
ORDER BY year_month;
