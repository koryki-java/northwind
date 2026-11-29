-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  (CASE WHEN CAST(FROM_TZ(CAST((CAST(FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) AS TIMESTAMP), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_diff_base THEN (CAST(FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) AS as_utc
FROM
 check_temporal c