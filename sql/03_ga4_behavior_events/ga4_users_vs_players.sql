-- QUERY_NAME: ga4_users_vs_players
-- THEME: ga4_behavior_events
-- PURPOSE: Identify users in GA4 who match or do not match AVOS players.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH ga4 AS (
    SELECT DISTINCT
        user_pseudo_id AS ga4_user,
        SAFE_CAST((SELECT value.string_value FROM UNNEST(user_properties) WHERE key = 'player_id') AS INT64) AS player_id
    FROM `nabuminds.${DATASET_ID}.events_*`
),

avos AS (
    SELECT DISTINCT user_id AS avos_player
    FROM `nabuminds.site_ods.avos_player_registration`
)

SELECT
    ga4_user,
    player_id,
    CASE 
        WHEN player_id IN (SELECT avos_player FROM avos) THEN 'match'
        WHEN player_id IS NULL THEN 'no_player_id'
        ELSE 'id_not_in_avos'
    END AS status
FROM ga4;
