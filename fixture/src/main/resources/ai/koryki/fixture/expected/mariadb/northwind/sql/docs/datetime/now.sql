-- now: the current timestamp.
SELECT
  CONVERT_TZ(CURRENT_TIMESTAMP, @@session.time_zone, '+00:00') AS current_ts
FROM
 orders o