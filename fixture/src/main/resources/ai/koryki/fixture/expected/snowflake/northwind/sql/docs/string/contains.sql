-- contains: does the company name have "Market" anywhere in it?
SELECT
  c.customer_id
, contains(c.company_name, 'Market') AS has_market
FROM
 customers c
ORDER BY
  c.customer_id ASC