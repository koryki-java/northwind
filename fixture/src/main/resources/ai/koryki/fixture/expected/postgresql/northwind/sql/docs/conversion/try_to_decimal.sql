-- try_to_decimal: a number that fits reads, a word comes back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('12.5', 'numeric(6,2)') THEN CAST(concat('12.5') AS DECIMAL(6, 2)) END AS number
, CASE WHEN pg_input_is_valid('abc', 'numeric(6,2)') THEN CAST(concat('abc') AS DECIMAL(6, 2)) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248