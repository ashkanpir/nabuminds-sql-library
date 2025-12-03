-- QUERY_NAME: auth_failures_by_country
-- THEME: authentication_login
-- PURPOSE: Rank countries by volume of authentication failures.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per country
-- STATUS: draft
-- NOTES: Previously "Failure by Country.sql". Can be filtered to a date range if needed.

SELECT 
    country, 
    COUNT(*) AS failure_count
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
GROUP BY country
ORDER BY failure_count DESC;
