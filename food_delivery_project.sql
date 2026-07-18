SELECT AVG(order_amount) AS Average_Order_Value
FROM orders;
SELECT r.restaurant_name,
       SUM(o.order_amount) AS Revenue
FROM orders o
JOIN restaurants r
ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name;SELECT count(*)AS Total_Orders From orders;
SELECT SUM(order_amount) AS Total_Revenue
FROM orders;

SELECT *
FROM orders
WHERE order_status = 'Delivered';
SELECT c.customer_name,
       SUM(o.order_amount) AS Total_Spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY Total_Spending DESC;
SELECT d.partner_name,
       COUNT(o.order_id) AS Total_Deliveries
FROM delivery_partners d
JOIN orders o
ON d.partner_id = o.partner_id
GROUP BY d.partner_name;
SELECT c.city,
       COUNT(o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;
SELECT restaurant_name, rating
FROM restaurants
ORDER BY rating DESC
LIMIT 1;
SELECT *
FROM orders
WHERE order_status = 'Delayed';
SELECT c.city,
       COUNT(o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;
SELECT restaurant_name,
       rating
FROM restaurants
ORDER BY rating DESC
LIMIT 1;
SELECT *
FROM orders
WHERE order_status = 'Delayed';
SELECT AVG(delivery_time_minutes) AS Average_Delivery_Time
FROM orders;
SELECT *
FROM orders
ORDER BY delivery_time_minutes ASC
LIMIT 1;
SELECT *
FROM orders
ORDER BY delivery_time_minutes DESC
LIMIT 1;
SELECT *
FROM orders
ORDER BY delivery_time_minutes DESC
LIMIT 1;
SELECT c.city,
       SUM(o.order_amount) AS Total_Revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;
SELECT order_status,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status;
SELECT d.vehicle_type,
       COUNT(o.order_id) AS Total_Orders
FROM delivery_partners d
JOIN orders o
ON d.partner_id = o.partner_id
GROUP BY d.vehicle_type;
SELECT r.cuisine,
       SUM(o.order_amount) AS Total_Revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.cuisine
ORDER BY Total_Revenue DESC
LIMIT 1;
SELECT r.restaurant_name,
       SUM(o.order_amount) AS Revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
HAVING SUM(o.order_amount) > 700;
SELECT order_id,
       delivery_time_minutes,
       CASE
           WHEN delivery_time_minutes <= 30 THEN 'On Time'
           ELSE 'Late'
       END AS Delivery_Status
FROM orders;SELECT customer_id,
       order_amount,
       ROW_NUMBER() OVER (ORDER BY order_amount DESC) AS Row_Num
FROM orders;
SELECT r.restaurant_name,
       SUM(o.order_amount) AS Total_Revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY Total_Revenue DESC
LIMIT 1;
SELECT c.customer_name,
       COUNT(o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY Total_Orders DESC;
SELECT c.city,
       AVG(o.order_amount) AS Average_Order_Amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;
SELECT order_id,
       delivery_time_minutes
FROM orders
ORDER BY delivery_time_minutes DESC
LIMIT 1;
SELECT restaurant_name,
       rating
FROM restaurants
ORDER BY rating DESC;
SELECT customer_id,
       order_amount,
       ROW_NUMBER() OVER (ORDER BY order_amount DESC) AS Row_Num
FROM orders;
WITH RevenueCTE AS (
    SELECT restaurant_id,
           SUM(order_amount) AS Revenue
    FROM orders
    GROUP BY restaurant_id
)
SELECT *
FROM RevenueCTE;