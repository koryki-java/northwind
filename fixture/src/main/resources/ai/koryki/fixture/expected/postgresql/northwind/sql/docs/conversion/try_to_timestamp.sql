-- try_to_timestamp: an ISO timestamp reads, a plain word comes back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('2024-01-15 10:30:00', 'timestamp') THEN CAST(concat('2024-01-15 10:30:00') AS TIMESTAMP) END AS valid
, CASE WHEN pg_input_is_valid('abc', 'timestamp') THEN CAST(concat('abc') AS TIMESTAMP) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248