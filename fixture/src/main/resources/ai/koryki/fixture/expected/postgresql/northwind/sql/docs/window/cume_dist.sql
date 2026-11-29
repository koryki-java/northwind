-- cume_dist: the share of orders to France that were no heavier in freight than this one.
SELECT
  o.order_id
, o.freight
, round(CAST(cume_dist() OVER ( ORDER BY o.freight) AS numeric), 4) AS freight_share
FROM
 orders o
WHERE
  o.ship_country = 'France'