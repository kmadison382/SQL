/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */

SELECT * FROM products
INNER JOIN categories ON categories.CategoryID = products.CategoryID
WHERE categories.Name = 'computers';
 
/* joins: find all product names, product prices, and products ratings that have a rating of 5 */

SELECT products.Name, products.price, reviews.rating FROM products
INNER JOIN reviews on reviews.ProductID = products.ProductID
WHERE rating = 5;
 
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */

SELECT employees.FirstName, employees.LastName, Sum(sales.Quantity) FROM sales
INNER JOIN employees on employees.employeeID = sales.employeeID
GROUP BY employees.employeeID
ORDER BY Sum(sales.Quantity) DESC;

/* joins: find the name of the department, and the name of the category for Appliances and Games */

SELECT departments.Name, categories.Name FROM departments
INNER JOIN categories on categories.DepartmentID = departments.DepartmentID
WHERE categories.Name = 'Appliances' OR categories.Name = 'Games';

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */

SELECT products.Name, SUM(sales.Quantity), SUM(sales.Quantity * sales.PricePerUnit) FROM products
INNER JOIN sales ON products.ProductID = sales.ProductID
WHERE products.Name = 'Eagles: Hotel California';

/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
SELECT products.Name, reviews.Reviewer, reviews.Rating, reviews.Comment FROM products
INNER JOIN reviews ON products.ProductID = reviews.ProductID
WHERE products.Name = 'Visio TV' AND reviews.Rating = 1;

-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */

SELECT employees.EmployeeID, employees.FirstName, employees.LastName, products.Name, SUM(sales.Quantity) FROM employees
INNER JOIN sales ON employees.EmployeeID = sales.EmployeeID
INNER JOIN products on products.ProductID = sales.ProductID
GROUP BY employees.EmployeeID, Products.ProductID
ORDER BY employees.EmployeeID;