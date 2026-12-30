-- approx_count_distinct: roughly how many different customers ordered from each of three ship countries. The count is a sketch, exact for a handful of values and within a few percent for millions.
SELECT
  o.ship_country
, approx_count_distinct(o.customer_id) AS customers
FROM
 orders o
WHERE
  o.ship_country IN ('Argentina', 'Austria', 'Belgium')
GROUP BY
  o.ship_country
ORDER BY
  CASE WHEN o.ship_country IS NULL THEN 1 ELSE 0 END, o.ship_country ASC