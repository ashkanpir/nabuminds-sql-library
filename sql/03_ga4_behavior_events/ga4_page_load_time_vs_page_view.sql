-- QUERY_NAME: ga4_page_load_time_vs_page_view
-- THEME: ga4_behavior_events
-- PURPOSE: Compare page_view and page_load_time counts & users.
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH pv AS (
    SELECT
        DATE(TIMESTAMP_MICROS(event_timestamp)) AS dt,
        COUNT(*) AS page_view_events,
        COUNT(DISTINCT user_pseudo_id) AS page_view_users
    FROM `nabuminds.${DATASET_ID}.events_*`
    WHERE event_name = 'page_view'
    GROUP BY dt
),
plt AS (
    SELECT
        DATE(TIMESTAMP_MICROS(event_timestamp)) AS dt,
        COUNT(*) AS load_time_events,
        COUNT(DISTINCT user_pseudo_id) AS load_time_users
    FROM `nabuminds.${DATASET_ID}.events_*`
    WHERE event_name = 'page_load_time'
    GROUP BY dt
)

SELECT
    COALESCE(pv.dt, plt.dt) AS event_date,
    pv.page_view_events,
    pv.page_view_users,
    plt.load_time_events,
    plt.load_time_users
FROM pv
FULL OUTER JOIN plt ON pv.dt = plt.dt
ORDER BY event_date DESC;
