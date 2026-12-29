
USE employee_management_db;

-- ==========================================
-- SECTION A: LEAD()
-- ==========================================

-- Q1. Next employee salary
SELECT
    Name,
    Salary,
    LEAD(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Next_Salary
FROM Employees;

-- Q2. Next salary based on descending order
SELECT
    Name,
    Salary,
    LEAD(Salary) OVER(
        ORDER BY Salary DESC
    ) AS Next_Salary
FROM Employees;

-- Q3. Department name and next employee salary
SELECT
    e.Name,
    d.Department_Name,
    e.Salary,
    LEAD(e.Salary) OVER(
        PARTITION BY e.Department_ID
        ORDER BY e.Salary DESC
    ) AS Next_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- Q4. Department-wise next employee salary
SELECT
    Name,
    Department_ID,
    Salary,
    LEAD(Salary) OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Next_Salary
FROM Employees;


-- ==========================================
-- SECTION B: LAG()
-- ==========================================

-- Q5. Previous employee salary
SELECT
    Name,
    Salary,
    LAG(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Previous_Salary
FROM Employees;

-- Q6. Previous salary based on ascending order
SELECT
    Name,
    Salary,
    LAG(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Previous_Salary
FROM Employees;

-- Q7. Department name and previous employee salary
SELECT
    e.Name,
    d.Department_Name,
    e.Salary,
    LAG(e.Salary) OVER(
        PARTITION BY e.Department_ID
        ORDER BY e.Salary DESC
    ) AS Previous_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- Q8. Department-wise previous employee salary
SELECT
    Name,
    Department_ID,
    Salary,
    LAG(Salary) OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Previous_Salary
FROM Employees;


-- ==========================================
-- SECTION C: LEAD() + LAG()
-- ==========================================

-- Q9. Next and previous salary
SELECT
    Name,
    Salary,
    LEAD(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Next_Salary,
    LAG(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Previous_Salary
FROM Employees;

-- Q10. Department-wise next and previous salary
SELECT
    Name,
    Department_ID,
    Salary,
    LEAD(Salary) OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Next_Salary,
    LAG(Salary) OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Previous_Salary
FROM Employees;

-- Q11. Difference between current and next salary
SELECT
    Name,
    Salary,
    LEAD(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Next_Salary,
    Salary - LEAD(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Salary_Difference
FROM Employees;

-- Q12. Difference between current and previous salary
SELECT
    Name,
    Salary,
    LAG(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Previous_Salary,
    Salary - LAG(Salary) OVER(
        ORDER BY Salary ASC
    ) AS Salary_Difference
FROM Employees;


-- ==========================================
-- SECTION D: VIEWS
-- ==========================================

-- Q13. Create IT employees view
CREATE OR REPLACE VIEW IT_Employees AS
SELECT
    e.Emp_ID,
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
WHERE d.Department_Name = 'IT';

-- Q14. Retrieve IT employees
SELECT *
FROM IT_Employees;

-- Q15. Create high salary employees view
CREATE OR REPLACE VIEW High_Salary AS
SELECT
    Name,
    Salary
FROM Employees
WHERE Salary > 40000;

-- Retrieve high salary employees
SELECT *
FROM High_Salary;

-- Q16. Create employee department view
CREATE OR REPLACE VIEW Employee_Department AS
SELECT
    e.Name,
    e.Salary,
    d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- Retrieve employee department details
SELECT *
FROM Employee_Department;


-- ==========================================
-- SECTION E: REAL-WORLD SQL PROBLEMS
-- ==========================================

-- Q17. Department-wise next employee salary
SELECT
    e.Name,
    d.Department_Name,
    e.Salary,
    LEAD(e.Salary) OVER(
        PARTITION BY e.Department_ID
        ORDER BY e.Salary DESC
    ) AS Next_Employee_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;

-- Q18. Employees whose salary is greater than
-- their previous employee salary
WITH Employee_Salary AS (
    SELECT
        Name,
        Salary,
        LAG(Salary) OVER(
            ORDER BY Salary ASC
        ) AS Previous_Salary
    FROM Employees
)
SELECT
    Name,
    Salary,
    Previous_Salary
FROM Employee_Salary
WHERE Salary > Previous_Salary;

-- Q19. Department-wise average salary view
CREATE OR REPLACE VIEW Department_Salary AS
SELECT
    d.Department_Name,
    AVG(e.Salary) AS Average_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Retrieve department salary
SELECT *
FROM Department_Salary;

-- Q20. Drop High_Salary view
DROP VIEW IF EXISTS High_Salary;

-- ==========================================
-- END OF DAY 12
-- ==========================================
