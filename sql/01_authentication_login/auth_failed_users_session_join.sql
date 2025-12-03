-- QUERY_NAME: auth_failed_users_session_join
-- THEME: authentication_login
-- PURPOSE: Join users with failed auth attempts to their session history.
-- STATUS: curated

WITH failed AS (
  SELECT DISTINCT user_id
  FROM `nabuminds.site_ods.avos_authentication`
  WHERE authentication_status = 'FAILURE'
)
SELECT
  f.user_id,
  s.session_id,
  s.session_start,
  s.session_end
FROM failed f
LEFT JOIN `nabuminds.site_ods.avos_session` s
ON f.user_id = s.user_id
ORDER BY f.user_id, s.session_start DESC;
