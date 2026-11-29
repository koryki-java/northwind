-- The approximate aggregates added for Ossie: a count (BIGINT) and a fractional percentile. Only
-- DuckDB, Oracle, Trino and SQL Server have them; PostgreSQL, MariaDB and SQLite get a violation.
SELECT
  approx_count_distinct(c.type_integer) AS approx_distinct_integer
, approx_quantile(CAST(c.type_decimal AS DOUBLE), 0.5) AS approx_percentile_decimal
FROM
 check_type c