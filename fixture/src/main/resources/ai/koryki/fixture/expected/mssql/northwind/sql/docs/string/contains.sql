-- contains: does the company name have "Market" anywhere in it?
SELECT
  c.customer_id
, CAST(CASE WHEN (CHARINDEX('Market', c.company_name) > 0) THEN 1 ELSE 0 END AS BIT) AS has_market
FROM
 customers c
ORDER BY
  c.customer_id ASC