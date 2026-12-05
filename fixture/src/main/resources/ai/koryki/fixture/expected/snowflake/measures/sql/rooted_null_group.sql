WITH aggd1 (i1, k1, c1, c2) AS (
SELECT
  DISTINCT o.order_id AS i1
, m.last_name AS k1
, o.order_id AS c1
, o.freight AS c2
FROM
 orders o
  LEFT OUTER JOIN employees e ON
   o.employee_id = e.employee_id
    LEFT OUTER JOIN employees m ON
     e.reports_to = m.employee_id
)
, aggm1 (k1, v1, v2) AS (
SELECT
  x.k1 AS k1
, count(x.c1) AS v1
, sum(x.c2) AS v2
FROM
 aggd1 x
GROUP BY
  x.k1
)
, aggd2 (i1, i2, k1, c1) AS (
SELECT
  DISTINCT od.order_id AS i1
, od.product_id AS i2
, m.last_name AS k1
, od.quantity AS c1
FROM
 order_details od
  LEFT OUTER JOIN orders o ON
   od.order_id = o.order_id
    LEFT OUTER JOIN employees e ON
     o.employee_id = e.employee_id
      LEFT OUTER JOIN employees m ON
       e.reports_to = m.employee_id
)
, aggm2 (k1, v3) AS (
SELECT
  x.k1 AS k1
, sum(x.c1) AS v3
FROM
 aggd2 x
GROUP BY
  x.k1
)
, aggu (k1, v1, v2, v3) AS (
 SELECT
   a.k1 AS k1
 , a.v1 AS v1
 , a.v2 AS v2
 , (
    SELECT
      sum(x.c1)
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
 , (
    SELECT
      sum(x.c2)
    FROM
     aggd1 x
    WHERE
      FALSE
   ) AS v2
 , a.v3 AS v3
 FROM
  aggm2 a
)
SELECT
  t.k1 AS manager
, max(t.v1) AS orders
, max(t.v2) AS freight
, max(t.v3) AS units
FROM
 aggu t
GROUP BY
  t.k1