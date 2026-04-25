CREATE DATABASE BTTH1;
USE BTTH1;


CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address TEXT,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);


CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0 CHECK (stock >= 0)
);


CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);


CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn A', '0901234567', 'Hà Nội', 'VIP'),
('Trần Thị B', '0907654321', 'TP.HCM', 'VIP'),
('Lê Văn C', '0912345678', 'Đà Nẵng', 'Normal'),
('Phạm Thị D', '0987654321', 'Cần Thơ', 'Normal'),
('Hoàng Văn E', '0933333333', 'Hải Phòng', 'Normal'),
('Vũ Thị F', '0944444444', 'Quảng Ninh', 'Normal'), 
('Đặng Văn G', '0955555555', 'Huế', 'Normal');      


INSERT INTO products (product_name, category, price, stock) VALUES
('Sữa tươi', 'Thực phẩm', 10000, 50),     
('Bánh mì', 'Thực phẩm', 15000, 20),
('Trứng gà', 'Thực phẩm', 5000, 100),
('Nước giặt', 'Hóa mỹ phẩm', 150000, 15),
('Dầu gội', 'Hóa mỹ phẩm', 80000, 10),
('Kem đánh răng', 'Hóa mỹ phẩm', 35000, 0), 
('Vở kẻ ngang', 'Văn phòng phẩm', 10000, 200),
('Bút bi', 'Văn phòng phẩm', 5000, 500),
('Thước kẻ', 'Văn phòng phẩm', 7000, 50),
('Cặp sách', 'Văn phòng phẩm', 250000, 5);


INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-03-01', 'completed'),
(2, '2024-03-02', 'completed'),
(3, '2024-03-03', 'cancelled'), 
(4, '2024-03-04', 'completed'),
(5, '2024-03-05', 'completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 20000), (1, 2, 1, 15000), (1, 3, 10, 50000), 
(2, 4, 1, 150000), (2, 5, 1, 80000),                 
(3, 7, 5, 50000), (3, 8, 5, 25000),                   
(4, 1, 1, 10000), (4, 9, 2, 14000), (4, 10, 1, 250000),
(5, 2, 2, 30000), (5, 3, 5, 25000);                  

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;