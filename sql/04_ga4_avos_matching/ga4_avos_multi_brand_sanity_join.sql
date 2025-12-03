-- QUERY_NAME: ga4_avos_multi_brand_sanity_join
-- THEME: ga4_avos_matching
-- PURPOSE: Validate player ID consistency across multiple GA4 datasets.
-- STATUS: stable

WITH datasets AS (
    SELECT 'analytics_479167499' AS dataset, 'Jetbahis' AS brand UNION ALL
    SELECT 'analytics_476027509', 'Intobet' UNION ALL
    SELECT 'analytics_271552729', 'Winnit'
),

ga4 AS (
    SELECT
        d.brand,
        SAFE_CAST((SELECT value.string_value 
                    FROM UNNEST(e.user_properties) WHERE key = 'player_id') AS INT64) AS player_id
    FROM datasets d
    JOIN `nabuminds.` || d.dataset || `.events_*` e
      ON TRUE
    GROUP BY brand, player_id
),

avos AS (
    SELECT DISTINCT user_id AS player_id
    FROM `nabuminds.site_ods.avos_player_registration`
)

SELECT
    brand,
    player_id,
    CASE WHEN player_id IN (SELECT player_id FROM avos) THEN 'match'
         WHEN player_id IS NULL THEN 'ga4_missing'
         ELSE 'no_avos_record'
    END AS status
FROM ga4
ORDER BY brand, status;
