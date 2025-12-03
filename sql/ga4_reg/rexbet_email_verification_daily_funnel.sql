-- Baseline data for Rexbet Email Verification test

WITH daily_funnel AS (
  SELECT
    PARSE_DATE('%Y%m%d', event_date) AS date,
    
    COUNT(DISTINCT CASE 
      WHEN event_name = 'registration_form_start' 
      THEN user_pseudo_id 
    END) AS users_started,
    
    COUNT(DISTINCT CASE 
      WHEN event_name = 'reg_form_next' 
      THEN user_pseudo_id 
    END) AS users_next_step,
    
    COUNT(DISTINCT CASE 
      WHEN event_name = 'reg_form_submit' 
      THEN user_pseudo_id 
    END) AS users_submitted,
    
    COUNT(DISTINCT CASE 
      WHEN event_name = 'registration' 
      THEN user_pseudo_id 
    END) AS users_registered,
    
    COUNT(DISTINCT CASE 
      WHEN event_name = 'registration_error' 
      THEN user_pseudo_id 
    END) AS users_with_errors
    
  FROM `nabuminds.analytics_271530837.events_*`  -- Rexbet property ID
  WHERE _TABLE_SUFFIX BETWEEN FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 6 WEEK))
    AND FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY))
  GROUP BY date
)

SELECT 
  date,
  users_started,
  users_next_step,
  users_submitted,
  users_registered,
  users_with_errors,
  SAFE_DIVIDE(users_registered, users_started) AS nrc_rate,
  SAFE_DIVIDE(users_next_step, users_started) AS step1_to_step2,
  SAFE_DIVIDE(users_submitted, users_next_step) AS step2_to_submit,
  SAFE_DIVIDE(users_registered, users_submitted) AS submit_to_success,
  AVG(users_started) OVER() AS avg_daily_starts,
  AVG(SAFE_DIVIDE(users_registered, users_started)) OVER() AS avg_nrc_rate,
  STDDEV(SAFE_DIVIDE(users_registered, users_started)) OVER() AS std_dev_nrc,
  SUM(users_started) OVER() AS total_starts_6weeks,
  SUM(users_registered) OVER() AS total_registered_6weeks
FROM daily_funnel
ORDER BY date;
