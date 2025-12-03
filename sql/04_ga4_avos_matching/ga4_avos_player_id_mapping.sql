-- QUERY_NAME: ga4_avos_player_id_mapping
-- THEME: ga4_avos_matching
-- PURPOSE: Check consistency of player_id between GA4 and AVOS registration tables.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4 AS (
    SELECT
        user_pseudo_id,
        SAFE_CAST((SELECT value.string_value 
                    FROM UNNEST(user_properties) 
                    WHERE key = 'player_id') AS INT64) AS player_id
    FROM `nabuminds.${DATASET_ID}.events_*`
),

avos AS (
    SELECT DISTINCT
        user_id AS avos_user_id
    FROM `nabuminds.site_ods.avos_player_registration`
)

SELECT
    ga4.user_pseudo_id,
    ga4.player_id,
    CASE
        WHEN player_id IS NULL THEN 'missing_in_ga4'
        WHEN player_id NOT IN (SELECT avos_user_id FROM avos) THEN 'id_not_in_avos'
        ELSE 'match'
    END AS status
FROM ga4
ORDER BY status, user_pseudo_id;
