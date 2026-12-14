DROP DATABASE IF EXISTS data_digger;
CREATE DATABASE data_digger;
USE data_digger;

SET SQL_SAFE_UPDATES = 0;


CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL,
    Email      VARCHAR(100) NOT NULL UNIQUE,
    Address    VARCHAR(255) NOT NULL
);

CREATE TABLE Products (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100)  NOT NULL,
    Price       DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    Stock       INT           NOT NULL CHECK (Stock >= 0)
);

CREATE TABLE Orders (
    OrderID     INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID  INT           NOT NULL,
    OrderDate   DATE          NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID       INT           NOT NULL,
    ProductID     INT           NOT NULL,
    Quantity      INT           NOT NULL CHECK (Quantity > 0),
    SubTotal      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
(1, 'Alice',       'alice@example.com', 'Adajan, Surat'),
(2, 'Rahul Patel', 'rahul@example.com', 'Navrangpura, Ahmedabad'),
(3, 'Priya Shah',  'priya@example.com', 'Alkapuri, Vadodara'),
(4, 'Amit Desai',  'amit@example.com',  'Vesu, Surat'),
(5, 'Neha Mehta',  'neha@example.com',  'Kalawad Road, Rajkot'),
(6, 'Karan Joshi', 'karan@example.com', 'Andheri, Mumbai');

INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
(1, 'Wireless Mouse',       799.00,  50),
(2, 'Mechanical Keyboard', 2499.00,  30),
(3, 'USB-C Charger',       1199.00,  40),
(4, 'Headphones',          1999.00,  25),
(5, 'Laptop Stand',        1499.00,  15),
(6, 'Webcam',              2999.00,   0),
(7, 'Pen Drive',            449.00, 100);


INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, CURDATE() - INTERVAL 5  DAY, 2797.00),
(102, 2, CURDATE() - INTERVAL 12 DAY, 2499.00),
(103, 3, CURDATE() - INTERVAL 20 DAY, 2798.00),
(104, 1, CURDATE() - INTERVAL 45 DAY, 2998.00),
(105, 4, CURDATE() - INTERVAL 60 DAY, 2146.00),
(106, 5, CURDATE() - INTERVAL 2  DAY, 3500.00),   
(107, 2, CURDATE() - INTERVAL 8  DAY, 1199.00);   

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
(1,  101, 1, 2, 1598.00),
(2,  101, 3, 1, 1199.00),
(3,  102, 2, 1, 2499.00),
(4,  103, 4, 1, 1999.00),
(5,  103, 1, 1,  799.00),
(6,  104, 5, 2, 2998.00),
(7,  105, 7, 3, 1347.00),
(8,  105, 1, 1,  799.00),
(9,  106, 4, 2, 3998.00),
(10, 107, 3, 1, 1199.00);


SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Piplod, Surat'
WHERE CustomerID = 1;

DELETE FROM Customers
WHERE CustomerID = 6;

SELECT * FROM Customers
WHERE Name = 'Alice';

SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 3998.00
WHERE OrderID = 106;

DELETE FROM Orders
WHERE OrderID = 107;

SELECT * FROM Orders
WHERE OrderDate BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE()
ORDER BY OrderDate DESC;

SELECT MAX(TotalAmount)           AS HighestOrder,
       MIN(TotalAmount)           AS LowestOrder,
       ROUND(AVG(TotalAmount), 2) AS AverageOrder
FROM Orders;

SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 899.00
WHERE ProductID = 1;

DELETE FROM Products
WHERE Stock = 0;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS MostExpensive,
       MIN(Price) AS Cheapest
FROM Products;

SELECT ProductName, Price FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products);


SELECT * FROM OrderDetails
WHERE OrderID = 101;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM OrderDetails od
JOIN Products p ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC, p.ProductID
LIMIT 3;

SELECT COUNT(*)      AS TimesSold,
       SUM(Quantity) AS UnitsSold
FROM OrderDetails
WHERE ProductID = 1;
select * from customers;
SELECT * from orderdetails;
SELECT * from products;
SELECT * from orders;
