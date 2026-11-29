-- The math and string functions added for Ossie, over every numeric width: the catalog declares
-- them fractional (atan2, radians, degrees) and boolean (contains, ends_with).
SELECT
  atan2(c.type_integer, c.type_integer) AS atan2_integer
, atan2(c.type_decimal, c.type_double) AS atan2_decimal
, ((c.type_integer) * ACOS(-1) / 180) AS radians_integer
, ((c.type_decimal) * ACOS(-1) / 180) AS radians_decimal
, ((c.type_smallint) * 180 / ACOS(-1)) AS degrees_smallint
, ((c.type_double) * 180 / ACOS(-1)) AS degrees_double
, (INSTR('koryki', 'ryk') > 0) AS contains_text
, (SUBSTR('koryki', LENGTH('koryki') - LENGTH('ki') + 1) = 'ki') AS ends_with_text
FROM
 check_type c