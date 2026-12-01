-- today: the current date.
SELECT
  CAST(timezone('UTC', statement_timestamp()) AS DATE) AS todays_date
FROM
 orders o