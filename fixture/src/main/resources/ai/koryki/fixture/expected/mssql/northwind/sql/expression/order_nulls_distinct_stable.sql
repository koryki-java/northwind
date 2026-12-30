-- A sort of DISTINCT rows by a column that can be NULL. SQL Server knows no NULLS LAST and refuses
-- a sort key of DISTINCT that is not in the result, so the sort goes around the select there.
SELECT
  c1 AS shipped
FROM (
 SELECT
    DISTINCT o.shipped_date AS shipped
 FROM
  orders o
 WHERE
   o.order_id > 11060
) AS distinct_rows (c1)
ORDER BY
  CASE WHEN c1 IS NULL THEN 1 ELSE 0 END, c1 ASC