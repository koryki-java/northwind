-- clock_now: the current wall-clock timestamp.
SELECT
  CAST((CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS TIMESTAMP) AS wall_clock_ts
FROM
 orders o