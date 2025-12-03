-- QUERY_NAME: deposit_match_kpis_by_provider
-- THEME: deposits_ftd_ltv
-- PURPOSE: Compute KPIs for deposit-match performance by provider under 10m and 30m windows.
-- PRIMARY_TABLES:
--   - deposit_match_enriched_10m_30m (derived CTE)
-- GRAIN: 1 row per provider per window
-- STATUS: draft

WITH enriched AS (
  SELECT *
  FROM `PROJECT_ID.DATASET.deposit_match_enriched_10m_30m`  -- replace when using permanent table
)

SELECT
  ga4_provider AS provider,
  match_window,
  COUNT(*) AS matched_events,
  COUNT(DISTINCT user_id) AS unique_users
FROM enriched
WHERE match_window IN ('match_10m', 'match_30m')
GROUP BY provider, match_window
ORDER BY provider, match_window;
