SELECT * FROM Customers;
SELECT customerName FROM customers;
SELECT country FROM customers;
SELECT city FROM customers;
SELECT * FROM products WHERE price > 50;
Select * FROM  Orders WHERE the Orderid = 10248;
SELECT * FROM customers WHERE country = 'GERMANY';
SELECT * FROM Employees WHERE 'HireDate' > '1993-12-31';
SELECT * FROM Products WHERE CategoryID = 1;
SELECT TOP 5 * FROM Customers;
SELECT TOP 10 * FROM Products;
SELECT DISTINCT City FROM Customers;
SELECT * FROM Orders WHERE 'ShipName' = 'United Packages';
SELECT * FROM Customers WHERE CustomerID LIKE 'A%';
SELECT * FROM Products WHERE Price BETWEEN 10 AND 20;
SELECT * FROM Orders WHERE OrderDate IS NULL;
SELECT * FROM Employees WHERE LastName = 'Davolio';
SELECT * FROM Products WHERE CategoryID <> 2;
SELECT * FROM Customers WHERE Country IN ('Germany', 'France');
SELECT * FROM Customers WHERE Country <> 'UK';



SELECT * FROM Customers WHERE CustomerName LIKE 'B%';
SELECT * FROM Customers WHERE CustomerName LIKE '%s';
SELECT * FROM Customers WHERE CustomerName LIKE '%on%';
SELECT * FROM Customers WHERE Country IN ('Germany','France','UK');
SELECT * FROM Products WHERE Price BETWEEN 20 AND 50;
SELECT * FROM Products WHERE Price NOT BETWEEN 20 AND 50;
SELECT * FROM Customers WHERE Country='Germany' AND City='Berlin';
SELECT * FROM Customers WHERE City='London' OR City='Paris';
SELECT * FROM Customers WHERE NOT Country='USA';
SELECT * FROM Orders WHERE OrderDate IS NULL;
SELECT * FROM Orders WHERE OrderDate IS NOT NULL;
SELECT * FROM Products WHERE Price >= 100;
SELECT * FROM Customers WHERE Country <> 'UK';
SELECT * FROM Orders WHERE OrderDate BETWEEN '2023-01-01' AND '2023-12-31';
SELECT * FROM Products WHERE Price > 100 AND CategoryID = 2;
SELECT * FROM Customers WHERE City='London' OR City='Paris';
SELECT * FROM Employees WHERE Country <> 'USA';
SELECT * FROM Orders WHERE ShippedDate > '2023-01-01';
SELECT * FROM Products WHERE Price NOT BETWEEN 20 AND 50;
SELECT * FROM Customers WHERE CustomerName LIKE 'A%' AND Country='Germany';


SELECT * FROM Customers ORDER BY Country ASC;
SELECT * FROM Products ORDER BY Price DESC;
SELECT * FROM Customers ORDER BY Country ASC, City ASC;
SELECT * FROM Employees ORDER BY BirthDate ASC;
SELECT * FROM Orders ORDER BY OrderDate DESC;
SELECT TOP 3 * FROM Products ORDER BY Price DESC; (MySQL/PostgreSQL: SELECT * FROM Products ORDER BY Price DESC LIMIT 3;)
SELECT TOP 5 * FROM Products ORDER BY Price ASC; (MySQL/PostgreSQL: SELECT * FROM Products ORDER BY Price ASC LIMIT 5;)
SELECT * FROM Customers ORDER BY City ASC;
SELECT * FROM Suppliers ORDER BY Country ASC, City ASC;
SELECT * FROM Customers ORDER BY LENGTH(CustomerName) ASC; (SQL Server: use LEN(CustomerName) instead of LENGTH)


Count the total number of records in the Customers table.
Count the number of Customers per country.
Count the total number of Orders placed by each customer.
Find the average price of all products.
Find the maximum price in the Products table.
Find the minimum price in the Products table.
Find the sum of all quantities in the OrderDetails table.
Group products by CategoryID and show the count.
Group customers by Country and show the count.
Group customers by City and show the count.
Find the total number of orders placed per year.
Find the total sales amount per product.
Find the total sales amount per customer.
Find the average salary of employees (if salary column exists).
Find the maximum salary among employees.
Count the number of employees in each city.
List customers who have placed more than 5 orders.
Use the HAVING clause with COUNT to filter groups.
Use the HAVING clause with SUM to filter summed values.
Use GROUP BY on multiple columns (e.g., Category and Supplier).


SELECT c.CustomerName,o.OrderID FROM Customers c INNER JOIN Orders o ON c.CustomerID=o.CustomerID;
SELECT o.OrderID,od.ProductID,od.Quantity FROM Orders o INNER JOIN OrderDetails od ON o.OrderID=od.OrderID;
SELECT p.ProductName,c.CategoryName FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID;
SELECT o.OrderID,c.CustomerName,e.FirstName FROM Orders o INNER JOIN Customers c ON o.CustomerID=c.CustomerID INNER JOIN Employees e ON o.EmployeeID=e.EmployeeID;
SELECT p.ProductName,s.SupplierName FROM Products p INNER JOIN Suppliers s ON p.SupplierID=s.SupplierID;
SELECT c.CustomerName,o.OrderID FROM Customers c INNER JOIN Orders o ON c.CustomerID=o.CustomerID;
SELECT p.ProductName,od.Quantity FROM Products p INNER JOIN OrderDetails od ON p.ProductID=od.ProductID;
SELECT o.OrderID,e.FirstName FROM Orders o INNER JOIN Employees e ON o.EmployeeID=e.EmployeeID;
SELECT o.OrderID,s.ShipperName FROM Orders o INNER JOIN Shippers s ON o.ShipperID=s.ShipperID;
SELECT p.ProductName,c.CategoryName FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID;
SELECT c.CustomerName,COUNT(o.OrderID) FROM Customers c INNER JOIN Orders o ON c.CustomerID=o.CustomerID GROUP BY c.CustomerName;
SELECT p.ProductName,SUM(od.Quantity*od.Price) FROM Products p INNER JOIN OrderDetails od ON p.ProductID=od.ProductID GROUP BY p.ProductName;
SELECT e.FirstName,COUNT(o.OrderID) FROM Employees e INNER JOIN Orders o ON e.EmployeeID=o.EmployeeID GROUP BY e.FirstName;
SELECT o.OrderID,p.Price FROM Orders o INNER JOIN OrderDetails od ON o.OrderID=od.OrderID INNER JOIN Products p ON od.ProductID=p.ProductID;
SELECT o.OrderID,SUM(od.Quantity*od.Price) FROM Orders o INNER JOIN OrderDetails od ON o.OrderID=od.OrderID GROUP BY o.OrderID;