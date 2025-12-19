CREATE DATABASE IF NOT EXISTS SalesDB;
USE SalesDB;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

-- Tạo bảng customers
CREATE TABLE customers (
    customerID INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    joinDate DATE
);

-- Tạo bảng orders
CREATE TABLE orders (
    orderID INT PRIMARY KEY,
    customerID INT NOT NULL,
    orderDate DATETIME,
    totalAmount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orders_customers FOREIGN KEY (customerID) REFERENCES customers(customerID)
);

INSERT INTO customers (customerID, name, email, joinDate) VALUES
(1, 'Nguyen Van A', 'ana@gmail.com', '2023-01-10'),
(2, 'Tran Thi B', 'btb@gmail.com', '2023-02-15'),
(3, 'Le Van C', 'lvc@gmail.com', '2023-03-20'),
(4, 'Pham Thi D', 'ptd@gmail.com', '2023-04-05'); 

-- Thêm 5 đơn hàng
INSERT INTO orders (orderID, customerID, orderDate, totalAmount) VALUES
(1, 1, '2023-05-01 10:00:00', 100.00),
(2, 1, '2023-05-02 14:30:00', 200.00),
(3, 2, '2023-05-03 09:15:00', 150.00),
(4, 2, '2023-05-04 16:45:00', 300.00),
(5, 3, '2023-05-05 11:20:00', 500.00);

UPDATE orders
SET totalAmount = 350.00
WHERE orderID = 3;

-- Cập nhật địa chỉ email của khách hàng có CustomerID = 2
UPDATE customers
SET email = 'new_email_b@example.com'
WHERE customerID = 2;

-- Xóa khách hàng với CustomerID = 4 khỏi bảng Customers
-- (Thành công vì khách số 4 chưa mua đơn hàng nào)
DELETE FROM customers
WHERE customerID = 4;

-- Xóa đơn hàng với OrderID = 1 khỏi bảng Orders
DELETE FROM orders
WHERE orderID = 1;

-- Truy vấn 1: Lấy tất cả thông tin đơn hàng cùng với tên khách hàng.
SELECT 
    o.orderID,
    o.orderDate,
    o.totalAmount,
    c.name AS CustomerName, -- Lấy tên khách hàng
    c.email
FROM orders o
JOIN customers c ON o.customerID = c.customerID;

-- Truy vấn 2: Lấy tổng số tiền đơn hàng của từng khách hàng (group by CustomerID).
SELECT 
    c.name,
    SUM(o.totalAmount) AS TotalSpent
FROM orders o
JOIN customers c ON o.customerID = c.customerID
GROUP BY c.customerID, c.name;

