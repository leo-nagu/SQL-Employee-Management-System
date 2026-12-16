
USE employee_management_db;

-- 1. Display all employees
SELECT * FROM Employees;

-- 2. Display all departments
SELECT * FROM Departments;

-- 3. Display employee name, salary and department name
SELECT
    Employees.Name,
    Employees.Salary,
    Departments.Department_Name
FROM Employees
INNER JOIN Departments
ON Employees.Department_ID = Departments.Department_ID;
