-- try_to_date: an ISO date reads; a day the calendar does not have and a plain word come back blank.
SELECT
  o.order_id
, CASE WHEN pg_input_is_valid('2024-01-15', 'date') THEN CAST(concat('2024-01-15') AS DATE) END AS valid
, CASE WHEN pg_input_is_valid('2024-02-30', 'date') THEN CAST(concat('2024-02-30') AS DATE) END AS no_such_day
, CASE WHEN pg_input_is_valid('abc', 'date') THEN CAST(concat('abc') AS DATE) END AS word
FROM
 orders o
WHERE
  o.order_id = 10248