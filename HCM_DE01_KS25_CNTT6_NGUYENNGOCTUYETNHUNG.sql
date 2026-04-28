CREATE DATABASE dtb_DE01;
USE dtb_DE01;

CREATE TABLE products(
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    manufacturer_name VARCHAR(50),
    unit_price DECIMAL(15,2),
    stock_quantity INT
);

CREATE TABLE customers(
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    address VARCHAR(100) NOT NULL 
);

CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(15,2),
    note TEXT,
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_detail (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT,
    sale_price DECIMAL(15,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products VALUES
('P001','MacBook Air M2','Apple',20000000,10),
('P002','iPhone 15','Apple',25000000,15),
('P003','ThinkPad X1','Lenovo',18000000,8),
('P004','ROG Strix','Asus',22000000,5),
('P005','Dell XPS 13','Dell',19000000,12);

INSERT INTO customers VALUES
('C001','John Smith','john@gmail.com','0901234567','HCMC'),
('C002','Mary Tran','mary@gmail.com',NULL,'HCMC'),
('C003','David Lee','david@gmail.com','0912345678','Hanoi'),
('C004','Anna Pham','anna@gmail.com','0923456789','Danang'),
('C005','Tom Nguyen','tom@gmail.com','0934567890','HCMC');

INSERT INTO orders VALUES
('O001','2024-05-01',40000000,'Regular customer','C001'),
('O002','2024-05-02',25000000,'','C002'),
('O003','2024-05-03',18000000,'','C003'),
('O004','2024-05-04',22000000,'','C004'),
('O005','2024-05-05',19000000,'','C005');

INSERT INTO order_detail VALUES
('O001','P001',1,20000000),
('O001','P002',1,20000000),
('O002','P003',1,18000000),
('O003','P004',1,22000000),
('O004','P005',1,19000000);

UPDATE products
SET unit_price = unit_price * 1.1
WHERE manufacturer_name = 'Apple';

DELETE FROM customers
WHERE phone_number IS NULL;

SELECT * 
FROM products
WHERE unit_price BETWEEN 10000000 AND 20000000;

SELECT p.product_name
FROM products p
JOIN order_detail od ON p.product_id = od.product_id
WHERE od.order_id = 'O001';

SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_detail od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE p.product_name = 'MacBook Air M2';