SELECT
  c.country AS country
, count(o.order_id) AS ordercount
FROM
 customers c
  INNER JOIN orders o ON
   c.customer_id = o.customer_id
WHERE
  o.freight > (
    SELECT
      avg(x.freight) AS avg_freight
    FROM
     orders x
   )
GROUP BY
  c.country
ORDER BY
  CASE WHEN c.country IS NULL THEN 1 ELSE 0 END, c.country ASC