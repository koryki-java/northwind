-- try_to_decimal: a number that fits reads, a word comes back blank.
SELECT
  o.order_id
, TRY_CAST('12.5' AS DECIMAL(6, 2)) AS number
, TRY_CAST('abc' AS DECIMAL(6, 2)) AS word
FROM
 orders o
WHERE
  o.order_id = 10248