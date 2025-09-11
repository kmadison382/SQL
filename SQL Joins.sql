/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */

SELECT * FROM products as p
INNER JOIN categories as c ON c.CategoryID = p.CategoryID
WHERE c.Name = 'computers';
 
/* joins: find all product names, product prices, and products ratings that have a rating of 5 */

SELECT p.Name, p.Price, r.Rating FROM products as p
INNER JOIN reviews as r on r.ProductID = p.ProductID
WHERE Rating = 5;
 
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */

SELECT e.FirstName, e.LastName, Sum(s.Quantity) as QuantitySold FROM sales as s
INNER JOIN employees as e on e.EmployeeID = s.EmployeeID
GROUP BY e.EmployeeID
ORDER BY QuantitySold DESC;

/* joins: find the name of the department, and the name of the category for Appliances and Games */

SELECT d.Name, c.Name FROM departments as d
INNER JOIN categories as c on c.DepartmentID = d.DepartmentID
WHERE c.Name = 'Appliances' OR c.Name = 'Games';

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */

SELECT p.Name, SUM(s.Quantity) as QuantitySold, SUM(s.Quantity * s.PricePerUnit) as TotalRevenue FROM products as p
INNER JOIN sales as s ON p.ProductID = s.ProductID
WHERE p.Name = 'Eagles: Hotel California';

/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
SELECT p.Name, r.Reviewer, r.Rating, r.Comment FROM products as p
INNER JOIN reviews as r ON p.ProductID = r.ProductID
WHERE p.Name = 'Visio TV' AND r.Rating = 1;

-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */

SELECT e.EmployeeID, e.FirstName, e.LastName, p.Name, SUM(s.Quantity) as TotalSales FROM employees as e
INNER JOIN sales as s ON e.EmployeeID = s.EmployeeID
INNER JOIN products as p on p.ProductID = s.ProductID
GROUP BY e.EmployeeID, p.ProductID
ORDER BY e.EmployeeID;