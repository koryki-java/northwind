-- radians: 180 degrees are pi radians.
SELECT
  o.order_id
, round(RADIANS(CAST(180 AS FLOAT)), 4) AS half_turn
FROM
 orders o
ORDER BY
  o.order_id ASC
OFFSET 0 ROWS FETCH NEXT 20 ROWS ONLY