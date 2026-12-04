-- 1. Добавляем тестовую поставку на склад №10
INSERT INTO placement (warehouse_id, product_code, packages_count, shipment_date, weight, is_received)
VALUES (10, 9999, 10, '2026-11-01', 100.00, TRUE);

-- 2. Проверяем каскадное обновление (меняем ID склада 10 на 100)
UPDATE warehouses SET warehouse_id = 100 WHERE warehouse_id = 10;
SELECT * FROM placement WHERE product_code = 9999;

-- 3. Проверяем каскадное удаление (удаляем склад 100)
DELETE FROM warehouses WHERE warehouse_id = 100;
SELECT * FROM placement WHERE product_code = 9999;