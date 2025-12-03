-- QUERY_NAME: export_user_id_email_list
-- THEME: misc_exports
-- PURPOSE: Export user_id + email for CRM/Support usage.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
  user_pseudo_id,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'user_id') AS user_id,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'email') AS email
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'registration'
QUALIFY user_id IS NOT NULL
ORDER BY user_id DESC;
