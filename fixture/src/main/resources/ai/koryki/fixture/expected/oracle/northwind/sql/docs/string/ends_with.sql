-- ends_with: does the company name end with "Ltd."?
SELECT
  s.supplier_id
, (SUBSTR(s.company_name, LENGTH(s.company_name) - LENGTH('Ltd.') + 1) = 'Ltd.') AS is_ltd
FROM
 suppliers s
ORDER BY
  s.supplier_id ASC