-- clock_now: the current wall-clock timestamp.
SELECT
  timezone('UTC', CURRENT_TIMESTAMP) AS wall_clock_ts
FROM
 orders o