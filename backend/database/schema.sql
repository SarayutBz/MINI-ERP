
SET FOREIGN_KEY_CHECKS = 0; -- ปิดการเช็คความสัมพันธ์ชั่วคราวเพื่อให้ลบตารางได้ง่าย
DROP TABLE IF EXISTS po_items;
DROP TABLE IF EXISTS purchase_orders;
DROP TABLE IF EXISTS stock_movements;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1; -- เปิดการเช็คกลับคืน

CREATE TABLE users (
id INT AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(50) UNIQUE NOT NULL,
password VARCHAR(255) NOT NULL, -- bcrypt hash
full_name VARCHAR(100) NOT NULL,
role ENUM('admin','manager','staff') DEFAULT 'staff',
is_active BOOLEAN DEFAULT TRUE,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
description TEXT
);

CREATE TABLE products (
id INT AUTO_INCREMENT PRIMARY KEY,
code VARCHAR(50) UNIQUE NOT NULL,
name VARCHAR(200) NOT NULL,
category_id INT, FOREIGN KEY (category_id) REFERENCES categories(id),
unit VARCHAR(30) DEFAULT 'ชิ้นชิ้ ',
cost_price DECIMAL(15,2) DEFAULT 0,
min_stock INT DEFAULT 0,
current_stock INT DEFAULT 0,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stock_movements (
id INT AUTO_INCREMENT PRIMARY KEY,
product_id INT NOT NULL, FOREIGN KEY (product_id) REFERENCES products(id),
type ENUM('in','out','adjust') NOT NULL,
qty INT NOT NULL,
ref_type VARCHAR(50), -- 'PO', 'MANUAL', etc.
ref_id INT,
note TEXT,
created_by INT, FOREIGN KEY (created_by) REFERENCES users(id),
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
id INT AUTO_INCREMENT PRIMARY KEY,
code VARCHAR(50) UNIQUE NOT NULL,
name VARCHAR(200) NOT NULL,
contact VARCHAR(100),
phone VARCHAR(20),
address TEXT
);


CREATE TABLE purchase_orders (
id INT AUTO_INCREMENT PRIMARY KEY,
po_number VARCHAR(50) UNIQUE NOT NULL,
supplier_id INT, FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
status ENUM('draft','pending','approved','received','cancelled') DEFAULT 'draft',
total_amount DECIMAL(15,2) DEFAULT 0,
order_date DATE,
expected_date DATE,
created_by INT, FOREIGN KEY (created_by) REFERENCES users(id),
approved_by INT, FOREIGN KEY (approved_by) REFERENCES users(id),
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE po_items (
id INT AUTO_INCREMENT PRIMARY KEY,
po_id INT NOT NULL, FOREIGN KEY (po_id) REFERENCES purchase_orders(id),
product_id INT NOT NULL, FOREIGN KEY (product_id) REFERENCES products(id),
qty INT NOT NULL,
unit_price DECIMAL(15,2) NOT NULL,
subtotal DECIMAL(15,2) GENERATED ALWAYS AS (qty * unit_price) STORED
);


CREATE TABLE departments (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
id INT AUTO_INCREMENT PRIMARY KEY,
emp_code VARCHAR(50) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
department_id INT, FOREIGN KEY (department_id) REFERENCES departments(id),
position VARCHAR(100),
salary DECIMAL(15,2),
hire_date DATE,
status ENUM('active','resigned') DEFAULT 'active',
user_id INT, FOREIGN KEY (user_id) REFERENCES users(id)
);

