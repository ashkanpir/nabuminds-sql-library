-- EXPLORE REG → LOGIN → DEPOSIT JOURNEY PER PLAYER

DECLARE p_bu_id STRING DEFAULT 'ee5cdc34-f0f3-4b8d-aac2-da24f2d804ce';  -- business_unit_id for brand
DECLARE p_start DATE  DEFAULT '2025-09-01';
DECLARE p_end   DATE  DEFAULT '2025-09-30';

-- 1) Registrations
WITH regs AS (
  SELECT
    pr.player_id,
    pr.business_unit_id,
    pr.registered_date
  FROM `nabuminds.site_ods.avos_player_registration` pr
  WHERE pr.business_unit_id = p_bu_id
    AND DATE(pr.registered_date) BETWEEN p_start AND p_end
),

-- 2) First successful authentication
auth_first AS (
  SELECT
    a.user_id AS player_id,
    a.business_unit_id,
    MIN(a.ingested_at) AS first_auth_time
  FROM `nabuminds.site_ods.avos_authentication` a
  WHERE a.business_unit_id = p_bu_id
    AND a.authentication_status = 'SUCCESS'
  GROUP BY a.user_id, a.business_unit_id
),

-- 3) First session
sess_first AS (
  SELECT
    s.player_id,
    s.business_unit_id,
    MIN(s.session_start) AS first_session_start
  FROM `nabuminds.site_ods.avos_session` s
  WHERE s.business_unit_id = p_bu_id
  GROUP BY s.player_id, s.business_unit_id
),

-- 4) First deposit attempt (any status)
dep_first_any AS (
  SELECT
    d.player_id,
    d.business_unit_id,
    MIN(d.date_created) AS first_deposit_time_any
  FROM `nabuminds.site_ods.avos_player_deposits` d
  WHERE d.business_unit_id = p_bu_id
    AND d.payment_type = 'DEPOSIT'
  GROUP BY d.player_id, d.business_unit_id
),

-- 5) First successful deposit
dep_first_success AS (
  SELECT
    d.player_id,
    d.business_unit_id,
    MIN(d.date_created) AS first_deposit_time_success
  FROM `nabuminds.site_ods.avos_player_deposits` d
  WHERE d.business_unit_id = p_bu_id
    AND d.payment_type = 'DEPOSIT'
    AND d.payment_status = 'CAPTURED'
  GROUP BY d.player_id, d.business_unit_id
)

SELECT
  r.player_id,
  r.business_unit_id,
  r.registered_date,

  af.first_auth_time,
  sf.first_session_start,
  d_any.first_deposit_time_any,
  d_succ.first_deposit_time_success,

  TIMESTAMP_DIFF(af.first_auth_time, r.registered_date, SECOND) AS secs_to_first_auth,
  TIMESTAMP_DIFF(sf.first_session_start, r.registered_date, SECOND) AS secs_to_first_session,
  TIMESTAMP_DIFF(d_any.first_deposit_time_any, r.registered_date, SECOND) AS secs_to_first_deposit_any,
  TIMESTAMP_DIFF(d_succ.first_deposit_time_success, r.registered_date, SECOND) AS secs_to_first_deposit_success,

  CASE
    WHEN d_any.first_deposit_time_any IS NOT NULL
         AND d_any.first_deposit_time_any <= r.registered_date + INTERVAL 24 HOUR
    THEN 1 ELSE 0 END AS has_deposit_within_24h,

  CASE
    WHEN d_any.first_deposit_time_any IS NOT NULL
         AND d_any.first_deposit_time_any <= r.registered_date + INTERVAL 7 DAY
    THEN 1 ELSE 0 END AS has_deposit_within_7d,

  CASE 
    WHEN d_any.first_deposit_time_any IS NOT NULL
    THEN 1 ELSE 0 END AS has_any_deposit_after_reg

FROM regs r
LEFT JOIN auth_first        af ON af.player_id = r.player_id
LEFT JOIN sess_first        sf ON sf.player_id = r.player_id
LEFT JOIN dep_first_any   d_any ON d_any.player_id = r.player_id
LEFT JOIN dep_first_success d_succ ON d_succ.player_id = r.player_id
ORDER BY r.registered_date, r.player_id
LIMIT 1000;
