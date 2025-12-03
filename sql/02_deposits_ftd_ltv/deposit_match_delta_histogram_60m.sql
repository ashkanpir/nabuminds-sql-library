-- QUERY_NAME: deposit_match_delta_histogram_60m
-- THEME: deposits_ftd_ltv
-- PURPOSE: Produce histogram of GA4 vs AVOS timestamp differences for matched deposits (window: 60 minutes).
-- PRIMARY_TABLES: 
--   - deposit_match_enriched_10m_30m
-- STATUS: diagnostic

WITH enriched AS (
  SELECT
    ga4_ts,
    avos_ts,
    ABS(TIMESTAMP_DIFF(avos_ts, ga4_ts, MINUTE)) AS diff_mins
  FROM `PROJECT_ID.DATASET.deposit_match_enriched_10m_30m`
  WHERE match_window != 'no_match'
)

SELECT
  FLOOR(diff_mins / 5) * 5 AS bucket_5min,
  COUNT(*) AS event_count
FROM enriched
WHERE diff_mins <= 60
GROUP BY bucket_5min
ORDER BY bucket_5min;
