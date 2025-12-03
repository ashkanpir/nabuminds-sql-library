-- QUERY_NAME: auth_failures_by_type_for_brand
-- THEME: authentication_login
-- PURPOSE: Count failures by failure_type for a specific brand.
-- STATUS: curated

SELECT
  failure_type,
  COUNT(*) AS failure_count
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
  AND business_unit_name = 'REXBET.COM'
GROUP BY failure_type
ORDER BY failure_count DESC;
