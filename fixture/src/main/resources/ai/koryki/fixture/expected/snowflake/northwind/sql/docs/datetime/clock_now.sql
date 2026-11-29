-- clock_now: the current wall-clock timestamp.
SELECT
  CAST(CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP) AS TIMESTAMP_NTZ) AS wall_clock_ts
FROM
 orders o