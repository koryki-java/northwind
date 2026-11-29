-- clock_now: the current wall-clock timestamp.
SELECT
  CAST(SWITCHOFFSET(SYSDATETIMEOFFSET(), '+00:00') AS datetime2) AS wall_clock_ts
FROM
 orders o