-- to_utc(value, 'Zone'): the inverse of at_zone -- read value as a wall-clock in the named zone and
-- return the model-zone wall-clock value (docs/TEMPORAL.md "Time zones"). Named to_utc because the model
-- zone defaults to UTC. nr 1 only (interpret 2024-06-01 09:00 as New York wall-clock, unambiguous).
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.ts_diff_base AS base
, SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.ts_diff_base, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.ts_diff_base AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_diff_base THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.ts_diff_base + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1