-- QUERY_NAME: jetbahis_deposits_2day_window_sample
-- THEME: deposits_ftd_ltv
-- PURPOSE: Extract deposit rows for Jetbahis within a 2-day investigation window.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per deposit event
-- STATUS: draft

WITH w AS (
  SELECT
    TIMESTAMP('2024-03-05 00:00:00+00') AS start_ts,
    TIMESTAMP('2024-03-06 23:59:59+00') AS end_ts
)

SELECT
    *
FROM `nabuminds.site_ods.avos_player_deposits`, w
WHERE
    business_unit_name = 'jetbahis'
    AND ingested_at BETWEEN w.start_ts AND w.end_ts
ORDER BY ingested_at DESC;
