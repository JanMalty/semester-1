
-- SQL Task 2

-- 1 Cuisine
SELECT cuisine, COUNT(*) AS restaurant_count FROM restaurants
GROUP BY cuisine;

-- 2 Items
SELECT restaurant_id, COUNT(*) AS menu_item_count FROM menu_items
GROUP BY restaurant_id;

-- 3 Average
SELECT restaurant_id, ROUND(AVG(price), 2) AS average_price FROM menu_items
GROUP BY restaurant_id;

-- 4 Most
SELECT restaurant_id, COUNT(*) AS menu_item_count FROM menu_items
GROUP BY restaurant_id
ORDER BY menu_item_count DESC
LIMIT 1;

-- 5 Status
SELECT status, COUNT(*) AS order_count FROM orders
GROUP BY status;

-- 6 Drivers
SELECT driver_id, COUNT(*) AS order_count FROM orders
GROUP BY driver_id;

-- 7 Difference
SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders
GROUP BY restaurant_id;

-- 8 Names
SELECT cuisine, GROUP_CONCAT(name) AS restaurant_names, COUNT(*) AS restaurant_count FROM restaurants
GROUP BY cuisine;