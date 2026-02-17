Create database zepto;
USE zepto;
CREATE TABLE zepto (
    Category VARCHAR(300),
    Name VARCHAR(300),
    MRP INT,
    DiscountPercent INT,
    AvailableQuantity INT,
    DiscountedSellingPrice INT,
    WeightInGms INT,
    OutOfStock VARCHAR(100),
    Quantity INT
);

SHOW TABLES;
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE
'C:/Users/CaDnEt/Downloads/zepto_v1.csv'
INTO TABLE zepto
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM zepto;
SELECT * FROM zepto LIMIT 10;

-- Show all products that are currently out of stock
SELECT *
FROM zepto
WHERE OutOfStock = 'TRUE';

-- Find the top 5 most expensive products by MRP
SELECT Name, MRP
FROM zepto
ORDER BY MRP DESC
LIMIT 5;

-- Calculate the total inventory value 
SELECT 
SUM(MRP * AvailableQuantity) AS Total_Inventory_Value
FROM zepto;

-- List products having discount more than 15%
SELECT Name, DiscountPercent
FROM zepto
WHERE DiscountPercent > 15;

-- Find average discounted selling price by category
SELECT Category,
AVG(DiscountedSellingPrice) AS Avg_Discounted_Price
FROM zepto
GROUP BY Category;

-- Identify products with low stock (AvailableQuantity ≤ 3)
SELECT Name, AvailableQuantity
FROM zepto
WHERE AvailableQuantity <= 3;

-- Calculate total revenue if all available stock is sold
SELECT 
SUM(DiscountedSellingPrice * AvailableQuantity) AS Total_Revenue
FROM zepto;

-- Find products sold by weight greater than 500 grams
SELECT Name, WeightInGms
FROM zepto
WHERE WeightInGms > 500;

-- Count number of products in each category
SELECT Category,
COUNT(*) AS Product_Count
FROM zepto
GROUP BY Category;

-- Find products where discounted price is less than 2000
SELECT Name, DiscountedSellingPrice
FROM zepto
WHERE DiscountedSellingPrice < 2000;