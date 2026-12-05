-- to_utc(value, 'Zone') of a DATE: the date is its midnight, read as a wall-clock in the named zone
-- (docs/TEMPORAL.md "Time zones"), as in a comparison with a TIMESTAMP. nr 1: date_date is 2024-04-12, so
-- midnight in New York (EDT) is 04:00 in the model zone. A DATE is never converted just by being a date.
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.date_date AS day
, (CASE WHEN CONVERT_TIMEZONE('UTC', 'America/New_York', DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', CAST(c.date_date AS TIMESTAMP)))) = CAST(c.date_date AS TIMESTAMP) THEN DATEADD(HOUR, -1, CONVERT_TIMEZONE('America/New_York', 'UTC', CAST(c.date_date AS TIMESTAMP))) ELSE CONVERT_TIMEZONE('America/New_York', 'UTC', CAST(c.date_date AS TIMESTAMP)) END) AS from_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1