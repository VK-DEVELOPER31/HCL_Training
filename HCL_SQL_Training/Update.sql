
USE hcl;

-- =====================================================
-- QUESTION 26 – CORRECT PATIENT CONTACT NUMBER
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- Patient 1003 has an incorrect contact number.
-- Update the contact number to 9876543212.

-- KEY POINTS:
-- UPDATE modifies existing records.
-- SET specifies the new value.
-- WHERE identifies the particular patient.
-- Only patient 1003 should be updated.

-- Query:

UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;


-- =====================================================
-- QUESTION 27 – UPDATE EMPLOYEE DEPARTMENT
-- LEVEL: EASY
-- =====================================================

-- PROBLEM STATEMENT:
-- All employees working in the Support department
-- are moved to the Customer Success department.

-- KEY POINTS:
-- WHERE department = 'Support' selects all Support employees.
-- UPDATE changes the department for every matching row.
-- Multiple records can be updated using one query.

-- Query:

UPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';


-- =====================================================
-- QUESTION 28 – INCREASE PRODUCT PRICE BY 8%
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Increase the price of all Laptop products by 8%.

-- KEY POINTS:
-- UPDATE changes the existing product prices.
-- price * 1.08 increases the price by 8%.
-- WHERE category = 'Laptop' selects only Laptop products.

-- Query:

UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';


-- =====================================================
-- QUESTION 29 – UPDATE DELIVERY CHARGES
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Set delivery_charge to 75.00 for orders
-- whose total_amount is between 1000 and 5000.
-- Both boundary values are included.

-- KEY POINTS:
-- BETWEEN checks the amount range.
-- It includes both 1000 and 5000.
-- Orders outside this range remain unchanged.

-- Query:

UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000 AND 5000;


-- =====================================================
-- QUESTION 30 – UPGRADE CUSTOMER MEMBERSHIP
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Customers who have spent at least 75000
-- should receive Gold membership and a 15% discount.

-- KEY POINTS:
-- >= means greater than or equal to.
-- Multiple columns can be updated in one SET clause.
-- Comma separates the columns being updated.

-- Query:

UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000;


-- =====================================================
-- QUESTION 31 – UPDATE LIBRARY BOOK AVAILABILITY
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Set available_copies to 5 for all books
-- belonging to Programming or Database categories.

-- KEY POINTS:
-- IN checks multiple category values.
-- It is an alternative to using multiple OR conditions.
-- Only matching book records are updated.

-- Query:

UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');


-- =====================================================
-- QUESTION 32 – UPDATE EMPLOYEE BONUS
-- LEVEL: MEDIUM
-- =====================================================

-- PROBLEM STATEMENT:
-- Employees with 3 to 6 years of experience
-- should receive a bonus equal to 10% of salary.

-- KEY POINTS:
-- BETWEEN checks the experience range.
-- salary * 0.10 calculates 10% of salary.
-- The calculated amount is stored in the bonus column.

-- Query:

UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;


-- =====================================================
-- QUESTION 33 – UPDATE FLIGHT STATUS
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Change the status to Delayed for flights
-- originating from Chennai or Coimbatore
-- whose current status is Scheduled.

-- KEY POINTS:
-- IN checks multiple source cities.
-- AND combines the city and status conditions.
-- Both conditions must be satisfied.

-- Query:

UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
AND status = 'Scheduled';


-- =====================================================
-- QUESTION 34 – UPDATE EMPLOYEE DESIGNATION
-- AND INCREASE SALARY
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Promote employees who:
-- 1. Have the designation Software Engineer.
-- 2. Have at least 5 years of experience.
--
-- Change their designation to Senior Software Engineer
-- and increase their salary by 12%.

-- KEY POINTS:
-- UPDATE can modify multiple columns together.
-- >= 5 checks for at least 5 years of experience.
-- salary * 1.12 increases salary by 12%.
-- Both WHERE conditions must be satisfied.

-- Query:

UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
AND experience_years >= 5;


-- =====================================================
-- QUESTION 35 – UPDATE PRODUCT STOCK AND STATUS
-- LEVEL: HARD
-- =====================================================

-- PROBLEM STATEMENT:
-- Products belonging to Electronics or Accessories
-- with stock below 10 must be restocked.
--
-- Increase stock_quantity by 20 units
-- and change status to In Stock.

-- KEY POINTS:
-- IN checks multiple product categories.
-- < 10 selects products with stock below 10.
-- stock_quantity + 20 adds 20 to existing stock.
-- Multiple columns can be updated together.
-- Both WHERE conditions must be satisfied.

-- Query:

UPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
AND stock_quantity < 10;


-- =====================================================
-- VERIFY UPDATED RECORDS
-- =====================================================

SELECT * FROM patients;

SELECT * FROM employees;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM customers;

SELECT * FROM books;

SELECT * FROM flights;

SELECT * FROM inventory;
