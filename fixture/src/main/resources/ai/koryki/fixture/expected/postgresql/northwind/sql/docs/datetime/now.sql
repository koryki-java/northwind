-- now: the current timestamp.
SELECT
  timezone('UTC', statement_timestamp()) AS current_ts
FROM
 orders o