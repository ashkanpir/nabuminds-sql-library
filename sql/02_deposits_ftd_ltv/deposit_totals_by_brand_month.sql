-- QUERY_NAME: deposit_totals_by_brand_month
-- THEME: deposits_ftd_ltv
-- PURPOSE: Monthly deposit totals and average deposit amount per brand.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_player_deposits
-- GRAIN: 1 row per brand per month
-- STATUS: stable

SELECT
    business_unit_name AS brand,
    FORMAT_TIMESTAMP('%Y-%m', ingested_at) AS deposit_month,
    SUM(amount) AS total_deposits,
    AVG(amount) AS avg_deposit_amount,
    COUNT(*) AS deposit_count,
    COUNT(DISTINCT user_id) AS unique_depositors
FROM `nabuminds.site_ods.avos_player_deposits`
GROUP BY 1, 2
ORDER BY deposit_month DESC, total_deposits DESC;
