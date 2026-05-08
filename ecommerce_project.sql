-- CREATE DATABASE
CREATE DATABASE EcommerceDB;
GO

-- USE DATABASE
USE EcommerceDB;
GO

-- CREATE CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

-- CREATE PRODUCTS TABLE
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- CREATE ORDERS TABLE
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- INSERT DATA INTO CUSTOMERS
INSERT INTO Customers VALUES
(1, 'Mary', 'Bangalore', 'India'),
(2, 'John', 'Mumbai', 'India'),
(3, 'David', 'Delhi', 'India'),
(4, 'Sara', 'Chennai', 'India');

-- INSERT DATA INTO PRODUCTS
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Keyboard', 'Accessories', 1500);

-- INSERT DATA INTO ORDERS
INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2025-01-10'),
(1002, 2, 102, 2, '2025-01-11'),
(1003, 3, 103, 3, '2025-01-12'),
(1004, 1, 104, 2, '2025-01-13'),
(1005, 4, 101, 1, '2025-01-14');

-- VIEW ALL TABLES
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;

-- TOTAL SALES REPORT
SELECT 
    O.OrderID,
    C.CustomerName,
    P.ProductName,
    O.Quantity,
    P.Price,
    (O.Quantity * P.Price) AS TotalAmount
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Products P ON O.ProductID = P.ProductID;

-- TOTAL SALES BY CUSTOMER
SELECT 
    C.CustomerName,
    SUM(O.Quantity * P.Price) AS TotalSpent
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY C.CustomerName
ORDER BY TotalSpent DESC;

-- TOTAL SALES BY CATEGORY
SELECT
    P.Category,
    SUM(O.Quantity * P.Price) AS CategorySales
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.Category;

-- MOST SOLD PRODUCT
SELECT TOP 1
    P.ProductName,
    SUM(O.Quantity) AS TotalQuantitySold
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalQuantitySold DESC;