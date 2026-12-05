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
, aggm1s1 (k1, v1) AS (
SELECT
  x.k1 AS k1
, count(x.c1) AS v1
FROM
 aggd1 x
GROUP BY
  x.k1
)
, aggm1s0 (v1) AS (
SELECT
  count(x.c1) AS v1
FROM
 aggd1 x
)
, aggd2 (i1, i2, k1, c1) AS (
SELECT
  DISTINCT od.order_id AS i1
, od.product_id AS i2
, od.product_id AS k1
, od.quantity AS c1
FROM
 order_details od
)
, aggm2s1 (k1, v2) AS (
SELECT
  x.k1 AS k1
, sum(x.c1) AS v2
FROM
 aggd2 x
GROUP BY
  x.k1
)
, aggm2s0 (v2) AS (
SELECT
  sum(x.c1) AS v2
FROM
 aggd2 x
)
, aggu (g, k1, v1, v2) AS (
   SELECT
     1 AS g
   , a.k1 AS k1
   , a.v1 AS v1
   , (
      SELECT
        sum(x.c1)
      FROM
       aggd2 x
      WHERE
        0 = 1
     ) AS v2
   FROM
    aggm1s1 a
UNION ALL
   SELECT
     1 AS g
   , a.k1 AS k1
   , (
      SELECT
        count(x.c1)
      FROM
       aggd1 x
      WHERE
        0 = 1
     ) AS v1
   , a.v2 AS v2
   FROM
    aggm2s1 a
UNION ALL
  SELECT
    0 AS g
  , CAST(ROUND(NULL, 0) AS INT) AS k1
  , a.v1 AS v1
  , (
     SELECT
       sum(x.c1)
     FROM
      aggd2 x
     WHERE
       0 = 1
    ) AS v2
  FROM
   aggm1s0 a
UNION ALL
 SELECT
   0 AS g
 , CAST(ROUND(NULL, 0) AS INT) AS k1
 , (
    SELECT
      count(x.c1)
    FROM
     aggd1 x
    WHERE
      0 = 1
   ) AS v1
 , a.v2 AS v2
 FROM
  aggm2s0 a
)
, aggr (g, k1, v1, v2) AS (
SELECT
  t.g AS g
, t.k1 AS k1
, max(t.v1) AS v1
, max(t.v2) AS v2
FROM
 aggu t
GROUP BY
  t.g
, t.k1
)
SELECT
  r.k1 AS product
, r.v1 AS orders
, r.v2 AS units
FROM
 aggr r