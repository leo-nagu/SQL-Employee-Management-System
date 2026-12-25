
USE employee_management_db;

-- ==========================================
-- DAY 09: SQL SUBQUERIES
-- ==========================================

-- SECTION A: SINGLE-ROW SUBQUERIES

-- Q1. Employees earning more than company average salary
SELECT Name, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- Q2. Employee with maximum salary
SELECT Name, Salary
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);

-- Q3. Employees earning minimum salary
SELECT Name, Salary
FROM Employees
WHERE Salary = (
    SELECT MIN(Salary)
    FROM Employees
);

-- Q4. Employees working in the same department as Nagu
SELECT Name, Department_ID
FROM Employees
WHERE Department_ID = (
    SELECT Department_ID
    FROM Employees
    WHERE Name = 'Nagu'
);

-- ==========================================
-- SECTION B: MULTIPLE-ROW SUBQUERIES
-- ==========================================

-- Q5. Employees in departments located in Chennai or Bangalore
SELECT Name, Department_ID
FROM Employees
WHERE Department_ID IN (
    SELECT Department_ID
    FROM Departments
    WHERE Location IN ('Chennai', 'Bangalore')
);

-- Q6. Employees not belonging to HR or Finance
SELECT Name, Department_ID
FROM Employees
WHERE Department_ID NOT IN (
    SELECT Department_ID
    FROM Departments
    WHERE Department_Name IN ('HR', 'Finance')
);

-- Q7. Employees earning more than ANY employee in Department 2
SELECT Name, Salary
FROM Employees
WHERE Salary > ANY (
    SELECT Salary
    FROM Employees
    WHERE Department_ID = 2
);

-- Q8. Employees earning more than ALL employees in Department 3
SELECT Name, Salary
FROM Employees
WHERE Salary > ALL (
    SELECT Salary
    FROM Employees
    WHERE Department_ID = 3
);

-- ==========================================
-- SECTION C: CORRELATED SUBQUERIES
-- ==========================================

-- Q9. Employees earning more than their department average
SELECT e.Name, e.Salary
FROM Employees e
WHERE e.Salary > (
    SELECT AVG(e2.Salary)
    FROM Employees e2
    WHERE e2.Department_ID = e.Department_ID
);

-- Q10. Highest-paid employee in each department
SELECT e.Name, e.Salary, e.Department_ID
FROM Employees e
WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM Employees e2
    WHERE e2.Department_ID = e.Department_ID
);

-- Q11. Employees earning less than their department average
SELECT e.Name, e.Salary
FROM Employees e
WHERE e.Salary < (
    SELECT AVG(e2.Salary)
    FROM Employees e2
    WHERE e2.Department_ID = e.Department_ID
);

-- Q12. Employees older than their department average age
SELECT e.Name, e.Age
FROM Employees e
WHERE e.Age > (
    SELECT AVG(e2.Age)
    FROM Employees e2
    WHERE e2.Department_ID = e.Department_ID
);

-- ==========================================
-- SECTION D: EXISTS AND NOT EXISTS
-- ==========================================

-- Q13. Employees who have attendance records
SELECT e.*
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Attendance a
    WHERE a.Emp_ID = e.Emp_ID
);

-- Q14. Employees who have no attendance records
SELECT e.*
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Attendance a
    WHERE a.Emp_ID = e.Emp_ID
);

-- Q15. Employees who have at least one leave request
SELECT e.*
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Leave_Requests lr
    WHERE lr.Emp_ID = e.Emp_ID
);

-- Q16. Employees who have no performance records
SELECT e.*
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Performance p
    WHERE p.Emp_ID = e.Emp_ID
);

-- ==========================================
-- SECTION E: NESTED AND PRACTICAL SUBQUERIES
-- ==========================================

-- Q17. Employees earning more than IT department average salary
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE Department_ID = (
        SELECT Department_ID
        FROM Departments
        WHERE Department_Name = 'IT'
    )
);

-- Q18. Employees belonging to the department
-- with the highest average salary
SELECT *
FROM Employees
WHERE Department_ID = (
    SELECT Department_ID
    FROM Employees
    GROUP BY Department_ID
    ORDER BY AVG(Salary) DESC
    LIMIT 1
);

-- Q19. Employees earning more than their city average salary
SELECT e.Name, e.City, e.Salary
FROM Employees e
WHERE e.Salary > (
    SELECT AVG(e2.Salary)
    FROM Employees e2
    WHERE e2.City = e.City
);

-- Q20. Employees whose performance rating
-- is greater than company average rating
SELECT e.Name, p.Rating
FROM Employees e
INNER JOIN Performance p
ON e.Emp_ID = p.Emp_ID
WHERE p.Rating > (
    SELECT AVG(Rating)
    FROM Performance
);


