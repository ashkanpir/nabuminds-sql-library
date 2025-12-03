-- Find ALL registration-related events with regex

SELECT
  event_name,
  COUNT(*) AS event_count,
  COUNT(DISTINCT user_pseudo_id) AS distinct_users,
  -- Show date range to understand recency
  MIN(PARSE_DATE('%Y%m%d', event_date)) AS earliest_date,
  MAX(PARSE_DATE('%Y%m%d', event_date)) AS latest_date
FROM `nabuminds.analytics_298828340.events_*`
WHERE _TABLE_SUFFIX BETWEEN FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 6 WEEK))
  AND FORMAT_DATE('%Y%m%d', DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY))
  AND REGEXP_CONTAINS(LOWER(event_name), r'reg|sign')  -- catch registration, signup, etc.
GROUP BY event_name
ORDER BY event_count DESC;
