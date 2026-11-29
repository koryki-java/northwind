-- today: the current date.
SELECT
  CAST(CONVERT_TZ(CURRENT_TIMESTAMP, @@session.time_zone, '+00:00') AS DATE) AS todays_date
FROM
 orders o