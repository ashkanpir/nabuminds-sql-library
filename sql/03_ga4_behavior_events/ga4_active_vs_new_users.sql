-- =========================================================
-- GA4 Active vs New Users Breakdown
-- Description:
--   Compares activeUsers and newUsers by hour/event.
-- =========================================================

SELECT
  event_date,
  event_timestamp,
  event_name,
  SUM(event_count) AS total_events,
  SUM(activeUsers) AS active_users,
  SUM(newUsers) AS new_users
FROM `YOUR_GA4_DATASET.events_*`
GROUP BY
  event_date,
  event_timestamp,
  event_name
ORDER BY
  event_date DESC,
  event_timestamp DESC;
