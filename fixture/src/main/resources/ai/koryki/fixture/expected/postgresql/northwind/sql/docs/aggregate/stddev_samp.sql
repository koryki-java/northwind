-- stddev_samp: how much the unit prices of each category scatter around their average (sample form).
SELECT
  c.category_name
, round(CAST(stddev_samp(p.unit_price) AS numeric), 2) AS price_spread
FROM
 products p
  INNER JOIN categories c ON
   p.category_id = c.category_id
GROUP BY
  c.category_name
ORDER BY
  c.category_name ASC