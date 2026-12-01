-- clock_now: the current wall-clock timestamp.
SELECT
  timezone('UTC', clock_timestamp()) AS wall_clock_ts
FROM
 orders o