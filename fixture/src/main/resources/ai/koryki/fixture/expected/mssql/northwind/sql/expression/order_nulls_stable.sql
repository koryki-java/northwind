-- NULL sorts last in either direction, on every engine: the open orders come behind the shipped
-- ones although shipped_date is DESC. ASC_NULLS_FIRST and DESC_NULLS_FIRST put them first.
-- Left to themselves the engines disagree, on DESC (PostgreSQL, Oracle, Snowflake) or on ASC
-- (SQL Server, MariaDB, SQLite). order_id makes the ordering total; rank gives ties one number.
SELECT
  o.shipped_date AS shipped
, o.order_id AS id
, rank() OVER ( ORDER BY CASE WHEN o.shipped_date IS NULL THEN 1 ELSE 0 END, o.shipped_date) AS by_date
, rank() OVER ( ORDER BY o.shipped_date ASC) AS open_first
, rank() OVER ( ORDER BY CASE WHEN o.shipped_date IS NULL THEN 0 ELSE 1 END, o.shipped_date DESC) AS open_first_desc
FROM
 orders o
WHERE
  o.order_id > 11060
ORDER BY
  o.shipped_date DESC
, o.order_id ASC
OFFSET 0 ROWS FETCH NEXT 12 ROWS ONLY