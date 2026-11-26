
-- =====================================================
-- DATABASE DESIGN AND NORMALIZATION ASSIGNMENT
-- =====================================================

-- Create and select the database
CREATE DATABASE IF NOT EXISTS NormalizationDB;
USE NormalizationDB;


-- =====================================================
-- QUESTION 1: FIRST NORMAL FORM (1NF)
-- =====================================================

-- Remove the old table if it already exists
DROP TABLE IF EXISTS ProductDetail_1NF;

-- Create a normalized ProductDetail table
CREATE TABLE ProductDetail_1NF (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Product VARCHAR(100) NOT NULL,

    PRIMARY KEY (OrderID, Product)
);

-- Insert one product per row
INSERT INTO ProductDetail_1NF
(OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Verify Question 1
SELECT * FROM ProductDetail_1NF;


-- =====================================================
-- QUESTION 2: SECOND NORMAL FORM (2NF)
-- =====================================================

-- Remove existing tables in the correct order
-- to avoid foreign key constraint errors
DROP TABLE IF EXISTS OrderItems;
DROP TABLE IF EXISTS Orders;

-- Create the Orders table
CREATE TABLE Orders (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,

    PRIMARY KEY (OrderID)
);

-- Create the OrderItems table
CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,

    PRIMARY KEY (OrderID, Product),

    CONSTRAINT fk_orderitems_orders
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

-- Insert order records
INSERT INTO Orders
(OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Insert order items
INSERT INTO OrderItems
(OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Verify Orders table
SELECT * FROM Orders;

-- Verify OrderItems table
SELECT * FROM OrderItems;

-- Display combined order information
SELECT
    o.OrderID,
    o.CustomerName,
    oi.Product,
    oi.Quantity
FROM Orders AS o
INNER JOIN OrderItems AS oi
    ON o.OrderID = oi.OrderID
ORDER BY o.OrderID, oi.Product;


-- =====================================================
-- END OF ASSIGNMENT
-- =====================================================
