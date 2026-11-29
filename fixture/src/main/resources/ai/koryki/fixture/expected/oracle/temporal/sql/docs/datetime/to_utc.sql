-- to_utc: read a zoned wall-clock value and return it in UTC.
SELECT
  SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.ts_diff_base, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_diff_base THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.ts_diff_base + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) AS as_utc
FROM
 check_temporal c