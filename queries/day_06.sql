
USE employee_management_db;

-- DAY 6: SQL JOINS

-- 1. INNER JOIN
SELECT
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- 2. LEFT JOIN
SELECT
    e.Name,
    d.Department_Name
FROM Employees e
LEFT JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- 3. RIGHT JOIN
SELECT
    d.Department_Name,
    e.Name
FROM Employees e
RIGHT JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- 4. INNER JOIN with WHERE
SELECT
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
WHERE e.Salary > 40000;

-- 5. LEFT JOIN with ORDER BY
SELECT
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
LEFT JOIN Departments d
ON e.Department_ID = d.Department_ID
ORDER BY e.Salary DESC;

-- 6. RIGHT JOIN with WHERE
SELECT
    d.Department_Name,
    e.Name
FROM Employees e
RIGHT JOIN Departments d
ON e.Department_ID = d.Department_ID
WHERE d.Location = 'Chennai';

-- 7. JOIN with COUNT and GROUP BY
SELECT
    d.Department_Name,
    COUNT(e.Emp_ID) AS Total_Employees
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- 8. JOIN with AVG
SELECT
    d.Department_Name,
    AVG(e.Salary) AS Average_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- 9. JOIN with MAX
SELECT
    d.Department_Name,
    MAX(e.Salary) AS Highest_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- 10. JOIN with SUM
SELECT
    d.Department_Name,
    SUM(e.Salary) AS Total_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_ID, d.Department_Name;
