-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CONVERT_TIMEZONE('UTC', 'America/New_York', DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base))) = c.ts_diff_base THEN DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base)) ELSE CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base) END) AS as_utc
FROM
 check_temporal c