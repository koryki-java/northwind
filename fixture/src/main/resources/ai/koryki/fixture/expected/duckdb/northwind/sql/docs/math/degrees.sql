-- degrees: pi radians are 180 degrees.
SELECT
  o.order_id
, round(degrees(pi()), 4) AS half_turn
FROM
 orders o
ORDER BY
  o.order_id ASC
FETCH FIRST 20 ROWS ONLY