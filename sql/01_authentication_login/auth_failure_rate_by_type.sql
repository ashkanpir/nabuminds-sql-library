-- QUERY_NAME: auth_failure_rate_by_type
-- THEME: authentication_login
-- PURPOSE: Show how authentication failures are distributed by failure_type across all brands.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per failure_type
-- STATUS: stable
-- NOTES: Previously "Authentication Failure Rate.sql". Filters to authentication_status = 'FAILURE'.

SELECT 
    failure_type, 
    COUNT(*) AS failure_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 
        2
    ) AS failure_percentage
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
GROUP BY failure_type
ORDER BY failure_count DESC;
