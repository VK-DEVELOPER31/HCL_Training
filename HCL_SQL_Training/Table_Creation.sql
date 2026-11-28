USE hcl;

-- =====================================================
-- QUESTION 1 – COLLEGE COURSE CATALOG
-- =====================================================

-- PROBLEM STATEMENT:
-- A college wants to store details of courses.
-- Each course has an ID, name, duration and fee.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies each course.
-- VARCHAR stores text.
-- INT stores whole numbers.
-- DECIMAL stores money values.

-- Query:
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10,2)
);


-- =====================================================
-- QUESTION 2 – HOSPITAL PATIENT RECORDS
-- =====================================================

-- PROBLEM STATEMENT:
-- A hospital wants to store patient details,
-- including patient ID, name, age, gender and city.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies each patient.
-- VARCHAR stores names, gender and city.
-- INT stores age.

-- Query:
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50)
);


-- =====================================================
-- QUESTION 3 – EMPLOYEE MANAGEMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- A company wants to store employee details,
-- including employee ID, name, department and salary.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies employees.
-- DECIMAL(10,2) stores salary accurately.

-- Query:
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);


-- =====================================================
-- QUESTION 4 – BANK ACCOUNT MANAGEMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- A bank wants to store account details.
-- Every account should have an ID, holder name,
-- account number, balance and account status.
-- The default account status should be Active.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies an account.
-- DEFAULT assigns a value automatically
-- when no value is provided for that column.

-- Query:
CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    account_number VARCHAR(20),
    balance DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Active'
);


-- =====================================================
-- QUESTION 5 – STUDENT REGISTRATION
-- =====================================================

-- PROBLEM STATEMENT:
-- A college wants to store student details.
-- Every student must have a unique email address.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies each student.
-- UNIQUE prevents duplicate email addresses.
-- NOT NULL ensures that a value must be provided.

-- Query:
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT
);


-- =====================================================
-- QUESTION 6 – PRODUCT INVENTORY
-- =====================================================

-- PROBLEM STATEMENT:
-- A shop wants to maintain product details.
-- Product price must be greater than zero.
-- Product quantity cannot be negative.

-- KEY POINTS:
-- CHECK validates a condition before accepting data.
-- DECIMAL stores product prices.
-- INT stores available quantity.

-- Query:
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2) CHECK (price > 0),
    quantity INT CHECK (quantity >= 0)
);


-- =====================================================
-- QUESTION 7 – ONLINE ORDER MANAGEMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- An online shopping company wants to store orders.
-- Every order must have an ID, customer name,
-- order date and order amount.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies each order.
-- DATE stores date values.
-- DEFAULT CURRENT_DATE automatically inserts today's date
-- when no order date is provided.

-- Query:
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    order_date DATE DEFAULT (CURRENT_DATE),
    order_amount DECIMAL(10,2)
);


-- =====================================================
-- QUESTION 8 – LIBRARY BOOK MANAGEMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- A library wants to store book details.
-- Each book has an ID, title, author and ISBN.
-- ISBN must be unique.

-- KEY POINTS:
-- PRIMARY KEY uniquely identifies each book.
-- UNIQUE prevents duplicate ISBN numbers.

-- Query:
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150),
    author VARCHAR(100),
    isbn VARCHAR(20) UNIQUE
);


-- =====================================================
-- QUESTION 9 – COMPANY DEPARTMENT MANAGEMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- A company wants to maintain department and employee details.
-- Every employee must belong to an existing department.

-- KEY POINTS:
-- A FOREIGN KEY connects two tables.
-- departments is the parent table.
-- employees is the child table.
-- department_id must exist in the departments table.

-- Query:

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE department_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- =====================================================
-- QUESTION 10 – COLLEGE COURSE ENROLLMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- A college wants to maintain students, courses
-- and their enrollment details.
-- A student can enroll in multiple courses.
-- A course can have multiple students.

-- KEY POINTS:
-- FOREIGN KEY connects related tables.
-- AUTO_INCREMENT generates IDs automatically.
-- ON DELETE CASCADE deletes related enrollment records
-- when the referenced student or course is deleted.
-- The enrollment table connects students and courses.

-- Query:

CREATE TABLE enrollment_students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE courses_enrollment (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,

    FOREIGN KEY (student_id)
    REFERENCES enrollment_students(student_id)
    ON DELETE CASCADE,

    FOREIGN KEY (course_id)
    REFERENCES courses_enrollment(course_id)
    ON DELETE CASCADE
);