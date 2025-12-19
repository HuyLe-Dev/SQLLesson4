CREATE TABLE suppliers(
  supplierID INT PRIMARY KEY,
  supplierName VARCHAR(100),
  contactEmail VARCHAR(100)
);

CREATE TABLE products (
  productID INT PRIMARY KEY,
  productName VARCHAR(100),
  supplierID INTEGER,
  price DECIMAL(10,2),
  stock INT,

  CONSTRAINT fk_supplier_id FOREIGN KEY (supplierID) REFERENCES suppliers(supplierID ) 
);

INSERT INTO suppliers(supplierID,supplierName,contactEmail) VALUES
(1, "CONTA", "conta@gmail.com"),
(2, "OPTECH", "optech@gmail.com"),
(3, "SANKYO", "sankyota@gmail.com");

INSERT INTO products(productID,productName,supplierID,price,stock) VALUES
(1, "Container", 1, 1200.00, 199),
(2, "Computer", 2, 100.00, 100),
(3, "Alumium", 3, 2000.00, 2000),
(4, "house", 1, 5000.00, 10);

-- Cập nhật giá của sản phẩm có ProductID = 2 thành 45.99.
UPDATE products
SET price = 45.99
WHERE productID = 2;

SELECT * FROM products;

-- Cập nhật tên nhà cung cấp có SupplierID = 1.
UPDATE suppliers
SET supplierName = "Conta VN"
WHERE supplierID = 1;

SELECT * FROM suppliers;

-- Xóa nhà cung cấp với SupplierID = 3 khỏi bảng Suppliers.
DELETE FROM products WHERE supplierID = 3;
DELETE FROM suppliers WHERE supplierID = 3;

-- Xóa sản phẩm với ProductID = 4 khỏi bảng Products.
DELETE FROM products WHERE productID = 4;

SELECT * FROM products;
SELECT * FROM suppliers;
