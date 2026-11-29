-- stddev_pop: the same spread, treating the products as the whole population rather than a sample.
SELECT
  c.category_name
, round(CAST(stddev_pop(p.unit_price) AS numeric), 2) AS price_spread
FROM
 products p
  INNER JOIN categories c ON
   p.category_id = c.category_id
GROUP BY
  c.category_name
ORDER BY
  c.category_name ASC