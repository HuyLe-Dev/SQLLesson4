CREATE DATABASE IF NOT EXISTS SalesManagement;
USE SalesManagement;

-- Xóa bảng cũ nếu tồn tại (theo thứ tự để tránh lỗi khóa ngoại)
DROP TABLE IF EXISTS InvoiceDetails;
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Products;

-- Tạo bảng Products
CREATE TABLE Products (
    productID INT PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

-- Tạo bảng Invoices
CREATE TABLE Invoices (
    invoiceID INT PRIMARY KEY,
    invoiceDate DATETIME,
    customerName VARCHAR(100) NOT NULL
);

-- Tạo bảng InvoiceDetails
CREATE TABLE InvoiceDetails (
    detailID INT PRIMARY KEY,
    invoiceID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL, -- Giá bán tại thời điểm mua
    
    -- Tạo khóa ngoại
    CONSTRAINT fk_details_invoice FOREIGN KEY (invoiceID) REFERENCES Invoices(invoiceID),
    CONSTRAINT fk_details_product FOREIGN KEY (productID) REFERENCES Products(productID)
);

-- A. Thêm 3 sản phẩm vào bảng Products
INSERT INTO Products (productID, productName, price) VALUES
(1, 'Laptop Dell', 1000.00),
(2, 'Chuot Logitech', 20.00),
(3, 'Ban phim co', 50.00); -- Sản phẩm này sẽ bị xóa

-- B. Thêm 2 hóa đơn vào bảng Invoices
INSERT INTO Invoices (invoiceID, invoiceDate, customerName) VALUES
(101, '2023-10-01 08:00:00', 'Nguyen Van A'),
(102, '2023-10-02 14:30:00', 'Tran Thi B');

-- C. Thêm 4 chi tiết hóa đơn vào bảng InvoiceDetails
INSERT INTO InvoiceDetails (detailID, invoiceID, productID, quantity, price) VALUES
(1, 101, 1, 1, 1000.00), -- Hóa đơn 101 mua Laptop (Dòng này sẽ bị xóa)
(2, 101, 2, 2, 20.00),   -- Hóa đơn 101 mua 2 Chuột (Dòng này sẽ được update số lượng)
(3, 102, 1, 1, 1000.00), -- Hóa đơn 102 mua Laptop
(4, 102, 2, 5, 20.00);   -- Hóa đơn 102 mua 5 Chuột

-- A. Cập nhật giá của sản phẩm có ProductID = 1 thành 55.00
UPDATE Products
SET price = 55.00
WHERE productID = 1;

-- B. Cập nhật số lượng sản phẩm trong chi tiết hóa đơn có DetailID = 2 thành 10
UPDATE InvoiceDetails
SET quantity = 10
WHERE detailID = 2;

-- A. Xóa sản phẩm với ProductID = 3 khỏi bảng Products
DELETE FROM Products
WHERE productID = 3;

-- B. Xóa chi tiết hóa đơn với DetailID = 1 khỏi bảng InvoiceDetails
DELETE FROM InvoiceDetails
WHERE detailID = 1;

-- Truy vấn 1: Lấy tổng giá trị hóa đơn (giá * số lượng) của từng hóa đơn.
SELECT 
    invoiceID,
    SUM(price * quantity) AS TotalInvoiceValue
FROM InvoiceDetails
GROUP BY invoiceID;

-- Truy vấn 2: Lấy danh sách tất cả sản phẩm trong từng hóa đơn cùng với số lượng và giá.
-- Chúng ta cần JOIN 3 bảng lại với nhau để lấy đầy đủ tên Khách hàng, tên Sản phẩm.
SELECT 
    i.invoiceID,
    i.customerName,
    p.productName,
    d.quantity,
    d.price AS PriceAtPurchase,
    (d.quantity * d.price) AS TotalLineItem
FROM InvoiceDetails d
JOIN Invoices i ON d.invoiceID = i.invoiceID
JOIN Products p ON d.productID = p.productID
ORDER BY i.invoiceID;