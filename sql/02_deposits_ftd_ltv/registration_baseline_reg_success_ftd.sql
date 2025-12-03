-- QUERY_NAME: registration_baseline_reg_success_ftd
-- THEME: deposits_ftd_ltv
-- PURPOSE: Baseline rates for registration success + conversion to FTD.
-- PRIMARY_TABLES:
--   - nabuminds.site_ods.avos_player_registration
--   - nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per brand
-- STATUS: draft

WITH regs AS (
    SELECT
        user_id,
        business_unit_name AS brand,
        registered_at,
        registration_status
    FROM `nabuminds.site_ods.avos_player_registration`
),

ftd AS (
    SELECT
        user_id,
        MIN(ingested_at) AS ftd_ts
    FROM `nabuminds.site_ods.avos_player_deposits`
    GROUP BY user_id
)

SELECT
    r.brand,
    COUNT(*) AS registration_count,
    COUNTIF(registration_status = 'SUCCESS') AS registration_success_count,
    COUNT(DISTINCT f.user_id) AS ftd_users,
    COUNTIF(f.user_id IS NOT NULL) / COUNT(*) AS reg_to_ftd_rate
FROM regs r
LEFT JOIN ftd f ON r.user_id = f.user_id
GROUP BY brand
ORDER BY reg_to_ftd_rate DESC;
