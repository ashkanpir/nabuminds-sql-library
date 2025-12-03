-- QUERY_NAME: auth_session_only_users
-- THEME: authentication_login
-- PURPOSE: Identify users who have authentication/registration events but never had a valid session in AVOS.
-- PRIMARY_TABLES: nabuminds.site_ods.avos_authentication,
--                 nabuminds.site_ods.avos_player_registration,
--                 nabuminds.site_ods.avos_session
-- GRAIN: 1 row per user_id
-- STATUS: draft

WITH auth_users AS (
    SELECT DISTINCT user_id
    FROM `nabuminds.site_ods.avos_authentication`
),

reg_users AS (
    SELECT DISTINCT user_id
    FROM `nabuminds.site_ods.avos_player_registration`
),

session_users AS (
    SELECT DISTINCT user_id
    FROM `nabuminds.site_ods.avos_session`
),

combined AS (
    SELECT user_id FROM auth_users
    UNION DISTINCT SELECT user_id FROM reg_users
)

SELECT 
    user_id
FROM combined
WHERE user_id NOT IN (SELECT user_id FROM session_users);
