-- clock_now: the current wall-clock timestamp.
SELECT
  CONVERT_TZ(SYSDATE(), @@session.time_zone, '+00:00') AS wall_clock_ts
FROM
 orders o