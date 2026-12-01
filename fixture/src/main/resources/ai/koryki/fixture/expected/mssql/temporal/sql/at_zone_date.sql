-- at_zone(value, 'Zone') of a DATE: the date is its midnight in the model zone, and the result is that
-- wall-clock in the named zone (docs/TEMPORAL.md "Time zones"). nr 1: date_date is 2024-04-12, so midnight UTC
-- is 20:00 the day before in New York (EDT).
-- SQLite has no time-zone database, so zone crossing is impossible there and is permanently skipped.
SELECT
  c.date_date AS day
, CAST(((CAST(c.date_date AS datetime2) AT TIME ZONE 'UTC') AT TIME ZONE 'Eastern Standard Time') AS datetime2) AS in_new_york
FROM
 check_temporal c
WHERE
  c.nr = 1