-- today: the current date.
SELECT
  TRUNC(CAST((CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS TIMESTAMP)) AS todays_date
FROM
 orders o