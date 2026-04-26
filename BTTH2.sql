CREATE DATABASE BTTH;
USE BTTH;

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,0),
    stock INT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    address VARCHAR(200)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO categories (category_name) 
VALUES
('Nước giải khát'),
('Đồ ăn'),
('Gia dụng');

INSERT INTO products (product_name, price, stock, category_id)
VALUES
('Coca Cola', 12000, 50, 1),
('Pepsi', 10000, 30, 1),
('Trà sữa', 45000, 10, 1),
('Bánh mì', 15000, 0, 2),
('Nước cam', 50000, 20, 1);

INSERT INTO customers (full_name, address) 
VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Văn B', 'Hải Phòng'),
('Nguyễn Thị C', 'Đà Nẵng'),
('Lê Văn D', 'Hà Nội'),
('Phạm Văn E', 'Sài Gòn');

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2024-04-01', 'completed'),
(2, '2024-04-02', 'completed'),
(3, '2024-04-03', 'cancelled'),
(1, '2024-04-04', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, price) 
VALUES
(1, 1, 2, 12000),
(1, 2, 1, 10000),
(2, 3, 1, 45000),
(4, 5, 2, 50000);

SELECT p.*
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Nước giải khát'
  AND p.price BETWEEN 10000 AND 50000
  AND p.stock > 0;

SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%'
   OR address = 'Hà Nội';
   
SELECT o.order_id, o.order_date, o.status, c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date, p.product_name, od.quantity, od.price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id;

SELECT *
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;