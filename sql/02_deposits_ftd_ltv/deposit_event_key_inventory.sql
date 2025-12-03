-- QUERY_NAME: deposit_event_key_inventory
-- THEME: deposits_ftd_ltv
-- PURPOSE: Inventory of all unique keys found in deposit-related GA4 events across event_params and user_properties.
-- PRIMARY_GA4_TABLE: nabuminds.analytics_*.events_*
-- GRAIN: 1 row per key
-- STATUS: diagnostic

DECLARE DATASET_ID STRING DEFAULT 'analytics_479167499';

WITH events AS (
  SELECT
      event_name,
      event_params,
      user_properties
  FROM `nabuminds.${DATASET_ID}.events_*`
  WHERE event_name LIKE 'deposit%'
),

event_param_keys AS (
  SELECT DISTINCT
      key AS param_key
  FROM events,
  UNNEST(event_params)
),

user_property_keys AS (
  SELECT DISTINCT
      key AS property_key
  FROM events,
  UNNEST(user_properties)
)

SELECT 
    'event_param' AS source,
    param_key AS key
FROM event_param_keys

UNION DISTINCT

SELECT
    'user_property' AS source,
    property_key AS key
FROM user_property_keys

ORDER BY key;
