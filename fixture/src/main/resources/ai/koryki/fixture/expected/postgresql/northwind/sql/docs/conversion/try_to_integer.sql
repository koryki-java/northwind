-- try_to_integer: the postal codes that are whole numbers; the others come back blank instead of failing the query.
SELECT
  c.customer_id
, c.postal_code
, CASE WHEN pg_input_is_valid(c.postal_code, 'integer') THEN CAST(concat(c.postal_code) AS INTEGER) END AS postal_number
FROM
 customers c
ORDER BY
  c.customer_id ASC