-- The conversions that give a blank: each hands back the type of its name, whatever the text.
-- On its own, because MariaDB and SQLite cannot say them and this fixture is a violation there.
SELECT
  CASE WHEN pg_input_is_valid('12', 'integer') THEN CAST(concat('12') AS INTEGER) END AS try_integer
, CASE WHEN pg_input_is_valid('12', 'bigint') THEN CAST(concat('12') AS BIGINT) END AS try_bigint
, CASE WHEN pg_input_is_valid('12', 'smallint') THEN CAST(concat('12') AS SMALLINT) END AS try_smallint
, CASE WHEN pg_input_is_valid('1.5', 'double precision') THEN CAST(concat('1.5') AS FLOAT) END AS try_float
, CASE WHEN pg_input_is_valid('1.5', 'double precision') THEN CAST(concat('1.5') AS DOUBLE PRECISION) END AS try_double
, CASE WHEN pg_input_is_valid('1.5', 'numeric(6,2)') THEN CAST(concat('1.5') AS DECIMAL(6, 2)) END AS try_decimal
, CASE WHEN pg_input_is_valid('2024-01-15', 'date') THEN CAST(concat('2024-01-15') AS DATE) END AS try_date
, CASE WHEN pg_input_is_valid('2024-01-15 10:30:00', 'timestamp') THEN CAST(concat('2024-01-15 10:30:00') AS TIMESTAMP) END AS try_timestamp
FROM
 check_type c