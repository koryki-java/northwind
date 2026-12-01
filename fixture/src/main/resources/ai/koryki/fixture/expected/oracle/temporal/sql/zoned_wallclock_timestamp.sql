-- wall-clock(zone) TIMESTAMP storage: a column declared in a named zone, converted declared-zone ->
-- model zone at the storage boundary (docs/TEMPORAL.md). KQL stays zone-free; the conversion is the
-- engine's job. Only unambiguous instants (nr 1,2) are asserted here; the DST fall-back overlap hour
-- (nr 3,4) is read as its first occurrence on every engine, which the live ModelZoneContract asserts.
-- SQLite has no time-zone database, so wall-clock(zone) is impossible there and is permanently skipped.
SELECT
  SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.ts_new_york, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.ts_new_york + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) AS ts_new_york
, SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.ts_new_york, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.ts_new_york + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) + NUMTODSINTERVAL(1, 'HOUR') AS ts_new_york_plus1h
, SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.ts_new_york, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.ts_new_york AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.ts_new_york THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.ts_new_york + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) - NUMTODSINTERVAL(1, 'HOUR') AS ts_new_york_minus1h
FROM
 check_temporal c
WHERE
  c.nr <= 2