-- nth_value: the second lightest freight shipped to France, next to each order.
SELECT
  o.order_id
, o.freight
, nth_value(o.freight, 2) OVER ( ORDER BY o.freight NULLS LAST, o.order_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS second_lightest
FROM
 orders o
WHERE
  o.ship_country = 'France'