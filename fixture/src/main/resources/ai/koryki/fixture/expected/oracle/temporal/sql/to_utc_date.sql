-- to_utc(value, 'Zone') of a DATE: the date is its midnight, read as a wall-clock in the named zone
-- (docs/TEMPORAL.md "Time zones"), as in a comparison with a TIMESTAMP. nr 1: date_date is 2024-04-12, so
-- midnight in New York (EDT) is 04:00 in the model zone. A DATE is never converted just by being a date.
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.date_date AS day
, SYS_EXTRACT_UTC(CASE WHEN VALIDATE_CONVERSION(TO_CHAR(c.date_date, 'YYYYMMDDHH24MISS') || ' America/New_York' AS TIMESTAMP WITH TIME ZONE, 'YYYYMMDDHH24MISS TZR') = 1 THEN FROM_TZ(CAST(c.date_date AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR * CASE WHEN CAST((FROM_TZ(CAST(c.date_date AS TIMESTAMP), 'America/New_York') - INTERVAL '1' HOUR) AT TIME ZONE 'America/New_York' AS TIMESTAMP) = c.date_date THEN 1 ELSE 0 END ELSE FROM_TZ(CAST((c.date_date + INTERVAL '1' HOUR) AS TIMESTAMP), 'America/New_York') END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1