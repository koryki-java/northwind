-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN (((((c.ts_diff_base AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') AT TIME ZONE 'UTC') AT TIME ZONE 'America/New_York') = c.ts_diff_base THEN (((c.ts_diff_base AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') ELSE ((c.ts_diff_base AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') END) AS as_utc
FROM
 check_temporal c