-- last_value: the heaviest freight shipped to France, next to each order.
SELECT
  o.order_id
, o.freight
, last_value(o.freight) OVER ( ORDER BY o.freight NULLS LAST, o.order_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS heaviest
FROM
 orders o
WHERE
  o.ship_country = 'France'