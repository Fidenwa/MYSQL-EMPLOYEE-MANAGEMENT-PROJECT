CREATE DATABASE employee_management;

USE employee_management;

CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
title VARCHAR(100),
age INT CHECK (age >= 18),
salary DECIMAL(10,2) CHECK (salary > 0),
department_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id)
);

DESCRIBE departments;

DESCRIBE employees;

INSERT INTO departments
(department_id, department_name)
VALUES
(1, 'Information Technology'),
(2, 'Human Resources'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations');

SELECT * FROM departments;

INSERT INTO employees
(employee_id, first_name, last_name, title, age, salary, department_id)
VALUES
(101, 'John', 'Peter', 'Data Analyst', 28, 75000, 1);

INSERT INTO employees
(employee_id, first_name, last_name, title, age, salary, department_id)
VALUES
(102, 'Grace', 'Michael', 'HR Officer', 32, 48000, 2);

INSERT INTO employees
(employee_id, first_name, last_name, title, age, salary, department_id)
VALUES
(103, 'David', 'James', 'Accountant', 35, 62000, 3);

INSERT INTO employees
(employee_id, first_name, last_name, title, age, salary, department_id)
VALUES
(104, 'Sarah', 'Williams', 'Marketing Officer', 26, 45000, 4),
(105, 'Daniel', 'Samuel', 'Software Developer', 30, 85000, 1),
(106, 'Esther', 'Paul', 'Data Analyst', 27, 58000, 1),
(107, 'Michael', 'Brown', 'Project Assistant', 29, 42000, NULL);

SELECT * FROM departments;

SELECT * FROM employees;

UPDATE employees
SET salary = 55000
WHERE employee_id = 102;

SELECT first_name, last_name, salary
FROM employees
WHERE employee_id = 102;

UPDATE employees
SET title = 'Digital Marketing Specialist'
WHERE employee_id = 104;

SELECT first_name, last_name, title
FROM employees 
WHERE employee_id = 104;

UPDATE employees
SET salary = 70000
WHERE employee_id = 103;

SELECT first_name,last_name,salary
FROM employees
WHERE employee_id = 103;

UPDATE employees
SET department_id = 5
WHERE employee_id = 107;

SELECT employee_id, first_name, last_name,
department_id
FROM employees
WHERE employee_id = 107;

SELECT
employee_id,
first_name,
last_name,
title,
salary,
department_id
FROM employees
WHERE employee_id IN (102, 103, 104, 107);

DELETE FROM employees
WHERE employee_id = 106;

SELECT * FROM employees
WHERE employee_id = 106;

DELETE FROM employees
WHERE first_name = 'John'
AND last_name = 'Peter';

SELECT * FROM employees;

SELECT first_name, last_name, title, salary
FROM employees;

SELECT * 
FROM employees
WHERE salary > 50000;

SELECT * 
FROM employees
WHERE age < 30;

SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 80000;

SELECT *
FROM employees
WHERE department_id = 1;

SELECT *
FROM employees
WHERE title = 'Data Analyst';

SELECT *
FROM employees
WHERE age > 30
AND salary > 50000;

SELECT *
FROM employees
ORDER BY age ASC;

SELECT *
FROM employees
ORDER BY salary DESC;

SELECT *
FROM employees
ORDER BY first_name ASC;

SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;

SELECT COUNT(*) AS total_employees
FROM employees;

SELECT MAX(salary) AS lowest_salary
FROM employees;

SELECT MIN(salary) AS lowest_salary
FROM employees;

SELECT AVG(salary) AS average_salary
FROM employees;

SELECT SUM(salary) AS total_salary
FROM employees

SELECT AVG(age) AS average_age
FROM employees;

SELECT department_id,
COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

SELECT department_id,
AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

SELECT department_id,
MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;

SELECT department_id,
SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;

SELECT department_id,
AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 50000;

SELECT
    e.first_name,
    e.last_name,
    e.title,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.title,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Information Technology';

SELECT
    e.*,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.title,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.department_id
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT
    d.department_id,
    d.department_name,
    e.employee_id,
    e.first_name,
    e.last_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

SELECT
    d.department_name,
    e.employee_id,
    e.first_name,
    e.last_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

SELECT
    d.department_id,
    d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.title,
    e.department_id,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id

UNION ALL

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.title,
    d.department_id,
    d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.department_id
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.title,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > 50000;

SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    employee_id,
    first_name,
    last_name,
    department_id
FROM employees
WHERE department_id IS NULL;

SELECT
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;

SELECT
    d.department_name,
    MAX(e.salary) AS highest_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 50000;









