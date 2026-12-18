
-- ==========================================
-- DAY 03: AGGREGATE FUNCTIONS
-- Project: Employee Management DB
-- ==========================================

USE employee_management_db;

-- 1. COUNT(*) - Count all employees
SELECT COUNT(*) AS Total_Employees
FROM Employees;

-- 2. COUNT(column) - Count non-NULL names
SELECT COUNT(Name) AS Total_Names
FROM Employees;

-- 3. COUNT(DISTINCT) - Count unique cities
SELECT COUNT(DISTINCT City) AS Unique_Cities
FROM Employees;

-- 4. SUM() - Calculate total salary
SELECT SUM(Salary) AS Total_Salary
FROM Employees;

-- 5. AVG() - Calculate average salary
SELECT AVG(Salary) AS Average_Salary
FROM Employees;

-- 6. MIN() - Find minimum salary
SELECT MIN(Salary) AS Minimum_Salary
FROM Employees;

-- 7. MAX() - Find maximum salary
SELECT MAX(Salary) AS Maximum_Salary
FROM Employees;

-- 8. GROUP BY with COUNT()
SELECT
    Department_ID,
    COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department_ID;

-- 9. GROUP BY with SUM()
SELECT
    Department_ID,
    SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department_ID;

-- 10. GROUP BY with AVG()
SELECT
    Department_ID,
    AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department_ID;

-- 11. GROUP BY with MIN() and MAX()
SELECT
    Department_ID,
    MIN(Salary) AS Minimum_Salary,
    MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY Department_ID;

-- 12. HAVING - Filter departments by total salary
SELECT
    Department_ID,
    SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department_ID
HAVING SUM(Salary) > 70000;

-- 13. ORDER BY - Highest average salary first
SELECT
    Department_ID,
    AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department_ID
ORDER BY Average_Salary DESC;

-- 14. WHERE + GROUP BY + HAVING
SELECT
    Department_ID,
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Total_Salary
FROM Employees
WHERE Salary > 30000
GROUP BY Department_ID
HAVING COUNT(*) > 1;

