-- to_utc(value, 'Zone'): the inverse of at_zone -- read value as a wall-clock in the named zone and
-- return the model-zone wall-clock value (docs/TEMPORAL.md "Time zones"). Named to_utc because the model
-- zone defaults to UTC. nr 1 only (interpret 2024-06-01 09:00 as New York wall-clock, unambiguous).
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.ts_diff_base AS base
, (CASE WHEN CONVERT_TIMEZONE('UTC', 'America/New_York', DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base))) = c.ts_diff_base THEN DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base)) ELSE CONVERT_TIMEZONE('America/New_York', 'UTC', c.ts_diff_base) END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1