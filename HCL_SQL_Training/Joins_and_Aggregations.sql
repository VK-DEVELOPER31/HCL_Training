
USE hcl;

-- =====================================================
-- QUESTION 36 – INNER JOIN
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- Display each employee's name along with their
-- department name using two separate tables.

-- KEY POINTS:
-- INNER JOIN combines matching records from two tables.
-- ON specifies the matching condition.
-- Only employees with a matching department are displayed.

-- Query:

SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- =====================================================
-- QUESTION 37 – LEFT JOIN
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- Display all customers along with their order IDs.
-- Customers without orders must also be displayed.

-- KEY POINTS:
-- LEFT JOIN returns every record from the left table.
-- Matching records from the right table are displayed.
-- If no matching order exists, order_id will be NULL.

-- Query:

SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;


-- =====================================================
-- QUESTION 38 – GROUP BY AND COUNT
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- Find the number of employees working in each department.

-- KEY POINTS:
-- GROUP BY groups records with the same department.
-- COUNT() counts the number of records in each group.
-- COUNT(*) counts all rows in each group.

-- Query:

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;


-- =====================================================
-- QUESTION 39 – GROUP BY, COUNT AND HAVING
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Display departments that have more than two employees.

-- KEY POINTS:
-- GROUP BY creates department-wise groups.
-- COUNT(*) calculates the employee count.
-- HAVING filters grouped results.
-- Use HAVING when filtering aggregate results.

-- Query:

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;


-- =====================================================
-- QUESTION 40 – GROUP BY AND SUM
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Calculate the total sales amount for each product.

-- KEY POINTS:
-- GROUP BY groups sales by product name.
-- SUM() adds all amounts in each group.
-- ROUND() displays the result with two decimal places.

-- Query:

SELECT product_name,
       ROUND(SUM(amount), 2) AS total_sales
FROM sales
GROUP BY product_name;


-- =====================================================
-- QUESTION 41 – GROUP BY, AVG AND HAVING
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Find departments whose average employee salary
-- is greater than 60000.

-- KEY POINTS:
-- AVG() calculates the average salary.
-- GROUP BY groups employees by department.
-- HAVING filters departments based on average salary.
-- ROUND() keeps two decimal places.

-- Query:

SELECT department,
       ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;


-- =====================================================
-- QUESTION 42 – RIGHT JOIN
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Display every department along with its employees.
-- Departments without employees must also be displayed.

-- KEY POINTS:
-- RIGHT JOIN returns every record from the right table.
-- Matching employee records are displayed.
-- If a department has no employee, employee_name is NULL.
-- Here, departments is the right-side table.

-- Query:

SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;


-- =====================================================
-- QUESTION 43 – LEFT JOIN, COUNT AND SUM
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Display every customer, their order count
-- and total amount spent.
-- Customers without orders must also be included.

-- KEY POINTS:
-- LEFT JOIN keeps every customer.
-- COUNT(o.order_id) counts only actual orders.
-- Do not use COUNT(*) here because it would count
-- the NULL-extended row for customers without orders.
-- SUM() calculates total spending.
-- COALESCE() replaces NULL with 0.
-- GROUP BY creates one result per customer.

-- Query:

SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       ROUND(COALESCE(SUM(o.amount), 0), 2) AS total_spending
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- =====================================================
-- QUESTION 44 – INNER JOIN, GROUP BY, SUM AND HAVING
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Calculate total sales generated by employees
-- in each department.
-- Display only departments whose total sales
-- exceed 50000.

-- KEY POINTS:
-- INNER JOIN connects employees with departments.
-- Another INNER JOIN connects employees with sales.
-- SUM() calculates department-wise sales.
-- GROUP BY groups the result by department.
-- HAVING filters departments with total sales > 50000.

-- Query:

SELECT d.department_name,
       ROUND(SUM(s.amount), 2) AS total_sales
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN sales s
ON e.employee_id = s.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.amount) > 50000;


-- =====================================================
-- QUESTION 45 – FULL JOIN EQUIVALENT IN MYSQL
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Display all customers and all orders.
-- Include matching and unmatched records.
--
-- KEY POINTS:
-- MySQL does not directly support FULL OUTER JOIN.
-- LEFT JOIN returns all customers and matching orders.
-- The second LEFT JOIN returns orders without customers.
-- UNION ALL combines both results.
-- IS NULL identifies orders without a matching customer.

-- Query:

SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount AS order_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id

UNION ALL

SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount AS order_amount
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- =====================================================
-- VERIFY TABLE RECORDS
-- =====================================================

SELECT * FROM employees;

SELECT * FROM departments;

SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM sales;
