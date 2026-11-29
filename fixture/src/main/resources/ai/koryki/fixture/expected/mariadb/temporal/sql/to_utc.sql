-- to_utc(value, 'Zone'): the inverse of at_zone -- read value as a wall-clock in the named zone and
-- return the model-zone wall-clock value (docs/TEMPORAL.md "Time zones"). Named to_utc because the model
-- zone defaults to UTC. nr 1 only (interpret 2024-06-01 09:00 as New York wall-clock, unambiguous).
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.ts_diff_base AS base
, (CASE WHEN CONVERT_TZ(((CASE WHEN CONVERT_TZ(CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00'), '+00:00', 'America/New_York') = c.ts_diff_base THEN CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') ELSE (CONVERT_TZ((c.ts_diff_base - INTERVAL 60 MINUTE), 'America/New_York', '+00:00') + INTERVAL 60 MINUTE) END) - INTERVAL 1 HOUR), '+00:00', 'America/New_York') = c.ts_diff_base THEN ((CASE WHEN CONVERT_TZ(CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00'), '+00:00', 'America/New_York') = c.ts_diff_base THEN CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') ELSE (CONVERT_TZ((c.ts_diff_base - INTERVAL 60 MINUTE), 'America/New_York', '+00:00') + INTERVAL 60 MINUTE) END) - INTERVAL 1 HOUR) ELSE (CASE WHEN CONVERT_TZ(CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00'), '+00:00', 'America/New_York') = c.ts_diff_base THEN CONVERT_TZ(c.ts_diff_base, 'America/New_York', '+00:00') ELSE (CONVERT_TZ((c.ts_diff_base - INTERVAL 60 MINUTE), 'America/New_York', '+00:00') + INTERVAL 60 MINUTE) END) END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1