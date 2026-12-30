-- cume_dist: the share of orders to France that were no heavier in freight than this one.
SELECT
  o.order_id
, o.freight
, round(cume_dist() OVER ( ORDER BY CASE WHEN o.freight IS NULL THEN 1 ELSE 0 END, o.freight), 4) AS freight_share
FROM
 orders o
WHERE
  o.ship_country = 'France'