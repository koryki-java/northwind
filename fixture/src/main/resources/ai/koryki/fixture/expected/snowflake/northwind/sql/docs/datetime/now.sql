-- now: the current timestamp.
SELECT
  CAST(CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP) AS TIMESTAMP_NTZ) AS current_ts
FROM
 orders o