-- QUERY_NAME: auth_failure_summary_special_status
-- THEME: authentication_login
-- PURPOSE: Summarise authentication failures for high-impact failure types.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per failure_type
-- STATUS: draft

SELECT
    failure_type,
    COUNT(*) AS failure_count,
    COUNT(DISTINCT user_id) AS distinct_users
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'FAILURE'
  AND failure_type IN ('ACCOUNT_INACTIVE', 'ACCOUNT_HIGH_RISK', 'LOGIN_BLOCKED')
GROUP BY failure_type
ORDER BY failure_count DESC;
