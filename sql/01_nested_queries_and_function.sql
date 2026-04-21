USE `goitrdbhw03`;

-- 1. Вкладений запит у SELECT:
-- відобразити таблицю order_details та customer_id з таблиці orders
SELECT
    od.*,
    (
        SELECT o.customer_id
        FROM orders AS o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM order_details AS od;

-- 2. Вкладений запит у WHERE:
-- залишити лише ті записи order_details, для яких відповідне замовлення має shipper_id = 3
SELECT
    od.*
FROM order_details AS od
WHERE (
    SELECT o.shipper_id
    FROM orders AS o
    WHERE o.id = od.order_id
) = 3;

-- 3. Вкладений запит у FROM:
-- вибрати рядки з quantity > 10 та знайти середнє значення quantity, групуючи за order_id
SELECT
    temp.order_id,
    AVG(temp.quantity) AS avg_quantity
FROM (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
) AS temp
GROUP BY temp.order_id;

-- 4. Те саме завдання через WITH
WITH temp AS (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


-- 5. Функція з двома параметрами FLOAT, яка ділить перший параметр на другий
DROP FUNCTION IF EXISTS divide_float;

DELIMITER //

CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN a / b;
END //

DELIMITER ;

-- Застосування функції до атрибута quantity таблиці order_details
SELECT
    od.*,
    divide_float(quantity, 2) AS quantity_divided_by_2
FROM order_details AS od;
