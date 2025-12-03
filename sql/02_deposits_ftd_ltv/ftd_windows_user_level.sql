-- QUERY_NAME: ftd_windows_user_level
-- THEME: deposits_ftd_ltv
-- PURPOSE: Calculate time differences between registration and FTD for each user.
-- PRIMARY_TABLES:
--   - nabuminds.site_ods.avos_player_registration
--   - nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per FTD user
-- STATUS: stable

WITH reg AS (
    SELECT 
        user_id,
        registered_at
    FROM `nabuminds.site_ods.avos_player_registration`
),

ftd AS (
    SELECT
        user_id,
        MIN(ingested_at) AS ftd_ts,
        MIN(amount) AS ftd_amount
    FROM `nabuminds.site_ods.avos_player_deposits`
    GROUP BY user_id
)

SELECT
    r.user_id,
    registered_at,
    ftd_ts,
    ftd_amount,
    TIMESTAMP_DIFF(ftd_ts, registered_at, MINUTE) AS minutes_to_ftd,
    TIMESTAMP_DIFF(ftd_ts, registered_at, HOUR) AS hours_to_ftd,
    TIMESTAMP_DIFF(ftd_ts, registered_at, DAY) AS days_to_ftd
FROM reg r
JOIN ftd ON r.user_id = ftd.user_id
ORDER BY minutes_to_ftd;
