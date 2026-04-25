create database MINIMART ;
use MINIMART ;
create table customers (
	id INT PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'

);
CREATE TABLE products (
    id INT PRIMARY KEY ,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);
CREATE TABLE orders (
    id INT PRIMARY KEY ,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- tạo dữ liệu 
insert into customers values
(1,'Nguyen Van A', '0900000001', 'Ha Noi', 'VIP'),
(2,'Tran Thi B', '0900000002', 'Hai Phong', 'Normal'),
(3,'Le Van C', '0900000003', 'Da Nang', 'VIP'),
(4,'Pham Thi D', '0900000004', 'HCM', 'Normal'),
(5,'Hoang Van E', '0900000005', 'Hue', 'Normal'),
(6,'Do Thi F', '0900000006', 'Can Tho', 'Normal'), 
(7,'Vu Van G', '0900000007', 'Quang Ninh', 'Normal');

INSERT INTO products VALUES
(1,'Milk', 'Food', 20000, 50),
(2,'Bread', 'Food', 15000, 30),
(3,'Apple', 'Food', 30000, 20),
(4,'Shampoo', 'Cosmetic', 80000, 15),
(5,'Soap', 'Cosmetic', 20000, 0), 
(6,'Toothpaste', 'Cosmetic', 25000, 40),
(7,'Notebook', 'Stationery', 10000, 100),
(8,'Pen', 'Stationery', 5000, 200),
(9,'Pencil', 'Stationery', 3000, 150),
(10,'Eraser', 'Stationery', 2000, 80);

INSERT INTO orders VALUES
(1,1, '2026-04-01', 'completed'),
(2,2, '2026-04-02', 'completed'),
(3,3, '2026-04-03', 'cancelled'),
(4,1, '2026-04-04', 'completed'),
(5,4, '2026-04-05', 'completed');

INSERT INTO order_details  VALUES
(1,1, 1, 2, 40000),
(2,1, 2, 1, 15000),
(3,2, 3, 1, 30000),
(4,2, 4, 1, 80000),
(5,3, 5, 2, 40000),
(6,3, 6, 1, 25000),
(7,4, 7, 3, 30000),
(8,4, 8, 2, 10000),
(9,4, 9, 1, 3000),
(10,5, 1, 1, 20000),
(11,5, 10, 2, 4000),
(12,5, 2, 1, 15000);

-- cập nhật 

UPDATE products
SET stock = stock - 5
WHERE id = 1;