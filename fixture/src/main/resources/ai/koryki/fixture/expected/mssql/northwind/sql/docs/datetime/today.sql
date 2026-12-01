-- today: the current date.
SELECT
  CAST(CAST(SWITCHOFFSET(SYSDATETIMEOFFSET(), '+00:00') AS datetime2) AS DATE) AS todays_date
FROM
 orders o