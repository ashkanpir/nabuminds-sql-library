-- QUERY_NAME: deposit_provider_leaderboard_6h_10m_30m
-- THEME: deposits_ftd_ltv
-- PURPOSE: Rank providers by matched deposit performance across 6h, 10m, and 30m windows.
-- PRIMARY_TABLES:
--   - deposit_match_enriched_10m_30m (derived CTE)
-- GRAIN: 1 row per provider per match_window
-- STATUS: draft

WITH enriched AS (
  SELECT *
  FROM `PROJECT_ID.DATASET.deposit_match_enriched_10m_30m`  -- replace as needed
),

windowed AS (
  SELECT
    ga4_provider AS provider,
    user_id,
    match_window,
    ga4_ts,
    avos_ts,
    ABS(TIMESTAMP_DIFF(avos_ts, ga4_ts, MINUTE)) AS diff_mins
  FROM enriched
)

SELECT
  provider,
  match_window,
  COUNT(*) AS event_count,
  COUNT(DISTINCT user_id) AS unique_users,
  ROUND(AVG(diff_mins), 2) AS avg_time_delta
FROM windowed
WHERE match_window IN ('match_10m', 'match_30m')
GROUP BY provider, match_window
ORDER BY provider, match_window;
