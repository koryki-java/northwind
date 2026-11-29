-- try_to_smallint: a whole number reads, a word comes back blank.
SELECT
  o.order_id
, TRY_CAST('123' AS SMALLINT) AS number
, TRY_CAST('abc' AS SMALLINT) AS word
FROM
 orders o
WHERE
  o.order_id = 10248