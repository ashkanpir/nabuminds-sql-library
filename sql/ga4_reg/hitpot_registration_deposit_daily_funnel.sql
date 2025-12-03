-- HITPOT - Simplified Registration Baseline
-- Dual Metrics: Registration success + FTD conversion

WITH daily_funnel AS (
  SELECT
    PARSE_DATE('%Y%m%d', event_date) AS date,
    user_pseudo_id,
    
    -- Registration funnel
    MAX(CASE WHEN event_name = 'registration_form_start' THEN 1 ELSE 0 END) AS started_registration,
    MAX(CASE WHEN event_name = 'registration' THEN 1 ELSE 0 END) AS completed_registration,
    MAX(CASE WHEN event_name = 'registration_error' THEN 1 ELSE 0 END) AS registration_error,
    
    -- Deposit funnel
    MAX(CASE WHEN event_name = 'deposit_window_opened' THEN 1 ELSE 0 END) AS opened_deposit_window,
    MAX(CASE WHEN event_name = 'deposit_initiated' THEN 1 ELSE 0 END) AS initiated_deposit,
    MAX(CASE WHEN event_name = 'deposit_success' THEN 1 ELSE 0 END) AS completed_deposit,
    MAX(CASE WHEN event_name = 'FTD' THEN 1 ELSE 0 END) AS completed_ftd
    
  FROM `nabuminds.analytics_490858540.events_*`
  WHERE _TABLE_SUFFIX BETWEEN FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 6 WEEK))
    AND FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY))
  GROUP BY date, user_pseudo_id
),

daily_metrics AS (
  SELECT
    date,
    
    -- Registration metrics
    SUM(started_registration) AS users_started_reg,
    SUM(completed_registration) AS users_completed_reg,
    SUM(registration_error) AS users_with_reg_errors,
    
    -- Deposit metrics
    SUM(opened_deposit_window) AS users_opened_deposit,
    SUM(initiated_deposit) AS users_initiated_deposit,
    SUM(completed_deposit) AS users_completed_deposit,
    SUM(completed_ftd) AS users_completed_ftd
    
  FROM daily_funnel
  GROUP BY date
)

SELECT 
  date,
  users_started_reg,
  users_completed_reg,
  users_with_reg_errors,
  users_opened_deposit,
  users_initiated_deposit,
  users_completed_deposit,
  users_completed_ftd
FROM daily_metrics
ORDER BY date;
