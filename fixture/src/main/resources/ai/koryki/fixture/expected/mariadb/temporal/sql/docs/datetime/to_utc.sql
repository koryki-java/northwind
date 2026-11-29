-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CONVERT_TZ((CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') - INTERVAL 1 HOUR), '+00:00', 'America/New_York') = c.ts_diff_base THEN (CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') - INTERVAL 1 HOUR) ELSE CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') END) AS as_utc
FROM
 check_temporal c