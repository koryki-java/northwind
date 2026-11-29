-- The window functions added for Ossie: cume_dist is fractional, first_value and last_value hand
-- back the type of the value they read. nth_value is in ossie_nth_value, because SQL Server has
-- none and would otherwise lose this whole fixture.
SELECT
  cume_dist() OVER ( ORDER BY c.type_integer) AS cume_dist_value
, first_value(c.type_decimal) OVER ( ORDER BY c.type_integer) AS first_decimal
, last_value(c.type_smallint) OVER ( ORDER BY c.type_integer ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_smallint
FROM
 check_type c