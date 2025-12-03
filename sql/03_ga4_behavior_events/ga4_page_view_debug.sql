-- QUERY_NAME: ga4_page_view_debug
-- THEME: ga4_behavior_events
-- PURPOSE: Debug page_view events with URL, page title, and referrer details.
-- STATUS: stable

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

SELECT
    TIMESTAMP_MICROS(event_timestamp) AS ts,
    user_pseudo_id,
    (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'page_location') AS page_location,
    (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'page_referrer') AS page_referrer,
    (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'page_title') AS page_title
FROM `nabuminds.${DATASET_ID}.events_*`
WHERE event_name = 'page_view'
ORDER BY ts DESC;
