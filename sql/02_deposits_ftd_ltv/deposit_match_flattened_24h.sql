-- QUERY_NAME: deposit_match_flattened_24h
-- THEME: deposits_ftd_ltv
-- PURPOSE: Flatten GA4 deposit events and AVOS deposit rows into a common structure for 24-hour matching analysis.
-- PRIMARY_TABLES: 
--   - nabuminds.analytics_*.events_*
--   - nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per deposit event (GA4 or AVOS)
-- STATUS: draft

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4_deposits AS (
  SELECT
    'ga4' AS source,
    event_name,
    user_id,
    brand AS brand_param,
    provider AS provider_param,
    TIMESTAMP_MICROS(event_timestamp) AS event_ts,
    amount,
    currency,
    NULL AS avos_status
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE event_name IN ('deposit_initiated', 'deposit_success', 'deposit_failed')
),

avos_deposits AS (
  SELECT
    'avos' AS source,
    'deposit_success' AS event_name,
    user_id,
    business_unit_name AS brand_param,
    provider_name AS provider_param,
    ingested_at AS event_ts,
    amount,
    currency,
    status AS avos_status
  FROM `nabuminds.site_ods.avos_player_deposits`
)

SELECT * FROM ga4_deposits
UNION ALL
SELECT * FROM avos_deposits
ORDER BY event_ts DESC;
