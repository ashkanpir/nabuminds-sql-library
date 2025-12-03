-- QUERY_NAME: deposit_match_enriched_10m_30m
-- THEME: deposits_ftd_ltv
-- PURPOSE: Enrich GA4 deposit events with AVOS deposits using 10-minute and 30-minute windows.
-- PRIMARY_TABLES:
--   - nabuminds.analytics_*.events_*
--   - nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per GA4 deposit event (with potential matches)
-- STATUS: draft

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4 AS (
  SELECT
    user_id,
    brand AS brand_param,
    TIMESTAMP_MICROS(event_timestamp) AS ga4_ts,
    event_name,
    amount AS ga4_amount,
    provider AS ga4_provider,
    currency AS ga4_currency
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE event_name IN ('deposit_initiated', 'deposit_success', 'deposit_failed')
),

avos AS (
  SELECT
    user_id,
    business_unit_name AS brand,
    amount AS avos_amount,
    provider_name AS avos_provider,
    currency AS avos_currency,
    ingested_at AS avos_ts
  FROM `nabuminds.site_ods.avos_player_deposits`
)

SELECT
    ga4.*,
    avos.avos_amount,
    avos.avos_provider,
    avos.avos_currency,
    avos.avos_ts,
    TIMESTAMP_DIFF(avos.avos_ts, ga4.ga4_ts, SECOND) AS diff_seconds,
    CASE 
        WHEN ABS(TIMESTAMP_DIFF(avos.avos_ts, ga4.ga4_ts, MINUTE)) <= 10 THEN 'match_10m'
        WHEN ABS(TIMESTAMP_DIFF(avos.avos_ts, ga4.ga4_ts, MINUTE)) <= 30 THEN 'match_30m'
        ELSE 'no_match'
    END AS match_window
FROM ga4
LEFT JOIN avos
  ON ga4.user_id = avos.user_id
  AND ga4.brand_param = avos.brand
ORDER BY ga4.ga4_ts DESC;
