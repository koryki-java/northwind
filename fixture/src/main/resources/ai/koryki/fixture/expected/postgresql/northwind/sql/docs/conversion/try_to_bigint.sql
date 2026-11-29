-- try_to_bigint: a number too large for an integer reads fine, a word comes back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('9000000000', 'bigint') THEN CAST(concat('9000000000') AS BIGINT) END AS large
, CASE WHEN pg_input_is_valid('abc', 'bigint') THEN CAST(concat('abc') AS BIGINT) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248