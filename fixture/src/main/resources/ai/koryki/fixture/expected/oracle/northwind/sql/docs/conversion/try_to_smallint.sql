-- try_to_smallint: a whole number reads, a word comes back blank.
SELECT
  o.order_id
, CAST('123' AS SMALLINT DEFAULT NULL ON CONVERSION ERROR) AS "number"
, CAST('abc' AS SMALLINT DEFAULT NULL ON CONVERSION ERROR) AS word
FROM
 orders o
WHERE
  o.order_id = 10248