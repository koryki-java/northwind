-- ends_with: does the company name end with "Ltd."?
SELECT
  s.supplier_id
, ends_with(s.company_name, 'Ltd.') AS is_ltd
FROM
 suppliers s
ORDER BY
  s.supplier_id ASC