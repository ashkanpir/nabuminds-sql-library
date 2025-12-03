-- QUERY_NAME: auth_failures_by_credential_type
-- THEME: authentication_login
-- PURPOSE: Count authentication failures by credential_type to see which login methods are most error-prone.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per credential_type
-- STATUS: draft
-- NOTES: Previously "Failure by Credential Type.sql".

SELECT 
    credential_type, 
    COUNT(*) AS failure_count
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
GROUP BY credential_type
ORDER BY failure_count DESC;
