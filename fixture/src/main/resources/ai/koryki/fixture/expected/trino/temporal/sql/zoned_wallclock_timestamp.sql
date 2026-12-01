-- wall-clock(zone) TIMESTAMP storage: a column declared in a named zone, converted declared-zone ->
-- model zone at the storage boundary (docs/TEMPORAL.md). KQL stays zone-free; the conversion is the
-- engine's job. Only unambiguous instants (nr 1,2) are asserted here; the DST fall-back overlap hour
-- (nr 3,4) is read as its first occurrence on every engine, which the live ModelZoneContract asserts.
-- SQLite has no time-zone database, so wall-clock(zone) is impossible there and is permanently skipped.
SELECT
  (CASE WHEN CAST(with_timezone((CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN (CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) AS ts_new_york
, (CASE WHEN CAST(with_timezone((CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN (CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) + INTERVAL '1' HOUR AS ts_new_york_plus1h
, (CASE WHEN CAST(with_timezone((CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN (CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(with_timezone(c.ts_new_york, 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) - INTERVAL '1' HOUR AS ts_new_york_minus1h
FROM
 check_temporal c
WHERE
  c.nr <= 2