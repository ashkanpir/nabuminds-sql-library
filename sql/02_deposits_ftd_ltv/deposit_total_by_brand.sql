-- QUERY_NAME: deposit_totals_by_brand
-- THEME: deposits_ftd_ltv
-- PURPOSE: Calculate total deposit amounts by brand.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per brand
-- STATUS: stable

SELECT
    business_unit_name AS brand,
    SUM(amount) AS total_deposits,
    COUNT(*) AS deposit_count,
    COUNT(DISTINCT user_id) AS unique_depositors
FROM `nabuminds.site_ods.avos_player_deposits`
GROUP BY brand
ORDER BY total_deposits DESC;
