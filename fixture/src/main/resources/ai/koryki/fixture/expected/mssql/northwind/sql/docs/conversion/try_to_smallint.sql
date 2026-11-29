-- try_to_smallint: a whole number reads, a word comes back blank.
SELECT
  o.order_id
, TRY_CAST(ROUND(TRY_CAST('123' AS FLOAT), 0) AS SMALLINT) AS number
, TRY_CAST(ROUND(TRY_CAST('abc' AS FLOAT), 0) AS SMALLINT) AS word
FROM
 orders o
WHERE
  o.order_id = 10248