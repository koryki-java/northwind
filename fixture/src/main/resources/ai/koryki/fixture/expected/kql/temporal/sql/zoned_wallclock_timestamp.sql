-- wall-clock(zone) TIMESTAMP storage: a column declared in a named zone, converted declared-zone ->
-- model zone at the storage boundary (docs/TEMPORAL.md). KQL stays zone-free; the conversion is the
-- engine's job. Only unambiguous instants (nr 1,2) are asserted here; the DST fall-back overlap hour
-- (nr 3,4) is read as its first occurrence on every engine, which the live ModelZoneContract asserts.
-- SQLite has no time-zone database, so wall-clock(zone) is impossible there and is permanently skipped.
SELECT
  (CASE WHEN (((((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') AT TIME ZONE 'UTC') AT TIME ZONE 'America/New_York') = c.ts_new_york THEN (((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') ELSE ((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') END) AS ts_new_york
, (CASE WHEN (((((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') AT TIME ZONE 'UTC') AT TIME ZONE 'America/New_York') = c.ts_new_york THEN (((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') ELSE ((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') END) + INTERVAL '1 hour' AS ts_new_york_plus1h
, (CASE WHEN (((((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') AT TIME ZONE 'UTC') AT TIME ZONE 'America/New_York') = c.ts_new_york THEN (((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') ELSE ((c.ts_new_york AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') END) - INTERVAL '1 hour' AS ts_new_york_minus1h
FROM
 check_temporal c
WHERE
  c.nr <= 2