-- try_to_date: an ISO date reads; a day the calendar does not have and a plain word come back blank.
SELECT
  o.order_id
, TO_DATE('2024-01-15' DEFAULT NULL ON CONVERSION ERROR, 'YYYY-MM-DD') AS valid
, TO_DATE('2024-02-30' DEFAULT NULL ON CONVERSION ERROR, 'YYYY-MM-DD') AS no_such_day
, TO_DATE('abc' DEFAULT NULL ON CONVERSION ERROR, 'YYYY-MM-DD') AS word
FROM
 orders o
WHERE
  o.order_id = 10248