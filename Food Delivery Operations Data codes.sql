-- DATABASE SCHEMA 
-- Table Creation and Importing Files

-- Customers_Medium Table
CREATE TABLE customers_medium (
	customer_id VARCHAR(10),
	city VARCHAR(50),
	signup_date DATE
);

LOAD DATA INFILE 'C:/Users/Amit Prajapat/OneDrive/Documents/Python Notes/Assinments/aa/Projects/Fifth Project/customers_medium.csv'
INTO TABLE customers_medium
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Orders_Medium Table
CREATE TABLE orders_medium (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    restaurant_id VARCHAR(10),
    order_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    delivery_time DATETIME,
    status VARCHAR(50)
);

LOAD DATA INFILE 'C:\Users\Amit Prajapat\OneDrive\Documents\Python Notes\Assinments\aa\Projects\Fifth Project\orders_medium.csv'
INTO TABLE orders_medium
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Order_Item Table
CREATE TABLE order_items (
	order_id VARCHAR(10),
	item_id VARCHAR(10),
	quantity INT
);

LOAD DATA INFILE 'C:\Users\Amit Prajapat\OneDrive\Documents\Python Notes\Assinments\aa\Projects\Fifth Project\order_items.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Menu_Items Table
CREATE TABLE menu_items (
    item_id VARCHAR(10),
    Restaurant_id VARCHAR(10),
    price DECIMAL(10, 2)
);

LOAD DATA INFILE 'C:\Users\Amit Prajapat\OneDrive\Documents\Python Notes\Assinments\aa\Projects\Fifth Project\menu_items.csv'
INTO TABLE menu_items
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Restaurant Table
CREATE TABLE Restaurants (
    Restaurant_id VARCHAR(10),
    Cuisine VARCHAR(100),
    City VARCHAR(100),
    Rating DECIMAL(2, 1)
);

LOAD DATA INFILE 'C:\Users\Amit Prajapat\OneDrive\Documents\Python Notes\Assinments\aa\Projects\Fifth Project\restaurants.csv'
INTO TABLE Restaurants
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT COUNT(*) FROM restaurants;
SELECT COUNT(*) FROM menu_items;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM orders_medium;
SELECT COUNT(*) FROM customers_medium;


-- Customer details + their orders
SELECT *
FROM customers_medium c
JOIN orders_medium o
ON c.customer_id = o.customer_id;


-- Orders + items inside each order
SELECT *
FROM orders_medium o
JOIN order_items oi
ON o.order_id = oi.order_id;


-- Menu item details + how many times ordered
SELECT *
FROM menu_items m
JOIN order_items oi
ON m.item_id = oi.item_id;


-- Restaurant details + their menu items
SELECT *
FROM restaurants r
JOIN menu_items m
ON r.restaurant_id = m.restaurant_id;


-- Restaurant details + their orders
SELECT *
FROM restaurants r
JOIN orders_medium o
ON r.restaurant_id = o.restaurant_id;


-- Complete dataset with customers, orders, items, menu and restaurants
SELECT *
FROM customers_medium c
JOIN orders_medium o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN menu_items m
ON oi.item_id = m.item_id
JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;



-- How many orders each restaurant received
SELECT restaurant_id, COUNT(*) AS total_orders
FROM orders_medium
GROUP BY restaurant_id;


-- How many orders each customer placed
SELECT customer_id, COUNT(*) AS total_orders
FROM orders_medium
GROUP BY customer_id;


-- Most and least ordered items
SELECT item_id, COUNT(*) AS times_ordered
FROM order_items
GROUP BY item_id
ORDER BY times_ordered DESC;


-- Top 5 Restaurants
SELECT restaurant_id, COUNT(*) AS total_orders
FROM orders_medium
GROUP BY restaurant_id
ORDER BY total_orders DESC
LIMIT 5;

-- Top 5 customers
SELECT customer_id, COUNT(*) AS total_orders
FROM orders_medium
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 5;


-- Top 5 items ordered
SELECT item_id, COUNT(*) AS times_ordered
FROM order_items
GROUP BY item_id
ORDER BY times_ordered DESC
LIMIT 5;


-- Export Dataste
SELECT 
    o.order_id,
    o.order_time,
    o.status,
    o.customer_id,
    o.restaurant_id,
    oi.item_id,
    m.price
FROM orders_medium o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN menu_items m
ON oi.item_id = m.item_id;


