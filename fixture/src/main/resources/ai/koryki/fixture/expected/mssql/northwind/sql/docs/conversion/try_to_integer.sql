-- try_to_integer: the postal codes that are whole numbers; the others come back blank instead of failing the query.
SELECT
  c.customer_id
, c.postal_code
, TRY_CAST(ROUND(TRY_CAST(c.postal_code AS FLOAT), 0) AS INT) AS postal_number
FROM
 customers c
ORDER BY
  c.customer_id ASC