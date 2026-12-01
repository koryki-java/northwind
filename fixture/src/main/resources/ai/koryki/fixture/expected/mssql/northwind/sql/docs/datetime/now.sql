-- now: the current timestamp.
SELECT
  CAST(SWITCHOFFSET(SYSDATETIMEOFFSET(), '+00:00') AS datetime2) AS current_ts
FROM
 orders o