
USE employee_management_db;

-- ==========================================
-- DAY 10: UNION, UNION ALL AND CTE
-- ==========================================

-- SECTION A: UNION

-- Q1. Combine employee cities and department locations
SELECT City
FROM Employees
UNION
SELECT Location
FROM Departments;

-- Q2. Display employees from Chennai and Bangalore
SELECT Name, City
FROM Employees
WHERE City = 'Chennai'
UNION
SELECT Name, City
FROM Employees
WHERE City = 'Bangalore';

-- Q3. Combine employee names and department names
SELECT Name AS All_Names
FROM Employees
UNION
SELECT Department_Name
FROM Departments;

-- Q4. Combine cities and locations, sort alphabetically
SELECT City AS Place
FROM Employees
UNION
SELECT Location
FROM Departments
ORDER BY Place ASC;


-- ==========================================
-- SECTION B: UNION ALL
-- ==========================================

-- Q5. Combine cities and locations including duplicates
SELECT City
FROM Employees
UNION ALL
SELECT Location
FROM Departments;

-- Q6. Display employees from Chennai and Coimbatore
SELECT Name, City
FROM Employees
WHERE City = 'Chennai'
UNION ALL
SELECT Name, City
FROM Employees
WHERE City = 'Coimbatore';

-- Q7. Employees earning above 40000 OR older than 25
SELECT Name
FROM Employees
WHERE Salary > 40000
UNION ALL
SELECT Name
FROM Employees
WHERE Age > 25;

-- Q8. Combine employees from Chennai and Coimbatore
-- and sort by city
SELECT Name, City
FROM Employees
WHERE City = 'Chennai'
UNION ALL
SELECT Name, City
FROM Employees
WHERE City = 'Coimbatore'
ORDER BY City ASC;


-- ==========================================
-- SECTION C: INTERSECT, EXCEPT AND EXISTS
-- ==========================================

-- Q9. Find common cities and department locations
-- MySQL 8.0.31+
SELECT City
FROM Employees
INTERSECT
SELECT Location
FROM Departments;

-- Q10. Find employee cities not present in department locations
-- MySQL 8.0.31+
SELECT City
FROM Employees
EXCEPT
SELECT Location
FROM Departments;

-- Q11. Employees who have attendance records
SELECT e.Emp_ID, e.Name
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Attendance a
    WHERE a.Emp_ID = e.Emp_ID
);

-- Q12. Employees who have no leave requests
SELECT e.Emp_ID, e.Name
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Leave_Requests l
    WHERE l.Emp_ID = e.Emp_ID
);


-- ==========================================
-- SECTION D: CTE BASICS
-- ==========================================

-- Q13. Employees earning above company average salary
WITH Average_Salary AS (
    SELECT AVG(Salary) AS avg_salary
    FROM Employees
)
SELECT Name, Salary
FROM Employees
WHERE Salary > (
    SELECT avg_salary
    FROM Average_Salary
);

-- Q14. Employees earning more than 40000
WITH High_Salary AS (
    SELECT *
    FROM Employees
    WHERE Salary > 40000
)
SELECT *
FROM High_Salary;

-- Q15. Employee earning maximum salary
WITH Maximum_Salary AS (
    SELECT MAX(Salary) AS max_salary
    FROM Employees
)
SELECT Name, Salary
FROM Employees
WHERE Salary = (
    SELECT max_salary
    FROM Maximum_Salary
);

-- Q16. Employees older than 25
WITH Greater_Age AS (
    SELECT *
    FROM Employees
    WHERE Age > 25
)
SELECT *
FROM Greater_Age;


-- ==========================================
-- SECTION E: PRACTICAL CTE
-- ==========================================

-- Q17. Department-wise average salary
WITH Department_Avg AS (
    SELECT
        Department_ID,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department_ID
)
SELECT
    d.Department_Name,
    da.Average_Salary
FROM Department_Avg da
INNER JOIN Departments d
ON da.Department_ID = d.Department_ID;

-- Q18. Departments with total salary above 70000
WITH Total_Salary AS (
    SELECT
        Department_ID,
        SUM(Salary) AS Total_Salary
    FROM Employees
    GROUP BY Department_ID
)
SELECT
    d.Department_Name,
    t.Total_Salary
FROM Total_Salary t
INNER JOIN Departments d
ON t.Department_ID = d.Department_ID
WHERE t.Total_Salary > 70000;

-- Q19. Highest-paid employee in each department
WITH Department_Max_Salary AS (
    SELECT
        Department_ID,
        MAX(Salary) AS Max_Salary
    FROM Employees
    GROUP BY Department_ID
)
SELECT
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
INNER JOIN Department_Max_Salary m
ON e.Department_ID = m.Department_ID
AND e.Salary = m.Max_Salary
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- Q20. Employees earning above their department average
WITH Department_Avg_Salary AS (
    SELECT
        Department_ID,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department_ID
)
SELECT
    e.Name,
    e.Salary,
    a.Average_Salary
FROM Employees e
INNER JOIN Department_Avg_Salary a
ON e.Department_ID = a.Department_ID
WHERE e.Salary > a.Average_Salary;

-- ==========================================
-- END OF DAY 10
-- ==========================================
