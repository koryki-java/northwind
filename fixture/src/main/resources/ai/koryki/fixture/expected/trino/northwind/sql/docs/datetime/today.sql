-- today: the current date.
SELECT
  CAST(CAST(CURRENT_TIMESTAMP AT TIME ZONE 'UTC' AS TIMESTAMP) AS DATE) AS todays_date
FROM
 orders o