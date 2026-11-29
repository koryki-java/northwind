-- var_samp: the sample variance of the unit prices of each category.
SELECT
  c.category_name
, round(CAST(var_samp(p.unit_price) AS numeric), 2) AS price_variance
FROM
 products p
  INNER JOIN categories c ON
   p.category_id = c.category_id
GROUP BY
  c.category_name
ORDER BY
  c.category_name ASC