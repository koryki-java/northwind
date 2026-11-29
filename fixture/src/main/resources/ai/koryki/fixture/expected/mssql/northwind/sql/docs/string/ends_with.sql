-- ends_with: does the company name end with "Ltd."?
SELECT
  s.supplier_id
, CAST(CASE WHEN (RIGHT(s.company_name, LEN('Ltd.')) = 'Ltd.') THEN 1 ELSE 0 END AS BIT) AS is_ltd
FROM
 suppliers s
ORDER BY
  s.supplier_id ASC