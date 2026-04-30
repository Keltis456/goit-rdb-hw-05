USE goit_rdb_hw_03;

DROP FUNCTION IF EXISTS divide_values;

DELIMITER //

CREATE FUNCTION divide_values(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
  RETURN a / b;
END //

DELIMITER ;

SELECT
  id,
  order_id,
  product_id,
  quantity,
  divide_values(quantity, 2) AS divided_quantity
FROM order_details;
