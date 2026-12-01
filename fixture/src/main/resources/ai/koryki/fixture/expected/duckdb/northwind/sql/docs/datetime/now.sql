-- now: the current timestamp.
SELECT
  timezone('UTC', CURRENT_TIMESTAMP) AS current_ts
FROM
 orders o