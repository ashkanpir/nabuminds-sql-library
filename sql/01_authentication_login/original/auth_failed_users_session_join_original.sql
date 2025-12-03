WITH failed AS (
  SELECT DISTINCT user_id
  FROM `nabuminds.site_ods.avos_authentication`
  WHERE authentication_status='FAILURE'
)
SELECT *
FROM failed
LEFT JOIN `nabuminds.site_ods.avos_session`
USING (user_id);
