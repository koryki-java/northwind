-- last_value: the heaviest freight shipped to France, next to each order.
SELECT
  o.order_id
, o.freight
, last_value(o.freight) OVER ( ORDER BY CASE WHEN o.freight IS NULL THEN 1 ELSE 0 END, o.freight, o.order_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS heaviest
FROM
 orders o
WHERE
  o.ship_country = 'France'