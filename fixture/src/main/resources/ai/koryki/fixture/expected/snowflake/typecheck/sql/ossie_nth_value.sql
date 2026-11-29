-- nth_value hands back the type of the value it reads. On its own, because SQL Server has no
-- NTH_VALUE and this fixture is a violation there.
SELECT
  nth_value(c.type_double, 1) OVER ( ORDER BY c.type_integer ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS nth_double
FROM
 check_type c