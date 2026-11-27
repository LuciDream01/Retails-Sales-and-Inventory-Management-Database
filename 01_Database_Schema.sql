CREATE DATABASE RetailManagementDB;
GO

USE RetailManagementDB;
GO

CREATE TABLE Categories(
	CategoryID INT PRIMARY KEY,
	CategoryName VARCHAR(155)
);
GO

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
	CategoryID INT REFERENCES Categories(CategoryID),
	ProductName VARCHAR(255),
	Price DECIMAL(10,2) CHECK (Price >= 0),
	StockQuantity INT
);
GO

CREATE TABLE Customers(
	CustomerID INT PRIMARY KEY,
	CustomerName VARCHAR(255),
	Email VARCHAR(255) UNIQUE
);
GO

CREATE TABLE Orders(
	OrderID INT PRIMARY KEY,
	CustomerID INT REFERENCES Customers(CustomerID),
	OrderDate DateTime
);
GO

CREATE TABLE OrderDetails(
	OrderDetailID INT PRIMARY KEY,
	OrderID INT REFERENCES Orders(OrderID),
	ProductID INT REFERENCES Products(ProductID),
	Quantity INT CHECK (Quantity >= 0),
	UnitPrice DECIMAL(10,2)
);
GO

SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;