-- to_utc(value, 'Zone') of a DATE: the date is its midnight, read as a wall-clock in the named zone
-- (docs/TEMPORAL.md "Time zones"), as in a comparison with a TIMESTAMP. nr 1: date_date is 2024-04-12, so
-- midnight in New York (EDT) is 04:00 in the model zone. A DATE is never converted just by being a date.
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.date_date AS day
, (CASE WHEN CAST(with_timezone((CAST(with_timezone(CAST(c.date_date AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR), 'UTC') AT TIME ZONE 'America/New_York' AS TIMESTAMP) = CAST(c.date_date AS TIMESTAMP) THEN (CAST(with_timezone(CAST(c.date_date AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) - INTERVAL '1' HOUR) ELSE CAST(with_timezone(CAST(c.date_date AS TIMESTAMP), 'America/New_York') AT TIME ZONE 'UTC' AS TIMESTAMP) END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1