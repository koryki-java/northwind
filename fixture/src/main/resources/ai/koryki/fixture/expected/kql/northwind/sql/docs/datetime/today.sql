-- today: the current date.
SELECT
  CAST(timezone('UTC', CURRENT_TIMESTAMP) AS DATE) AS todays_date
FROM
 orders o