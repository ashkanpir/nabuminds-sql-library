SELECT
  user_id,
  COUNT(*) AS c
FROM `nabuminds.site_ods.avos_authentication`
GROUP BY user_id
HAVING COUNT(*) > 1;
