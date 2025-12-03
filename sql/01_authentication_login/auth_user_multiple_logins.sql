-- QUERY_NAME: auth_user_multiple_logins
-- THEME: authentication_login
-- PURPOSE: Identify users with multiple login attempts.
-- STATUS: curated

SELECT
  user_id,
  COUNT(*) AS login_attempts
FROM `nabuminds.site_ods.avos_authentication`
WHERE authentication_status = 'SUCCESS'
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY login_attempts DESC;
