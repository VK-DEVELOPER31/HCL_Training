USE hcl;

-- =====================================================
-- QUESTION 11 – INSERT COLLEGE COURSE DETAILS
-- =====================================================

-- PROBLEM STATEMENT:
-- Insert three course records into the courses table.
-- Each record should contain course ID, course name,
-- duration in months and course fee.

-- KEY POINTS:
-- INSERT INTO adds new records.
-- VALUES provides the values for each column.
-- Multiple records can be inserted in one query.

-- Query:

INSERT INTO courses
(course_id, course_name, duration_months, course_fee)
VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);


-- =====================================================
-- QUESTION 12 – INSERT HOSPITAL PATIENT DETAILS
-- =====================================================

-- PROBLEM STATEMENT:
-- Insert three patient records into the patients table.
-- Store patient ID, name, age, gender and city.

-- KEY POINTS:
-- Text values must be enclosed in single quotes.
-- Numeric values do not require quotes.

-- Query:

INSERT INTO patients
(patient_id, patient_name, age, gender, city)
VALUES
(201, 'Arun Kumar', 35, 'Male', 'Chennai'),
(202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
(203, 'Karthik Raj', 42, 'Male', 'Madurai');


-- =====================================================
-- QUESTION 13 – INSERT EMPLOYEE DETAILS
-- =====================================================

-- PROBLEM STATEMENT:
-- Insert three employee records into the employees table.
-- Store employee ID, name, department and salary.

-- KEY POINTS:
-- DECIMAL values can contain decimal points.
-- Each inserted record must match the column order.

-- Query:

INSERT INTO employees
(employee_id, employee_name, department, salary)
VALUES
(301, 'Meena Krishnan', 'HR', 42000.00),
(302, 'Rahul Kumar', 'IT', 58000.00),
(303, 'Divya Raj', 'Finance', 51000.00);


-- =====================================================
-- QUESTION 14 – INSERT BANK ACCOUNT DETAILS
-- =====================================================

-- PROBLEM STATEMENT:
-- Insert three bank account records.
-- The status column has a default value of Active.
-- Do not provide the status manually.

-- KEY POINTS:
-- DEFAULT automatically inserts the predefined value.
-- We can skip a column when it has a DEFAULT value.
-- Here, status will automatically become 'Active'.

-- Query:

INSERT INTO bank_accounts
(account_id, account_holder, account_number, balance)
VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);


-- =====================================================
-- QUESTION 15 – STUDENT COURSE ENROLLMENT
-- =====================================================

-- PROBLEM STATEMENT:
-- Insert student details, course details
-- and student enrollment records.
-- Enrollment status should automatically be Active.

-- KEY POINTS:
-- Insert parent table records before child table records.
-- Students and courses are parent tables.
-- Enrollments is the child table.
-- FOREIGN KEY values must exist in parent tables.
-- DEFAULT automatically assigns Active status.

-- STEP 1: INSERT STUDENT DETAILS

INSERT INTO students
(student_id, student_name, email, age)
VALUES
(501, 'Arun Prakash', 'arun@example.com', 20),
(502, 'Kavya Devi', 'kavya@example.com', 19),
(503, 'Rohit Kumar', 'rohit@example.com', 21);


-- STEP 2: INSERT COURSE DETAILS

-- We use courses_enrollment here because
-- the courses table was already created in Question 1.

INSERT INTO courses_enrollment
(course_id, course_name)
VALUES
(601, 'Python Programming'),
(602, 'Data Science');


-- STEP 3: INSERT ENROLLMENT DETAILS

-- Students and courses must already exist.
-- enrollment_status is omitted so its DEFAULT value applies.
-- This assumes enrollments was created with
-- enrollment_status VARCHAR(20) DEFAULT 'Active'.

INSERT INTO enrollments
(enrollment_id, student_id, course_id)
VALUES
(701, 501, 601),
(702, 502, 601),
(703, 503, 602);


-- =====================================================
-- DISPLAY INSERTED RECORDS
-- =====================================================

SELECT * FROM courses;

SELECT * FROM patients;

SELECT * FROM employees;

SELECT * FROM bank_accounts;

SELECT * FROM students;

SELECT * FROM courses_enrollment;

SELECT * FROM enrollments;