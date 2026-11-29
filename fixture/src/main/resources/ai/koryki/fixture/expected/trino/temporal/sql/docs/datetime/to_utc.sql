-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CAST(with_timezone((CAST(with_timezone(c.ts_diff_base, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_diff_base THEN (CAST(with_timezone(c.ts_diff_base, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(with_timezone(c.ts_diff_base, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) AS as_utc
FROM
 check_temporal c