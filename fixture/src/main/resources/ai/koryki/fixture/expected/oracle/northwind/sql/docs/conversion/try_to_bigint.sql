-- try_to_bigint: a number too large for an integer reads fine, a word comes back blank.
SELECT
  o.order_id
, CAST('9000000000' AS NUMBER(19) DEFAULT NULL ON CONVERSION ERROR) AS large
, CAST('abc' AS NUMBER(19) DEFAULT NULL ON CONVERSION ERROR) AS word
FROM
 orders o
WHERE
  o.order_id = 10248