-- try_to_smallint: a whole number reads, a word comes back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('123', 'smallint') THEN CAST(concat('123') AS SMALLINT) END AS number
, CASE WHEN pg_input_is_valid('abc', 'smallint') THEN CAST(concat('abc') AS SMALLINT) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248