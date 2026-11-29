-- contains: does the company name have "Market" anywhere in it?
SELECT
  c.customer_id
, (POSITION('Market' IN c.company_name) > 0) AS has_market
FROM
 customers c
ORDER BY
  c.customer_id ASC