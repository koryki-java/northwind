-- now: the current timestamp.
SELECT
  CAST((CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS TIMESTAMP) AS current_ts
FROM
 orders o