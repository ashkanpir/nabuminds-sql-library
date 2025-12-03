-- =========================================================
-- GA4 Event Key Inventory
-- Description:
--   Lists all event names and their distinct parameter keys
--   across the entire GA4 dataset.
-- =========================================================

WITH events AS (
  SELECT
    event_name,
    ep.key AS param_key
  FROM `YOUR_GA4_DATASET.events_*`,
  UNNEST(event_params) AS ep
)

SELECT
  event_name,
  ARRAY_AGG(DISTINCT param_key ORDER BY param_key) AS parameter_keys,
  COUNT(*) AS occurrences
FROM events
GROUP BY event_name
ORDER BY event_name;
