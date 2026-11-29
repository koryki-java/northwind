-- try_to_float: a number with a fraction reads, a word comes back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('3.5', 'double precision') THEN CAST(concat('3.5') AS FLOAT) END AS number
, CASE WHEN pg_input_is_valid('abc', 'double precision') THEN CAST(concat('abc') AS FLOAT) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248