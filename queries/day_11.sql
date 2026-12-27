
USE employee_management_db;

-- =====================================
-- SECTION A: OVER()
-- =====================================

-- Q1. Company average salary
SELECT
    Name,
    Salary,
    AVG(Salary) OVER() AS Company_Average
FROM Employees;

-- Q2. Company maximum salary
SELECT
    Name,
    Salary,
    MAX(Salary) OVER() AS Company_Maximum
FROM Employees;

-- Q3. Company minimum salary
SELECT
    Name,
    Salary,
    MIN(Salary) OVER() AS Company_Minimum
FROM Employees;

-- Q4. Company total salary
SELECT
    Name,
    Salary,
    SUM(Salary) OVER() AS Company_Total
FROM Employees;


-- =====================================
-- SECTION B: PARTITION BY
-- =====================================

-- Q5. Department-wise average salary
SELECT
    Name,
    Department_ID,
    Salary,
    AVG(Salary) OVER(
        PARTITION BY Department_ID
    ) AS Department_Average
FROM Employees;

-- Q6. Department-wise maximum salary
SELECT
    Name,
    Department_ID,
    Salary,
    MAX(Salary) OVER(
        PARTITION BY Department_ID
    ) AS Department_Maximum
FROM Employees;

-- Q7. Department-wise minimum salary
SELECT
    Name,
    Department_ID,
    Salary,
    MIN(Salary) OVER(
        PARTITION BY Department_ID
    ) AS Department_Minimum
FROM Employees;

-- Q8. Department-wise total salary
SELECT
    Name,
    Department_ID,
    Salary,
    SUM(Salary) OVER(
        PARTITION BY Department_ID
    ) AS Department_Total
FROM Employees;


-- =====================================
-- SECTION C: ROW_NUMBER()
-- =====================================

-- Q9. Unique row number based on salary
SELECT
    Name,
    Salary,
    ROW_NUMBER() OVER(
        ORDER BY Salary DESC
    ) AS Row_Num
FROM Employees;

-- Q10. Department-wise row number
SELECT
    Name,
    Department_ID,
    Salary,
    ROW_NUMBER() OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Department_Row
FROM Employees;

-- Q11. Highest-paid employee in each department
WITH Employee_Ranking AS (
    SELECT
        Name,
        Department_ID,
        Salary,
        ROW_NUMBER() OVER(
            PARTITION BY Department_ID
            ORDER BY Salary DESC
        ) AS Row_Num
    FROM Employees
)
SELECT
    Name,
    Department_ID,
    Salary
FROM Employee_Ranking
WHERE Row_Num = 1;

-- Q12. Second highest-paid employee in each department
WITH Employee_Ranking AS (
    SELECT
        Name,
        Department_ID,
        Salary,
        ROW_NUMBER() OVER(
            PARTITION BY Department_ID
            ORDER BY Salary DESC
        ) AS Row_Num
    FROM Employees
)
SELECT
    Name,
    Department_ID,
    Salary
FROM Employee_Ranking
WHERE Row_Num = 2;


-- =====================================
-- SECTION D: RANK() AND DENSE_RANK()
-- =====================================

-- Q13. Company salary ranking
SELECT
    Name,
    Salary,
    RANK() OVER(
        ORDER BY Salary DESC
    ) AS Employee_Rank
FROM Employees;

-- Q14. Department-wise salary ranking
SELECT
    Name,
    Department_ID,
    Salary,
    RANK() OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Department_Rank
FROM Employees;

-- Q15. Company dense ranking
SELECT
    Name,
    Salary,
    DENSE_RANK() OVER(
        ORDER BY Salary DESC
    ) AS Dense_Rank
FROM Employees;

-- Q16. Top 3 salary ranks in each department
WITH Salary_Ranking AS (
    SELECT
        Name,
        Department_ID,
        Salary,
        DENSE_RANK() OVER(
            PARTITION BY Department_ID
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM Employees
)
SELECT
    Name,
    Department_ID,
    Salary,
    Salary_Rank
FROM Salary_Ranking
WHERE Salary_Rank <= 3;


-- =====================================
-- SECTION E: REAL-WORLD PROBLEMS
-- =====================================

-- Q17. Highest-paid employee in each department
WITH RankSalary AS (
    SELECT
        Name,
        Salary,
        Department_ID,
        DENSE_RANK() OVER(
            PARTITION BY Department_ID
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM Employees
)
SELECT
    Name,
    Salary,
    Department_ID
FROM RankSalary
WHERE Salary_Rank = 1;

-- Q18. Employees earning above department average
WITH AverageSalary AS (
    SELECT
        Name,
        Salary,
        Department_ID,
        AVG(Salary) OVER(
            PARTITION BY Department_ID
        ) AS Department_Average
    FROM Employees
)
SELECT
    Name,
    Salary,
    Department_ID,
    Department_Average
FROM AverageSalary
WHERE Salary > Department_Average;

-- Q19. Employee salary rank within department
SELECT
    Name,
    Salary,
    Department_ID,
    RANK() OVER(
        PARTITION BY Department_ID
        ORDER BY Salary DESC
    ) AS Salary_Rank
FROM Employees;

-- Q20. Second highest distinct salary in company
WITH SecondRank AS (
    SELECT
        Name,
        Salary,
        DENSE_RANK() OVER(
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM Employees
)
SELECT
    Name,
    Salary
FROM SecondRank
WHERE Salary_Rank = 2;

-- =====================================
-- END OF DAY 11
-- =====================================
