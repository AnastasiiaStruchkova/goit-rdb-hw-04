/* ЗАВДАННЯ 3
Написання запиту, що об’єднує всі таблиці даних: 
order_details, orders, customers, products, categories, employees, shippers, suppliers.
*/

-- При виконанні попереднього домашнього завдання для завантаженої бази я вже зробила ключі взаємодії,
-- тому тут я пишу код запиту, але ключі та взаємодії вже були налаштовані до цього.

SELECT *
FROM `goit-rdb-hw-03`.order_details
INNER JOIN orders ON order_details.order_id = orders.id
INNER JOIN products ON order_details.product_id = products.id
INNER JOIN customers ON orders.customer_id = customers.id
INNER JOIN employees ON orders.employee_id = employees.employee_id
INNER JOIN shippers ON orders.shipper_id = shippers.id
INNER JOIN categories ON products.category_id = categories.id
INNER JOIN suppliers ON products.supplier_id = suppliers.id;


/* ЗАВДАННЯ 4
Комплексна робота з даними: підрахунок, зміна типів JOIN, фільтрація та групування.
*/

-- 4.1. Визначення загальної кількості рядків
SELECT COUNT(*) 
FROM order_details;

-- 4.2. Зміна INNER на LEFT/RIGHT JOIN та аналіз кількості рядків
-- Примітка: Кількість рядків залишається 518, оскільки база має повну цілісність даних.
SELECT COUNT(*) 
FROM order_details
INNER JOIN orders ON order_details.order_id = orders.id
INNER JOIN products ON order_details.product_id = products.id
LEFT JOIN categories ON products.category_id = categories.id 
RIGHT JOIN suppliers ON products.supplier_id = suppliers.id;


/* 4.3 - 4.7 Варіант виконання №1: Класичний запит з використанням агрегації та фільтрації
*/

SELECT 
    cat.name AS category_name,              -- Назва категорії
    COUNT(*) AS total_rows,                 -- Кількість рядків у групі
    AVG(ord_det.quantity) AS avg_quantity   -- Середня кількість товару
FROM order_details AS ord_det
INNER JOIN orders AS ord ON ord_det.order_id = ord.id
INNER JOIN products AS pd ON ord_det.product_id = pd.id
INNER JOIN customers AS cus ON ord.customer_id = cus.id
INNER JOIN employees AS epl ON ord.employee_id = epl.employee_id
INNER JOIN shippers AS ship ON ord.shipper_id = ship.id
INNER JOIN categories AS cat ON pd.category_id = cat.id
INNER JOIN suppliers AS supp ON pd.supplier_id = supp.id
WHERE epl.employee_id > 3 AND epl.employee_id <= 10  -- Обираємо employee_id від 4 до 10
GROUP BY cat.name                                    -- Групуємо за іменем категорії
HAVING AVG(ord_det.quantity) > 21                   -- Фільтруємо за середньою кількістю > 21
ORDER BY total_rows DESC                             -- Сортуємо за спаданням кількості
LIMIT 4 OFFSET 1;                                    -- Виводимо 4 рядки, пропускаючи перший


/* 4.3 - 4.7 Варіант виконання №2: Використання CTE (Common Table Expression) 
для покращення читабельності коду
*/

WITH joined_data AS (
    SELECT 
        cat.name AS category_name,
        epl.employee_id,
        ord_det.quantity
    FROM order_details AS ord_det
    INNER JOIN orders AS ord ON ord_det.order_id = ord.id
    INNER JOIN products AS pd ON ord_det.product_id = pd.id
    INNER JOIN employees AS epl ON ord.employee_id = epl.employee_id
    INNER JOIN categories AS cat ON pd.category_id = cat.id
)
SELECT 
    category_name,
    COUNT(*) AS total_rows,
    AVG(quantity) AS avg_quantity
FROM joined_data
WHERE employee_id > 3 AND employee_id <= 10
GROUP BY category_name
HAVING avg_quantity > 21
ORDER BY total_rows DESC
LIMIT 4 OFFSET 1;






