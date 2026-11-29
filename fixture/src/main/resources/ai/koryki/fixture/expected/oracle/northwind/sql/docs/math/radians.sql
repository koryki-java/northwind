-- radians: 180 degrees are pi radians.
SELECT
  o.order_id
, round(((180) * ACOS(-1) / 180), 4) AS half_turn
FROM
 orders o
ORDER BY
  o.order_id ASC
FETCH FIRST 20 ROWS ONLY