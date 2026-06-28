CREATE DATABASE ss7_baitap;

USE ss7_baitap;


-- session7_bai1  --

CREATE TABLE Students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    class_name VARCHAR(50),
    address VARCHAR(255)
);

INSERT INTO Students
(student_id, full_name, birth_year, class_name, address)
VALUES
('SV001','Nguyen Van An',2003,'CNTT01','Ha Noi'),
('SV002','Tran Thi Binh',2002,'CNTT01','Hai Phong'),
('SV003','Le Van Cuong',2003,'CNTT02','Da Nang'),
('SV004','Pham Thi Dung',2001,'CNTT02','Hue'),
('SV005','Hoang Van Em',2002,'CNTT03','Can Tho');

-- tạo view

CREATE VIEW v_student_basic AS
SELECT
    student_id,
    full_name,
    class_name
FROM Students;


-- session7_bai2  --

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,

    FOREIGN KEY(customer_id)
        REFERENCES Customers(customer_id)
);

INSERT INTO Customers
VALUES
(1,'Nguyen Van A'),
(2,'Tran Thi B'),
(3,'Le Van C'),
(4,'Pham Van D');

INSERT INTO Orders
VALUES
(1001,'2026-07-01',1),
(1002,'2026-07-05',2),
(1003,'2026-07-08',1),
(1004,'2026-07-10',3);

-- tạo view

CREATE VIEW v_order_info AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_name
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id;


-- session7_bai3  --

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    salary DECIMAL(12,2)
);

-- tạo index cho cột department
CREATE INDEX idx_department
ON Employees(department);


-- session7_bai4  --

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(12,2)
);

CREATE INDEX idx_category_price
ON Products(category, price);



-- session7_bai5  --

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    salary DECIMAL(12,2),
    citizen_id VARCHAR(20)
);

--tạo view
CREATE VIEW v_employee_public AS
SELECT
    employee_id,
    full_name,
    department
FROM Employees;

-- session7_bai6  --

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    status VARCHAR(50),
    total_amount DECIMAL(12,2)
);

-- tạo view
CREATE INDEX idx_search_status_orderdate
ON Orders(status, order_date);
