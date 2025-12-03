-- QUERY_NAME: auth_userid_playerid_inconsistency_check
-- THEME: authentication_login
-- PURPOSE: Check inconsistencies between user_id and player_id fields.
-- STATUS: curated

SELECT
  user_id,
  player_id,
  CASE
    WHEN user_id = player_id THEN 'match'
    WHEN player_id IS NULL THEN 'missing_player_id'
    ELSE 'mismatch'
  END AS status
FROM `nabuminds.site_ods.avos_authentication`
ORDER BY status, user_id;
