-- QUERY_NAME: auth_status_intobet_ga4
-- THEME: authentication_login
-- PURPOSE: Validate authentication-related GA4 events for the Intobet property.
-- PRIMARY_TABLE: nabuminds.analytics_479167499.events_*
-- GRAIN: 1 row per event_name
-- STATUS: draft
-- NOTES: Previously “Intobet Authentication Status in GA4.sql”.

SELECT
    event_name,
    COUNT(*) AS event_count,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `nabuminds.analytics_479167499.events_*`
WHERE event_name IN ('login', 'login_submit', 'login_error')
GROUP BY event_name
ORDER BY event_count DESC;
