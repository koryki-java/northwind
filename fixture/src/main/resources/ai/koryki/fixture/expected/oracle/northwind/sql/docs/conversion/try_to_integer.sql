-- try_to_integer: the postal codes that are whole numbers; the others come back blank instead of failing the query.
SELECT
  c.customer_id
, c.postal_code
, CAST(c.postal_code AS INTEGER DEFAULT NULL ON CONVERSION ERROR) AS postal_number
FROM
 customers c
ORDER BY
  c.customer_id ASC