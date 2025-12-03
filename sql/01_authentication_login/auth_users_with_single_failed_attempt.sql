-- QUERY_NAME: auth_users_with_single_failed_attempt
-- THEME: authentication_login
-- PURPOSE: Identify users who had exactly one failed login attempt.
-- PRIMARY_TABLE: nabuminds.site_ods.avos_authentication
-- GRAIN: 1 row per user_id
-- STATUS: draft
-- NOTES: Previously “Users with a SINGLE Failed Login Attempts(_1) 2024--_.sql”.

WITH failed AS (
    SELECT user_id
    FROM `nabuminds.site_ods.avos_authentication`
    WHERE authentication_status = 'FAILURE'
)
SELECT 
    user_id
FROM failed
GROUP BY user_id
HAVING COUNT(*) = 1;
