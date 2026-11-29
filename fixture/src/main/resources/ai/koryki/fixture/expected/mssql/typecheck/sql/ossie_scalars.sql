-- The math and string functions added for Ossie, over every numeric width: the catalog declares
-- them fractional (atan2, radians, degrees) and boolean (contains, ends_with).
SELECT
  ATN2(c.type_integer, c.type_integer) AS atan2_integer
, ATN2(c.type_decimal, c.type_double) AS atan2_decimal
, RADIANS(CAST(c.type_integer AS FLOAT)) AS radians_integer
, RADIANS(CAST(c.type_decimal AS FLOAT)) AS radians_decimal
, DEGREES(CAST(c.type_smallint AS FLOAT)) AS degrees_smallint
, DEGREES(CAST(c.type_double AS FLOAT)) AS degrees_double
, CAST(CASE WHEN (CHARINDEX('ryk', 'koryki') > 0) THEN 1 ELSE 0 END AS BIT) AS contains_text
, CAST(CASE WHEN (RIGHT('koryki', LEN('ki')) = 'ki') THEN 1 ELSE 0 END AS BIT) AS ends_with_text
FROM
 check_type c