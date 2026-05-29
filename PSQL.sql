
CREATE DATABASE inventory;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price NUMERIC(10,2),
    quantity_in_stock INT
);

INSERT INTO products 
(product_id, product_name, category, unit_price, quantity_in_stock)
VALUES
(1, 'Laptop', 'Electronics', 899.99, 20),
(2, 'Smartphone', 'Electronics', 549.50, 30),
(3, 'Tablet', 'Electronics', 349.99, 15),
(4, 'Wireless Headphones', 'Accessories', 79.99, 50),
(5, 'Bluetooth speaker', 'Accessories', 49.95, 40),
(6, 'Desk lamp', 'Home', 29.99, 25),
(7, 'Running Shoes', 'Sports', 109.95, 60),
(8, 'Backpack', 'Accessories', 39.99, 10),
(9, 'Digital camera', 'Electronics', 299.99, 12),
(10, 'Coffee Maker', 'Home', 79.50, 18);

/* 
   (c) TOTAL QUANTITY IN STOCK PER CATEGORY
   \ */
SELECT 
    category,
    SUM(quantity_in_stock) AS total_quantity
FROM products
GROUP BY category;

/* 
   (d) UPDATE COFFEE MAKER CATEGORY TO ELECTRONICS
    */
UPDATE products
SET category = 'Electronics'
WHERE product_name = 'Coffee Maker';

/* 
   (e) ELECTRONICS PRODUCTS WITH QUANTITY > 20
   */
SELECT *
FROM products
WHERE category = 'Electronics'
  AND quantity_in_stock > 20;

/* 
   (f) SUBQUERY: TOTAL VALUE OF ELECTRONICS PRODUCTS
    */
	
SELECT 
    SUM(product_value) AS total_electronics_value
FROM (
    SELECT 
        unit_price * quantity_in_stock AS product_value
    FROM products
    WHERE category = 'Electronics'
) subquery;



/* chich threads number
    */

CREATE DATABASE ChicThreads;

CREATE TABLE dresses(
dress_id INT PRIMARY KEY,
dress_name VARCHAR,
sizee VARCHAR, 
colour VARCHAR,
price NUMERIC,
quantity INT 
);

SELECT * FROM dresses

INSERT INTO dresses (dress_id, dress_name, sizee, colour, price, quantity) values
(1, 'Floral Maxi Dress', 'M', 'Blue', 49000, 50),
(2, 'Stripped Midi Dress', 'S', 'Black/White', 39000, 30),
(3, 'Off-Shoulder Ruffle Dress', 'L', 'Red', 60000, 20),
(4, 'Checked Shirts', 'M', 'Red', 27500, 15);

DROP TABLE dresses

UPDATE dresses set price = price + 0.1 * price;

UPDATE dresses SET quantity = quantity -1 WHERE dress_name = 'Floral Maxi Dress';
UPDATE dresses SET quantity = quantity -1 WHERE dress_name = 'Stripped Midi Dress';

CREATE VIEW vDelete AS SELECT * FROM dresses WHERE quantity >0;
SELECT * FROM vDelete;


/* subususu
*/



  CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    price NUMERIC(10) NOT NULL,
    quantity_available INT NOT NULL
);

SELECT * FROM products;


INSERT INTO products (product_id, product_name, price, quantity_available) VALUES
(121, 'Laptop', 800, 10),
(122, 'Smartphone', 500, 15),
(123, 'Tablet', 300, 20),
(124, 'Headphones', 100, 30),
(125, 'Mouse', 20, 25),
(126, 'Keyboard', 50, 12),
(127, 'Monitor', 200, 8),
(128, 'Printer', 150, 5),
(129, 'External Hard Drive', 120, 0),
(130, 'USB Flash Drive', 10, 3);



DROP TABLE products;




SELECT
    SUM(price * quantity_available) AS "Total Price"             /*a*/
FROM products
WHERE quantity_available > 0;




SELECT
    product_name                     
FROM products
WHERE price > 100;




