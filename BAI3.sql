use demoss2 ;


CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) 
VALUES
('Nguyen Van A', '090000001', 'HN', 'VIP'),
('Tran Thi B', '090000002', 'HN', 'VIP'),
('Le Van C', '090000003', 'HN', 'Normal'),
('Pham Thi D', '090000004', 'HN', 'Normal'),
('Hoang Van E', '090000005', 'HN', 'Normal'),
('Do Thi F', '090000006', 'HN', 'Normal'),
('Bui Van G', '090000007', 'HN', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) 
VALUES
('Laptop A', 'Electronics', 1500, 10),
('Phone B', 'Electronics', 800, 5),
('Tablet C', 'Electronics', 600, 0),
('Shirt D', 'Clothing', 20, 50),
('Jeans E', 'Clothing', 40, 30),
('Jacket F', 'Clothing', 60, 15),
('Apple', 'Food', 2, 100),
('Milk', 'Food', 3, 80),
('Bread', 'Food', 1.5, 60),
('Coffee', 'Food', 5, 40);

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2025-01-01', 'completed'),
(2, '2025-01-02', 'completed'),
(3, '2025-01-03', 'completed'),
(4, '2025-01-04', 'cancelled'),
(5, '2025-01-05', 'completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
(1, 1, 1, 1500),
(1, 4, 2, 40),
(1, 7, 5, 10),
(2, 2, 1, 800),
(2, 5, 2, 80),
(3, 6, 1, 60),
(3, 8, 3, 9),
(4, 3, 1, 600),
(4, 9, 2, 3),
(5, 10, 2, 10),
(5, 7, 10, 20),
(5, 4, 1, 20);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT SUM(od.total_price) AS total_revenue
FROM orders o
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed';

SELECT category AS category_name , COUNT(*) AS total_products , AVG(price) AS avg_price
FROM products
GROUP BY category;

SELECT c.full_name , SUM(od.total_price) AS total_spent
FROM customers c
JOIN orders o 
ON c.id = o.customer_id
JOIN order_details od 
ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price) 
    FROM products
);