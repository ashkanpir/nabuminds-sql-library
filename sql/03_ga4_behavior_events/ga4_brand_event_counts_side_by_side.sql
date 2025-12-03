-- QUERY_NAME: ga4_brand_event_counts_side_by_side
-- THEME: ga4_behavior_events
-- PURPOSE: Compare event frequencies across brands by scanning all GA4 datasets.
-- STATUS: draft

WITH datasets AS (
    SELECT 'analytics_479167499' AS dataset, 'Jetbahis' AS brand UNION ALL
    SELECT 'analytics_476027509', 'Intobet' UNION ALL
    SELECT 'analytics_271552729', 'Winnit'
)

SELECT
    d.brand,
    e.event_name,
    COUNT(*) AS event_count
FROM datasets d
JOIN `nabuminds.` || d.dataset || `.events_*` e
ON TRUE
GROUP BY brand, event_name
ORDER BY brand, event_count DESC;
