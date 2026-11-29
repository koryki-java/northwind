-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CAST(((CAST(DATEADD(HOUR, -1, CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) = c.ts_diff_base THEN DATEADD(HOUR, -1, CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) ELSE CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2) END) AS as_utc
FROM
 check_temporal c