
USE hcl;

-- =====================================================
-- QUESTION 16 – FIND ACTIVE EMPLOYEES
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- A company wants to identify employees who are
-- currently working in the organization.
-- Display employee ID, employee name and department
-- only for employees whose status is Active.

-- KEY POINTS:
-- WHERE filters records based on a condition.
-- = checks whether two values are equal.
-- 'Active' is a text value, so use single quotes.

-- Query:

SELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active';


-- =====================================================
-- QUESTION 17 – FIND EMPLOYEES FROM SELECTED DEPARTMENTS
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- A company wants to identify employees working
-- in either the IT or Finance department.
-- Display employee name, department and salary.

-- KEY POINTS:
-- IN checks whether a value matches any value
-- from a given list.
-- It is a shorter alternative to multiple OR conditions.

-- Query:

SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance');


-- =====================================================
-- QUESTION 18 – FIND PRODUCTS WITHIN A PRICE RANGE
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- An online store wants to identify products
-- priced between 1000 and 5000.
-- Display product name and price.

-- KEY POINTS:
-- BETWEEN checks whether a value is within a range.
-- BETWEEN includes both the starting and ending values.
-- AND is used to specify the lower and upper limits.

-- Query:

SELECT product_name, price
FROM products
WHERE price BETWEEN 1000 AND 5000;


-- =====================================================
-- QUESTION 19 – FIND CUSTOMERS BY NAME PATTERN
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- A retail company wants to find customers
-- whose names start with the letter A.
-- Display customer ID and customer name.

-- KEY POINTS:
-- LIKE is used for pattern matching.
-- 'A%' means the name must start with A.
-- % represents zero or more characters.

-- Query:

SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';


-- =====================================================
-- QUESTION 20 – FIND EMPLOYEES WITH SALARY RANGE
-- AND DEPARTMENT
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Find employees from IT or Finance departments
-- whose salary is between 50000 and 80000.
-- Display employee name, department and salary.

-- KEY POINTS:
-- IN checks multiple department values.
-- BETWEEN checks the salary range.
-- AND combines both conditions.
-- Both conditions must be satisfied.

-- Query:

SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 80000;


-- =====================================================
-- QUESTION 21 – FIND PRODUCTS BY CATEGORY
-- AND NAME PATTERN
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Find products belonging to Laptop or Mobile category
-- whose product names contain the word Pro.
-- Display product name, category and price.

-- KEY POINTS:
-- IN checks whether category is Laptop or Mobile.
-- LIKE '%Pro%' checks whether the name contains Pro.
-- % before and after Pro allows characters on both sides.
-- AND ensures both conditions are satisfied.

-- Query:

SELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
AND product_name LIKE '%Pro%';


-- =====================================================
-- QUESTION 22 – FIND ORDERS WITHIN AMOUNT RANGE
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Find orders placed in 2025 with an amount
-- between 2000 and 10000.
-- Display order ID, customer name and total amount.

-- KEY POINTS:
-- = checks the order year.
-- BETWEEN checks the order amount range.
-- AND combines both conditions.

-- Query:

SELECT order_id, customer_name, total_amount
FROM orders
WHERE order_year = 2025
AND total_amount BETWEEN 2000 AND 10000;


-- =====================================================
-- QUESTION 23 – FIND CUSTOMERS BY CITY
-- AND NAME PATTERN
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Find customers from Chennai or Coimbatore
-- whose names end with the letter a.
-- Display customer ID, customer name and city.

-- KEY POINTS:
-- IN checks whether the city is Chennai or Coimbatore.
-- LIKE '%a' checks whether the name ends with a.
-- % before a allows any characters before the last letter.

-- Query:

SELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
AND customer_name LIKE '%a';


-- =====================================================
-- QUESTION 24 – FIND EMPLOYEES USING MULTIPLE CONDITIONS
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Find experienced employees who:
-- 1. Belong to IT, Data Science or Engineering.
-- 2. Have between 3 and 8 years of experience.
-- 3. Have the letter a in their name.
-- Display employee name, department, experience and salary.

-- KEY POINTS:
-- IN checks multiple department names.
-- BETWEEN checks the experience range.
-- LIKE '%a%' checks whether the name contains a.
-- AND combines all three conditions.
-- Every condition must be satisfied.

-- Query:

SELECT employee_name, department, experience_years, salary
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
AND experience_years BETWEEN 3 AND 8
AND employee_name LIKE '%a%';


-- =====================================================
-- QUESTION 25 – FIND SUITABLE PRODUCTS FOR A PROMOTION
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Find products that:
-- 1. Belong to Electronics, Accessories or Computer.
-- 2. Have a price between 2000 and 50000.
-- 3. Start with Smart or Pro.
-- Display product ID, product name, category and price.

-- KEY POINTS:
-- IN checks the allowed categories.
-- BETWEEN checks the product price range.
-- LIKE 'Smart%' checks names starting with Smart.
-- LIKE 'Pro%' checks names starting with Pro.
-- OR allows either name pattern to match.
-- AND combines the category, price and name conditions.

-- Query:

SELECT product_id, product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
AND price BETWEEN 2000 AND 50000
AND (
    product_name LIKE 'Smart%'
    OR product_name LIKE 'Pro%'
);


-- =====================================================
-- DISPLAY TABLE RECORDS
-- =====================================================

-- Use these SELECT statements to verify table data.

SELECT * FROM employees;

SELECT * FROM products;

SELECT * FROM customers;

SELECT * FROM orders;
