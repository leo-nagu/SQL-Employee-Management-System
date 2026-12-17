
-- SQL Day 2: ORDER BY

USE employee_management_db;

-- 1. Salary Ascending Order
SELECT *
FROM Employees
ORDER BY Salary ASC;

-- 2. Salary Descending Order
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 3. Default Sorting
SELECT *
FROM Employees
ORDER BY Salary;

-- 4. Age Ascending
SELECT Name, Age
FROM Employees
ORDER BY Age ASC;

-- 5. Name A to Z
SELECT Name
FROM Employees
ORDER BY Name ASC;

-- 6. Name Z to A
SELECT Name
FROM Employees
ORDER BY Name DESC;

-- 7. Multiple Column Sorting
SELECT Name, Department_ID, Salary
FROM Employees
ORDER BY Department_ID ASC, Salary DESC;

-- 8. WHERE + ORDER BY
SELECT *
FROM Employees
WHERE Salary > 30000
ORDER BY Salary DESC;

-- 9. DISTINCT + ORDER BY
SELECT DISTINCT City
FROM Employees
ORDER BY City ASC;

-- 10. ORDER BY + LIMIT
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 5;

-- 11. Lowest 3 Salaries
SELECT *
FROM Employees
ORDER BY Salary ASC
LIMIT 3;

-- 12. ORDER BY with Expression
SELECT
    Name,
    Salary,
    Salary + 5000 AS Total_Salary
FROM Employees
ORDER BY Total_Salary DESC;

-- 13. NULL Sorting (if NULL values exist)
SELECT Name, Salary
FROM Employees
ORDER BY Salary ASC;

SELECT Name, Salary
FROM Employees
ORDER BY Salary DESC;
