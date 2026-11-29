-- atan2: the angle in radians of the point (unit price, quantity) of each order line.
SELECT
  od.order_id
, od.product_id
, round(ATN2(od.quantity, od.unit_price), 4) AS angle
FROM
 order_details od
ORDER BY
  od.order_id ASC
, od.product_id ASC
OFFSET 0 ROWS FETCH NEXT 20 ROWS ONLY