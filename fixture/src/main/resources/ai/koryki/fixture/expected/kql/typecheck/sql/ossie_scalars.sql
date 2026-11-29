-- The math and string functions added for Ossie, over every numeric width: the catalog declares
-- them fractional (atan2, radians, degrees) and boolean (contains, ends_with).
SELECT
  atan2(c.type_integer, c.type_integer) AS atan2_integer
, atan2(c.type_decimal, c.type_double) AS atan2_decimal
, radians(c.type_integer) AS radians_integer
, radians(c.type_decimal) AS radians_decimal
, degrees(c.type_smallint) AS degrees_smallint
, degrees(c.type_double) AS degrees_double
, contains('koryki', 'ryk') AS contains_text
, ends_with('koryki', 'ki') AS ends_with_text
FROM
 check_type c