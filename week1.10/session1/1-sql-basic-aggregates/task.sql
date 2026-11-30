-- 1 Count
SELECT COUNT(*) FROM restaurants;

-- 2 Min and Max
SELECT MAX(price) FROM menu_items;
SELECT MIN(price) FROM menu_items;

-- 3 Average
SELECT ROUND(AVG(rating), 2) AS average_order_rating FROM reviews;

-- 4 Veg
SELECT COUNT(*) AS vegetarian_items FROM menu_items
WHERE vegetarian = TRUE;

-- 5 Sum
SELECT SUM(delivery_fee) AS total_delivery_fees FROM orders;

-- 6 Date
SELECT COUNT(*) AS november_orders FROM orders
WHERE order_time >= '2026-11-01'
  AND order_time < '2026-12-01';

-- 7 Test
SELECT COUNT(*), COUNT(phone) FROM customers;

-- Difference:
-- Numbers are not same becuase:
--COUNT(*) counts all customers in the table even if they have no phone number.
--COUNT(phone) only counts customers who have a phone number recorded.

-- 8 Distint
SELECT COUNT(DISTINCT cuisine) AS different_cuisines FROM restaurants;