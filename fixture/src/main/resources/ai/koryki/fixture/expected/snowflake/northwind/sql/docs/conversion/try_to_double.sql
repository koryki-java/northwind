-- try_to_double: a number with a fraction reads, a word comes back blank.
SELECT
  o.order_id
, TRY_CAST('3.5' AS DOUBLE) AS number
, TRY_CAST('abc' AS DOUBLE) AS word
FROM
 orders o
WHERE
  o.order_id = 10248