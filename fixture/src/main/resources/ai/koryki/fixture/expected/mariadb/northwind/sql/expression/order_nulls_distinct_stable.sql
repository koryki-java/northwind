-- A sort of DISTINCT rows by a column that can be NULL. SQL Server knows no NULLS LAST and refuses
-- a sort key of DISTINCT that is not in the result, so the sort goes around the select there.
SELECT
  DISTINCT o.shipped_date AS shipped
FROM
 orders o
WHERE
  o.order_id > 11060
ORDER BY
  CASE WHEN o.shipped_date IS NULL THEN 1 ELSE 0 END, o.shipped_date ASC