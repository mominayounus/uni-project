
CREATE DATABASE Departmental_Store;

-- Use database
USE Departmental_store;


-- Create tables
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    SupplierName VARCHAR(100) NOT NULL,
    Contact VARCHAR(15) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT,
    SupplierID INT,
    Price DECIMAL(10, 2) NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    CustomerName VARCHAR(100) NOT NULL,
    Contact VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY IDENTITY(1,1),
    ProductID INT,
    CustomerID INT,
    QuantitySold INT NOT NULL,
    SaleDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeName VARCHAR(100) NOT NULL,
    Contact VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL
);

-- Insert sample data
INSERT INTO Suppliers (SupplierName, Contact, Address)
VALUES 
('Supplier1', '1234567890', 'Address1'),
('Supplier2', '9876543210', 'Address2');

INSERT INTO Categories (CategoryName)
VALUES 
('Electronics'),
('Clothing'),
('Home Goods');

INSERT INTO Products (ProductName, CategoryID, SupplierID, Price, Quantity)
VALUES 
('Product1', 1, 1, 100.00, 10),
('Product2', 2, 2, 50.00, 20);

INSERT INTO Customers (CustomerName, Contact, Email)
VALUES 
('Customer1', '1234567890', 'customer1@example.com'),
('Customer2', '9876543210', 'customer2@example.com');

INSERT INTO Sales (ProductID, CustomerID, QuantitySold, SaleDate, TotalAmount)
VALUES 
(1, 1, 2, '2022-01-01', 200.00),
(2, 2, 1, '2022-01-02', 50.00);

INSERT INTO Employees (EmployeeName, Contact, Email, Role)
VALUES 
('Employee1', '1234567890', 'employee1@example.com', 'Manager'),
('Employee2', '9876543210', 'employee2@example.com', 'Salesperson');



-- Select all products
SELECT * FROM Products;

-- Select products with category 'Electronics'
SELECT * FROM Products WHERE CategoryID = 1;

-- Update quantity of Product1 to 15
UPDATE Products SET Quantity = 20  WHERE ProductID = 1;

-- Delete a customer
DELETE FROM Customers WHERE CustomerID = 2;

-- Get total sales amount
SELECT SUM(TotalAmount) AS TotalSales FROM Sales;


