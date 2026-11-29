-- degrees: pi radians are 180 degrees.
SELECT
  o.order_id
, round(CAST(degrees(pi()) AS numeric), 4) AS half_turn
FROM
 orders o
ORDER BY
  o.order_id ASC
FETCH FIRST 20 ROWS ONLY