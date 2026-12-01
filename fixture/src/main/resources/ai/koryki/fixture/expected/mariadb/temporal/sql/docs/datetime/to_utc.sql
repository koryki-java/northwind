-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CONVERT_TZ(CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00'), '+00:00', 'America/New_York') = c.ts_diff_base THEN CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') ELSE (CONVERT_TZ((c.ts_diff_base - INTERVAL 60 MINUTE), 'America/New_York', '+00:00') + INTERVAL 60 MINUTE) END) AS as_utc
FROM
 check_temporal c