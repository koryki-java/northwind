-- The statistical aggregates added for Ossie, held against what the engines actually return. The
-- catalog declares them all fractional whatever numeric width goes in; an engine that keeps a
-- DECIMAL for a variance or a standard deviation would show here. SQLite has none of them.
SELECT
  stddev_pop(c.type_smallint) AS stddev_pop_smallint
, stddev_pop(c.type_integer) AS stddev_pop_integer
, stddev_pop(c.type_decimal) AS stddev_pop_decimal
, stddev_pop(c.type_double) AS stddev_pop_double
, var_pop(c.type_integer) AS var_pop_integer
, var_pop(c.type_decimal) AS var_pop_decimal
FROM
 check_type c