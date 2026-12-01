-- a block joined by written-out columns, the way an entity is: the names are those of the
-- entity the block leads with, and the join column is projected by the block
WITH ord (order_id) AS (
SELECT
  DISTINCT o.order_id
FROM
 orders o
WHERE
  o.order_id < 10260
)
SELECT
  DISTINCT e.employee_id
, e.last_name
FROM
 orders p
  INNER JOIN employees e ON
   p.employee_id = e.employee_id
  INNER JOIN ord x ON
   p.order_id = x.order_id