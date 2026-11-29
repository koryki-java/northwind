-- The math and string functions added for Ossie, over every numeric width: the catalog declares
-- them fractional (atan2, radians, degrees) and boolean (contains, ends_with).
SELECT
  atan2(c.type_integer, c.type_integer) AS atan2_integer
, atan2(c.type_decimal, c.type_double) AS atan2_decimal
, radians(c.type_integer) AS radians_integer
, radians(c.type_decimal) AS radians_decimal
, degrees(c.type_smallint) AS degrees_smallint
, degrees(c.type_double) AS degrees_double
, (instr('koryki', 'ryk') > 0) AS contains_text
, (substr('koryki', length('koryki') - length('ki') + 1) = 'ki') AS ends_with_text
FROM
 check_type c