-- =========================================================
-- Adhoc Player Deposit Lookup
-- Author: AshNeatPlay
-- Description:
--   Retrieves total EUR deposit volume per player.
--   Designed for debugging or case-by-case financial checks.
-- Usage:
--   Replace @player_ids with your list of player_id strings.
-- =========================================================

DECLARE player_ids ARRAY<STRING> DEFAULT [
  -- "player_id_1",
  -- "player_id_2",
  -- ...
];

SELECT
  player_id,
  SUM(transaction_amount_EUR) AS total_deposits_eur
FROM `nabuminds.site_ods.avos_player_deposits`
WHERE payment_type = 'DEPOSIT'
  AND payment_status = 'CAPTURED'
  AND player_id IN UNNEST(player_ids)
GROUP BY player_id
ORDER BY total_deposits_eur DESC;
