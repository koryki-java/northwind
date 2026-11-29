-- degrees: pi radians are 180 degrees.
SELECT
  o.order_id
, round(DEGREES(CAST(pi() AS FLOAT)), 4) AS half_turn
FROM
 orders o
ORDER BY
  o.order_id ASC
OFFSET 0 ROWS FETCH NEXT 20 ROWS ONLY