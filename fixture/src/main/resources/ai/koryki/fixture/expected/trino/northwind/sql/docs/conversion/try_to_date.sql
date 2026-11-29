-- try_to_date: an ISO date reads; a day the calendar does not have and a plain word come back blank.
SELECT
  o.order_id
, TRY_CAST('2024-01-15' AS DATE) AS valid
, TRY_CAST('2024-02-30' AS DATE) AS no_such_day
, TRY_CAST('abc' AS DATE) AS word
FROM
 orders o
WHERE
  o.order_id = 10248