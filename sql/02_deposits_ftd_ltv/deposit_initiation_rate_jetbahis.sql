-- QUERY_NAME: deposit_initiation_rate_jetbahis
-- THEME: deposits_ftd_ltv
-- PURPOSE: Calculate deposit initiation rate vs success rate for Jetbahis over the last 90 days.
-- PRIMARY_GA4_TABLE: nabuminds.analytics_479167499.events_*
-- PRIMARY_AVOS_TABLE: nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per event type
-- STATUS: draft

WITH params AS (
  SELECT
    TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY) AS start_ts
),

ga4_events AS (
  SELECT
    event_name,
    COUNT(*) AS event_count
  FROM `nabuminds.analytics_479167499.events_*`, params
  WHERE event_timestamp >= UNIX_MICROS(params.start_ts)
    AND event_name IN ('deposit_initiated', 'deposit_success', 'deposit_failed')
  GROUP BY event_name
),

avos_summary AS (
  SELECT
    'avos_deposits' AS source,
    COUNT(*) AS deposit_count
  FROM `nabuminds.site_ods.avos_player_deposits`, params
  WHERE ingested_at >= params.start_ts
)

SELECT * FROM ga4_events
UNION ALL
SELECT * FROM avos_summary;
