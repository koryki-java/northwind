-- atan2: the angle in radians of the point (unit price, quantity) of each order line.
SELECT
  od.order_id
, od.product_id
, round(CAST(atan2(od.quantity, od.unit_price) AS numeric), 4) AS angle
FROM
 order_details od
ORDER BY
  od.order_id ASC
, od.product_id ASC
FETCH FIRST 20 ROWS ONLY