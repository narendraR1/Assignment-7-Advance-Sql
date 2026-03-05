Create database Assignment7_Advance_Sql;

Use Assignment7_Advance_Sql;
 
 CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);

INSERT INTO Products VALUES
(1,'Laptop','Electronics',50000,1),
(2,'Mobile','Electronics',20000,2),
(3,'Headphones','Electronics',3000,3),
(4,'Chair','Furniture',4000,2),
(5,'Table','Furniture',7000,1),
(6,'Pen','Stationery',50,100),
(7,'Notebook','Stationery',100,50);

Select * from products;


## Q6. Write a CTE to calculate the total revenue for each product  (Revenues = Price × Quantity), and return only products where  revenue > 3000.

WITH ProductRevenue AS
(
SELECT 
ProductID,
ProductName,
Category,
Price,
Quantity,
Price * Quantity AS Revenue
FROM Products
)

SELECT *
FROM ProductRevenue
WHERE Revenue > 3000;

## Q7. Create a view named that shows:  Category, TotalProducts, AveragePrice

CREATE VIEW vw_CategorySummary AS
SELECT 
Category,
COUNT(ProductID) AS TotalProducts,
AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;

SELECT * FROM vw_CategorySummary;

## Q8. Create an updatable view containing ProductID, ProductName, and Price.  Then update the price of ProductID = 1 using

CREATE VIEW vw_ProductDetails AS
SELECT 
ProductID,
ProductName,
Price
FROM Products;

UPDATE vw_ProductDetails
SET Price = 55000
WHERE ProductID = 1;

SELECT * FROM Products;

## Q9. Create a stored procedure that accepts a category name and returns all products belonging to that category.

DELIMITER $$

CREATE PROCEDURE GetProductsByCategory(IN category_name VARCHAR(50))

BEGIN

SELECT *
FROM Products
WHERE Category = category_name;

END $$

DELIMITER ;


CALL GetProductsByCategory('Electronics');


## Q10.  Create an AFTER DELETE trigger on the table that archives deleted product rows into a new table ProductArchive. The archive should store ProductID, ProductName, Category, Price, and DeletedAt timestamp.

CREATE TABLE ProductArchive
(
ProductID INT,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2),
DeletedAt TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER trg_after_delete_product
AFTER DELETE ON Products
FOR EACH ROW

BEGIN

INSERT INTO ProductArchive
VALUES
(
OLD.ProductID,
OLD.ProductName,
OLD.Category,
OLD.Price,
NOW()
);

END $$

DELIMITER ;

DELETE FROM Products
WHERE ProductID = 2;

SELECT * FROM ProductArchive;