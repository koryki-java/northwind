-- to_utc(value, 'Zone'): the inverse of at_zone -- read value as a wall-clock in the named zone and
-- return the model-zone wall-clock value (docs/TEMPORAL.md "Time zones"). Named to_utc because the model
-- zone defaults to UTC. nr 1 only (interpret 2024-06-01 09:00 as New York wall-clock, unambiguous).
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.ts_diff_base AS base
, (CASE WHEN CAST(((CAST(DATEADD(HOUR, -1, CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) = c.ts_diff_base THEN DATEADD(HOUR, -1, CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) ELSE CAST(((CAST(c.ts_diff_base AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2) END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1