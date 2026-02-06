create database ecommDB;
use ecommDB;



select * from customers;
select * from order_items;
select * from orders;
select * from payments;
select * from products;
select * from shipments;

show tables;



-- 1. DDL commands:(create, drop, alter, truncate)

-- CREATE 
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE,
    status VARCHAR(10)
);

-- DROP 
DROP TABLE customers;

-- ALTER
ALTER TABLE shipments
CHANGE ï»¿shipment_id shipment_id INT;

-- TRUNCATE
TRUNCATE TABLE ORDERS;



-- 2.DML COMMANDS:(SELECT , INSERT , UPDATE , DELETE)

select * from customers;

INSERT INTO customers
(customer_id,first_name,last_name,email,city,signup_date,status)
values(
151,'arjun','deshmukh','arjun@gmial.com','pune','2024-06-10','ACTIVE');

UPDATE customers
SET city = 'mumbai'
WHERE customer_id = 151;
 
DELETE FROM customers 
WHERE customer_id = 151;


-- 3. TCL COMMANDS: (COMMIT, ROLLBACK, SAVEPOINT)

START TRANSACTION;
UPDATE orders
SET order_status = 'DELIVERED'
WHERE order_id = 120;
COMMIT;

START TRANSACTION;
UPDATE payments
SET payment_status = 'FAILED'
WHERE payment_id = 50;
ROLLBACK;

START TRANSACTION;
UPDATE products
SET price = price + 1000
WHERE category = 'Gaming';
SAVEPOINT before_delete;
DELETE FROM products
WHERE product_id = 10;
ROLLBACK TO before_delete;
COMMIT;
 


-- 4. DQL SELECT COMMANDS : (WHERE , DISTINCT , ORDER BY, LIMIT, AGGREGATION FUNTION, GROUP BY, HAVING, JOINS,SUBQUERY,WINDOWS FUNCTION )

-- WHERE 
SELECT *
FROM orders
WHERE order_status = 'DELIVERED';

-- DISTINCT
SELECT DISTINCT city
FROM customers;

-- ORDER BY
SELECT *
FROM orders
ORDER BY order_date DESC;

-- LIMIT
SELECT *
FROM customers
LIMIT 10;

-- AGGREGATION FUNCTION
SELECT COUNT(*) FROM orders;
SELECT SUM(amount) FROM payments;
SELECT AVG(price) FROM products;
SELECT MAX(price), MIN(price) FROM products;

-- GROUP BY
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- HAVING 
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 5;

-- subquery
select * from customers
where customer_id in(
       select customer_id 
       from orders
       group by customer_id
       having count(*)>3
       );



-- IMP JOINS

-- JOINS
select c.customer_id, c.first_name , o.order_id
from customers c
join orders o
on c.customer_id = o.customer_id;

-- INNER JOIN
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- LEFT JOIN
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- RIGHT JOIN
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

-- CROSS JOIN
SELECT c.first_name, p.product_name
FROM customers c
CROSS JOIN products p;



-- WINDOWS FUNCTIONS

-- ROW NUMBER
SELECT  customer_id , order_id, order_date,
ROW_NUMBER() OVER (partition BY customer_id order by order_date) as row_num
from ORDERS;

-- RANK NUMBER
SELECT customer_id, count(order_id) as total_orders,
RANK() over ( order by count(order_id)DESC)as customer_rank
from orders
group by customer_id; 

-- DENSE RANK
SELECT product_name , category , price,
DENSE_RANK() over (partition by category order by price DESC )as price_rank
from products;











-- TOP CUSTOMERS (by number of orders)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_orders DESC
LIMIT 5;

-- REVENUE TRENDS (Monthly Revenue)
SELECT 
    DATE_FORMAT(p.payment_date, '%Y-%m') AS month,
    SUM(p.amount) AS monthly_revenue
FROM payments p
WHERE p.payment_status = 'SUCCESS'
GROUP BY month
ORDER BY month;

-- FAILED PAYMENTS
SELECT 
    p.payment_id,
    o.order_id,
    c.first_name,
    p.amount,
    p.payment_date,
    p.payment_status
FROM payments p
JOIN orders o 
    ON p.order_id = o.order_id
JOIN customers c 
    ON o.customer_id = c.customer_id
WHERE p.payment_status = 'FAILED';

-- DELIVERY PERFORMANCE (Late vs On-Time Deliveries)
SELECT 
    shipment_status,
    COUNT(*) AS total_shipments
FROM shipments
GROUP BY shipment_status;

show tables;