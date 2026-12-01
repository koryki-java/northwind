-- to_utc(value, 'Zone') of a DATE: the date is its midnight, read as a wall-clock in the named zone
-- (docs/TEMPORAL.md "Time zones"), as in a comparison with a TIMESTAMP. nr 1: date_date is 2024-04-12, so
-- midnight in New York (EDT) is 04:00 in the model zone. A DATE is never converted just by being a date.
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.date_date AS day
, (CASE WHEN (((((CAST(c.date_date AS TIMESTAMP) AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') AT TIME ZONE 'UTC') AT TIME ZONE 'America/New_York') = CAST(c.date_date AS TIMESTAMP) THEN (((CAST(c.date_date AS TIMESTAMP) AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') - INTERVAL '1 hour') ELSE ((CAST(c.date_date AS TIMESTAMP) AT TIME ZONE 'America/New_York') AT TIME ZONE 'UTC') END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1