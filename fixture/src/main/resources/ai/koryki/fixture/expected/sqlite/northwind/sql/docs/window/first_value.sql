-- first_value: the lightest freight shipped to France, next to each order.
SELECT
  o.order_id
, o.freight
, first_value(o.freight) OVER ( ORDER BY o.freight NULLS LAST, o.order_id) AS lightest
FROM
 orders o
WHERE
  o.ship_country = 'France'