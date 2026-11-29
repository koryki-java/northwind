-- approx_percentile: the highest freight of each ship country, read as the 100th percentile.
SELECT
  o.ship_country
, round(APPROX_PERCENTILE_CONT(1) WITHIN GROUP (ORDER BY o.freight), 2) AS top_freight
FROM
 orders o
GROUP BY
  o.ship_country
ORDER BY
  o.ship_country ASC