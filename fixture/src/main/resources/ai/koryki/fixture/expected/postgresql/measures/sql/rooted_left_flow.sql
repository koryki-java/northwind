WITH aggd1 (i1, k1, c1) AS (
SELECT
  DISTINCT o.order_id AS i1
, od.product_id AS k1
, o.order_id AS c1
FROM
 orders o
  INNER JOIN customers c ON
   o.customer_id = c.customer_id
  LEFT OUTER JOIN order_details od ON
   o.order_id = od.order_id
WHERE
  c.country = 'Germany'
)
, aggm1 (k1, v1) AS (
SELECT
  x.k1 AS k1
, count(x.c1) AS v1
FROM
 aggd1 x
GROUP BY
  x.k1
)
, aggd2 (i1, i2, k1, c1, c2) AS (
SELECT
  DISTINCT od.order_id AS i1
, od.product_id AS i2
, od.product_id AS k1
, od.quantity AS c1
, od.unit_price AS c2
FROM
 order_details od
)
, aggm2 (k1, v2, v3) AS (
SELECT
  x.k1 AS k1
, sum(x.c1) AS v2
, sum(x.c2 * x.c1) AS v3
FROM
 aggd2 x
GROUP BY
  x.k1
)
, aggu (k1, v1, v2, v3) AS (
 SELECT
   a.k1 AS k1
 , a.v1 AS v1
 , (
    SELECT
      sum(x.c1)
    FROM
     aggd2 x
    WHERE
      FALSE
   ) AS v2
 , (
    SELECT
      sum(x.c2 * x.c1)
    FROM
     aggd2 x
    WHERE
      FALSE
   ) AS v3
 FROM
  aggm1 a
UNION ALL
 SELECT
   a.k1 AS k1
 , (
    SELECT
      count(x.c1)
    FROM
     aggd1 x
    WHERE
      FALSE
   ) AS v1
 , a.v2 AS v2
 , a.v3 AS v3
 FROM
  aggm2 a
)
SELECT
  t.k1 AS product
, max(t.v1) AS orders
, max(t.v2) AS units
, round(CAST((CAST(max(t.v3) AS DOUBLE PRECISION) / NULLIF(max(t.v1), 0)) AS numeric), 2) AS per_order
FROM
 aggu t
GROUP BY
  t.k1