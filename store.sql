/*

// ======================== assignment05 MySQL ========================

*/


CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);


CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactNumber VARCHAR(20)
);


CREATE TABLE Sales (
    SaleID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT,
    QuantitySold INT NOT NULL,
    SaleDate DATE NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

/****************************************************************************************************/

ALTER TABLE Products
ADD Category VARCHAR(50);

/*******************************/

ALTER TABLE Products
DROP COLUMN Category;

/*******************************/

ALTER TABLE Suppliers
MODIFY ContactNumber VARCHAR(15);

/*******************************/

ALTER TABLE Products
MODIFY ProductName VARCHAR(100) NOT NULL;

/*******************************/

INSERT INTO Suppliers (SupplierName, ContactNumber)
VALUES ('FreshFoods', '01001234567');

/*******************************/

INSERT INTO Products (ProductName, Price, StockQuantity, SupplierID)
VALUES
('Milk', 15.00, 50, 1),
('Bread', 10.00, 30, 1),
('Eggs', 20.00, 40, 1);

/*******************************/

INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES (1, 2, '2025-05-20');

/*******************************/

UPDATE Products
SET Price = 25.00
WHERE ProductName = 'Bread';

/*******************************/

DELETE FROM Products
WHERE ProductName = 'Eggs';

/*******************************/       

SELECT p.ProductName, SUM(s.QuantitySold) AS TotalSold
FROM Products p
LEFT JOIN Sales s ON p.ProductID = s.ProductID
GROUP BY p.ProductName;

/********************************/

SELECT ProductName, StockQuantity
FROM Products
ORDER BY StockQuantity DESC
LIMIT 1;

/********************************/

SELECT *
FROM Suppliers
WHERE SupplierName LIKE 'F%';   

/********************************/

SELECT p.ProductName
FROM Products p
LEFT JOIN Sales s ON p.ProductID = s.ProductID
WHERE s.SaleID IS NULL;

/********************************/

SELECT p.ProductName, s.QuantitySold, s.SaleDate
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;

/********************************/

CREATE USER 'store_manager'@'localhost' IDENTIFIED BY 'password123';

GRANT SELECT, INSERT, UPDATE
ON retail_store.*
TO 'store_manager'@'localhost';

/********************************/

REVOKE UPDATE
ON retail_store.*
FROM 'store_manager'@'localhost';

/********************************/

GRANT DELETE
ON retail_store.Sales
TO 'store_manager'@'localhost';

/********************************/



