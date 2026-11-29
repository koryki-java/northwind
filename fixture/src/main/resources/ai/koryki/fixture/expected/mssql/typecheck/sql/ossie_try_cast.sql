-- The conversions that give a blank: each hands back the type of its name, whatever the text.
-- On its own, because MariaDB and SQLite cannot say them and this fixture is a violation there.
SELECT
  TRY_CAST(ROUND(TRY_CAST('12' AS FLOAT), 0) AS INT) AS try_integer
, TRY_CAST(ROUND(TRY_CAST('12' AS FLOAT), 0) AS BIGINT) AS try_bigint
, TRY_CAST(ROUND(TRY_CAST('12' AS FLOAT), 0) AS SMALLINT) AS try_smallint
, TRY_CAST('1.5' AS FLOAT) AS try_float
, TRY_CAST('1.5' AS FLOAT) AS try_double
, TRY_CAST('1.5' AS DECIMAL(6, 2)) AS try_decimal
, TRY_CAST('2024-01-15' AS DATE) AS try_date
, TRY_CAST('2024-01-15 10:30:00' AS DATETIME2) AS try_timestamp
FROM
 check_type c