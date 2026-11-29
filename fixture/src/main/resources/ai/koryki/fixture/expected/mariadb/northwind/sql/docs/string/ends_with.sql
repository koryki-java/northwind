-- ends_with: does the company name end with "Ltd."?
SELECT
  s.supplier_id
, (RIGHT(s.company_name, CHAR_LENGTH('Ltd.')) = 'Ltd.') AS is_ltd
FROM
 suppliers s
ORDER BY
  s.supplier_id ASC