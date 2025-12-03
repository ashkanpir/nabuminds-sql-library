WITH failed AS (
  SELECT user_id, COUNT(*) AS c
  FROM `nabuminds.site_ods.avos_authentication`
  WHERE authentication_status='FAILURE'
  GROUP BY user_id
  HAVING COUNT(*) > 1
)
SELECT *
FROM failed
INNER JOIN `nabuminds.site_ods.avos_player_registration`
USING (user_id);
