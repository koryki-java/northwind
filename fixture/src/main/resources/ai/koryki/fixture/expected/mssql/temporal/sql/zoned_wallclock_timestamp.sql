-- wall-clock(zone) TIMESTAMP storage: a column declared in a named zone, converted declared-zone ->
-- model zone at the storage boundary (docs/TEMPORAL.md). KQL stays zone-free; the conversion is the
-- engine's job. Only unambiguous instants (nr 1,2) are asserted here; the DST fall-back overlap hour
-- (nr 3,4) is read as its first occurrence on every engine, which the live ModelZoneContract asserts.
-- SQLite has no time-zone database, so wall-clock(zone) is impossible there and is permanently skipped.
SELECT
  (CASE WHEN CAST(((CAST(DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) = c.ts_new_york THEN DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) ELSE CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2) END) AS ts_new_york
, DATEADD(HOUR, 1, (CASE WHEN CAST(((CAST(DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) = c.ts_new_york THEN DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) ELSE CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2) END)) AS ts_new_york_plus1h
, DATEADD(HOUR, -1, (CASE WHEN CAST(((CAST(DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) = c.ts_new_york THEN DATEADD(HOUR, -1, CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2)) ELSE CAST(((CAST(c.ts_new_york AS datetime2) AT TIME ZONE 'Eastern Standard Time') AT TIME ZONE 'UTC') AS datetime2) END)) AS ts_new_york_minus1h
FROM
 check_temporal c
WHERE
  c.nr <= 2