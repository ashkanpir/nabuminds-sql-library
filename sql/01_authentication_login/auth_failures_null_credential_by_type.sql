-- QUERY_NAME: auth_failures_null_credential_by_type
-- THEME: authentication_login
-- PURPOSE: Identify failure_types where credential_type is missing, to diagnose data quality issues.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per failure_type
-- STATUS: draft
-- NOTES: Previously "Failure Type Counts.sql".

SELECT 
    failure_type,
    COUNT(*) AS null_credential_count
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
  AND credential_type IS NULL
GROUP BY failure_type
ORDER BY null_credential_count DESC;
