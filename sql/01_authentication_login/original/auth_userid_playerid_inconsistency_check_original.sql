SELECT
  user_id,
  player_id
FROM `nabuminds.site_ods.avos_authentication`
WHERE user_id != player_id
   OR player_id IS NULL;
