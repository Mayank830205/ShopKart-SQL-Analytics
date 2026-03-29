-- Q1 Customers from Delhi
SELECT * FROM customers WHERE city = 'Delhi';

-- Q2 Latest 5 orders
SELECT * FROM orders ORDER BY order_date DESC LIMIT 5;

-- Q3 Top 3 expensive products
SELECT * FROM products ORDER BY price DESC LIMIT 3;

-- Q4 Total orders
SELECT COUNT(*) FROM orders;

-- Q5 Quantity per product
SELECT p.product_name, SUM(oi.quantity)
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

-- Q6 Cities  Cities with More Than 2 Orders
SELECT city, COUNT(*) AS orders 
FROM orders
GROUP BY city
HAVING COUNT(*) > 2;

-- Q7 — Customer Name with Order ID 
SELECT  c.customer_name, o.order_id
FROM customers c JOIN 
orders o ON c.customer_id=o.customer_id ;

-- Q8 — Product Name in Each Order
SELECT o.order_id, p.product_name
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;  

-- Q9 — Total Quantity Per Customer
SELECT c.customer_name, SUM(oi.quantity) as total_quantity
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_name;

--  Q10 — Profit Per Product
SELECT product_name,
(price - cost) AS profit_per_unit
FROM products;

-- Q11 — Category-Wise Total Profit
SELECT c.category_name , SUM((p.price - p.cost) * oi.quantity) AS Profit
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY c.category_name;

-- Q12 — Customers with More Than 1 Order
SELECT c.customer_name, COUNT(*) AS orders 
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id 
GROUP BY c.customer_name
HAVING COUNT(*) > 1;


-- Q13 — Customers Above Average Purchase 
SELECT c.customer_name, SUM(oi.quantity) AS total_quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_name
HAVING SUM(oi.quantity) > (
    SELECT AVG(total_qty)
    FROM (
        SELECT SUM(quantity) AS total_qty
        FROM order_items
        GROUP BY order_id
    ) AS avg_table
); 

-- Q14 — City with Highest Revenue
SELECT o.city,
SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.city
ORDER BY revenue DESC
LIMIT 1;

-- Q15 — Most Profitable Product
 SELECT p.product_name, SUM((p.price - p.cost) * oi.quantity ) AS total_profit
 FROM products p
 JOIN order_items oi ON p.product_id = oi.product_id 
 GROUP BY p.product_name
 ORDER BY total_profit DESC 
 LIMIT 1;
 
 -- Q16 — Monthly Order Trend
 SELECT MONTH(order_date) AS month,
COUNT(*) AS total_orders
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;

-- Capstone Task

-- Top 3 Customers by Purchase
 SELECT c.customer_name,
SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- Revenue Per City
SELECT o.city,
SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.city;

-- Profit Per Category
SELECT cat.category_name,
SUM((p.price - p.cost) * oi.quantity) AS total_profit
FROM categories cat
JOIN products p ON cat.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY cat.category_name;
 
-- Repeat Customer Count 
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
) AS sub;

-- Cancelled Order %
SELECT 
( SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) 
  * 100.0 / COUNT(*) ) AS cancelled_percentage
FROM orders;


