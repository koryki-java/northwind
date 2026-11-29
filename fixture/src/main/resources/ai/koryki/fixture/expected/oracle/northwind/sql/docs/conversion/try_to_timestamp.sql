-- try_to_timestamp: an ISO timestamp reads, a plain word comes back blank.
SELECT
  o.order_id
, TO_TIMESTAMP('2024-01-15 10:30:00' DEFAULT NULL ON CONVERSION ERROR, 'YYYY-MM-DD HH24:MI:SS') AS valid
, TO_TIMESTAMP('abc' DEFAULT NULL ON CONVERSION ERROR, 'YYYY-MM-DD HH24:MI:SS') AS word
FROM
 orders o
WHERE
  o.order_id = 10248