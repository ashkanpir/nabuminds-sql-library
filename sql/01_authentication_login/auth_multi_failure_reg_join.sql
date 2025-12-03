-- QUERY_NAME: auth_multi_failure_reg_join
-- THEME: authentication_login
-- PURPOSE: Join users with multiple authentication failures to their registration data.
-- STATUS: curated

WITH failed AS (
  SELECT user_id, COUNT(*) AS fail_count
  FROM `nabuminds.site_ods.avos_authentication`
  WHERE authentication_status = 'FAILURE'
  GROUP BY user_id
  HAVING COUNT(*) > 1
)
SELECT
  f.user_id,
  f.fail_count,
  r.registered_at,
  r.business_unit_name
FROM failed f
LEFT JOIN `nabuminds.site_ods.avos_player_registration` r
ON f.user_id = r.user_id
ORDER BY f.fail_count DESC;
