-- try_to_timestamp: an ISO timestamp reads, a plain word comes back blank.
SELECT
  o.order_id
, TRY_CAST('2024-01-15 10:30:00' AS TIMESTAMP) AS valid
, TRY_CAST('abc' AS TIMESTAMP) AS word
FROM
 orders o
WHERE
  o.order_id = 10248