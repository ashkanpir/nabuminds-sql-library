-- QUERY_NAME: ltv_summary_by_brand
-- THEME: deposits_ftd_ltv
-- PURPOSE: Calculate basic LTV metrics by brand.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per brand
-- STATUS: draft

SELECT
    business_unit_name AS brand,
    COUNT(DISTINCT user_id) AS depositors,
    SUM(amount) AS total_value,
    AVG(amount) AS avg_deposit,
    APPROX_QUANTILES(amount, 10)[OFFSET(5)] AS median_deposit,
    MAX(amount) AS max_deposit
FROM `nabuminds.site_ods.avos_player_deposits`
GROUP BY brand
ORDER BY total_value DESC;
