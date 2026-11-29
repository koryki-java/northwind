-- contains: does the company name have "Market" anywhere in it?
SELECT
  c.customer_id
, (STRPOS(c.company_name, 'Market') > 0) AS has_market
FROM
 customers c
ORDER BY
  c.customer_id ASC