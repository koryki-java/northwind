-- ends_with: does the company name end with "Ltd."?
SELECT
  s.supplier_id
, (substr(s.company_name, length(s.company_name) - length('Ltd.') + 1) = 'Ltd.') AS is_ltd
FROM
 suppliers s
ORDER BY
  s.supplier_id ASC