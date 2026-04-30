USE goit_rdb_hw_03;

-- Task 1
SELECT
  od.*,
  (
    SELECT o.customer_id
    FROM orders o
    WHERE o.id = od.order_id
  ) AS customer_id
FROM order_details od;

-- Task 2
SELECT *
FROM order_details od
WHERE od.order_id IN (
  SELECT o.id
  FROM orders o
  WHERE o.shipper_id = 3
);

-- Task 3
SELECT
  filtered.order_id,
  AVG(filtered.quantity) AS avg_quantity
FROM (
  SELECT order_id, quantity
  FROM order_details
  WHERE quantity > 10
) AS filtered
GROUP BY filtered.order_id;

-- Task 4
WITH temp AS (
  SELECT order_id, quantity
  FROM order_details
  WHERE quantity > 10
)
SELECT
  temp.order_id,
  AVG(temp.quantity) AS avg_quantity
FROM temp
GROUP BY temp.order_id;
