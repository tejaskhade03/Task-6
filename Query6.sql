CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE departments (department_id INT PRIMARY KEY,department_name VARCHAR(100));
CREATE TABLE employees (employee_id INT PRIMARY KEY,name VARCHAR(100),salary DECIMAL(10, 2),department_id INT,FOREIGN KEY (department_id) REFERENCES departments(department_id));

INSERT INTO departments VALUES(1, 'Engineering');
INSERT INTO departments VALUES(2, 'HR');
INSERT INTO departments VALUES(3, 'Sales');

INSERT INTO employees VALUES(101, 'Alice', 70000, 1);
INSERT INTO employees VALUES(102, 'Bob', 80000, 1);
INSERT INTO employees VALUES(103, 'Carol', 50000, 2);
INSERT INTO employees VALUES(104, 'Dave', 45000, 2);
INSERT INTO employees VALUES(105, 'Eve', 60000, 3);
INSERT INTO employees VALUES(106, 'Frank', 65000, 3);

SELECT name,salary,(SELECT AVG(salary) FROM employees) AS avg_salary FROM employees;

SELECT e1.name,e1.salary FROM employees e1 WHERE e1.salary > (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department_id = e1.department_id);

SELECT e1.name, e1.salary,(SELECT AVG(e2.salary) FROM employees e2
WHERE e2.department_id = e1.department_id) AS dept_avg_salary FROM employees e1;

SELECT name, salary FROM employees
WHERE department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Engineering', 'Sales'));

SELECT department_name FROM departments d WHERE EXISTS (SELECT 1 FROM employees e
WHERE e.department_id = d.department_id);

SELECT name, salary FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);






