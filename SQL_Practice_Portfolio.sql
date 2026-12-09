-- SQL Practice Portfolio
-- Dialect: MySQL 8.0+
-- Topics: DDL, DML, filtering, sorting, aggregates, GROUP BY, HAVING,
--         INNER JOIN, LEFT JOIN, RIGHT JOIN, subqueries, UPDATE and DELETE.

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

-- 1. CREATE TABLE
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10, 2) NOT NULL,
    hire_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 2. INSERT records
INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'Engineering', 'Bengaluru'),
(2, 'Human Resources', 'Pune'),
(3, 'Finance', 'Mumbai'),
(4, 'Marketing', 'Delhi'),
(5, 'Research', 'Hyderabad');

INSERT INTO employees
(employee_id, employee_name, email, salary, hire_date, department_id) VALUES
(101, 'Aarav Sharma', 'aarav@example.com', 65000, '2023-01-15', 1),
(102, 'Diya Patel', 'diya@example.com', 72000, '2022-08-10', 1),
(103, 'Kabir Verma', 'kabir@example.com', 48000, '2024-03-20', 2),
(104, 'Meera Singh', 'meera@example.com', 55000, '2023-06-05', 3),
(105, 'Ishaan Gupta', 'ishaan@example.com', 60000, '2021-11-12', 4),
(106, 'Ananya Rao', 'ananya@example.com', 80000, '2020-04-18', 1),
(107, 'Rohan Das', 'rohan@example.com', 45000, '2024-07-01', NULL);

-- 3. SELECT all columns and selected columns
SELECT * FROM employees;

SELECT employee_name, salary
FROM employees;

-- 4. WHERE: filter records
SELECT *
FROM employees
WHERE salary > 60000;

SELECT *
FROM employees
WHERE department_id = 1 AND salary >= 65000;

-- 5. ORDER BY: sort results
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

SELECT employee_name, hire_date
FROM employees
ORDER BY hire_date ASC;

-- 6. Aggregate functions
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees;

-- 7. GROUP BY: calculate totals for each department
SELECT
    department_id,
    COUNT(*) AS employee_count,
    AVG(salary) AS average_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id;

-- 8. HAVING: filter grouped results
SELECT
    department_id,
    COUNT(*) AS employee_count,
    AVG(salary) AS average_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- 9. INNER JOIN: employees that have a matching department
SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- 10. LEFT JOIN: all employees, including those without a department
SELECT
    e.employee_name,
    d.department_name
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department_id = d.department_id;

-- 11. RIGHT JOIN: all departments, including those without employees
SELECT
    e.employee_name,
    d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department_id = d.department_id;

-- 12. Subquery: employees earning more than the overall average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- 13. Subquery: employees working in the Engineering department
SELECT employee_name, salary
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Engineering'
);

-- 14. UPDATE: revise an employee's salary
UPDATE employees
SET salary = 68000
WHERE employee_id = 101;

-- Verify the UPDATE
SELECT employee_id, employee_name, salary
FROM employees
WHERE employee_id = 101;

-- 15. DELETE: remove a specific sample employee
-- The WHERE clause is important: without it, every row could be deleted.
DELETE FROM employees
WHERE employee_id = 107;

-- Verify the DELETE
SELECT *
FROM employees
WHERE employee_id = 107;

-- 16. A combined query using JOIN, WHERE, GROUP BY, HAVING and ORDER BY
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments AS d
INNER JOIN employees AS e
    ON d.department_id = e.department_id
WHERE e.salary >= 50000
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) >= 1
ORDER BY average_salary DESC;
