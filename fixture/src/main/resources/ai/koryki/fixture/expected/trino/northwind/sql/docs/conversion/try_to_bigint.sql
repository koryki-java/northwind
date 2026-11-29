-- try_to_bigint: a number too large for an integer reads fine, a word comes back blank.
SELECT
  o.order_id
, TRY_CAST('9000000000' AS BIGINT) AS large
, TRY_CAST('abc' AS BIGINT) AS word
FROM
 orders o
WHERE
  o.order_id = 10248