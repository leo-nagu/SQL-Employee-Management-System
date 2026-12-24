
USE employee_management_db;

-- ==========================================
-- DAY 08: SQL FUNCTIONS
-- Topics: String, Numeric, Date, NULL, CASE
-- ==========================================


-- SECTION A: STRING FUNCTIONS

-- Q1. Display employee names in uppercase
SELECT UPPER(Name)
FROM Employees;

-- Q2. Display lowercase employee names and cities
SELECT LOWER(Name), City
FROM Employees;

-- Q3. Display employee names and their lengths
SELECT Name, LENGTH(Name)
FROM Employees;

-- Q4. Combine employee name and city
SELECT CONCAT(Name, ' lives in ', City)
FROM Employees;


-- SECTION B: NUMERIC FUNCTIONS

-- Q5. Round employee salaries
SELECT Name, ROUND(Salary, 0)
FROM Employees;

-- Q6. Ceiling of salary divided by 1000
SELECT Name, CEIL(Salary / 1000)
FROM Employees;

-- Q7. Floor of salary divided by 1000
SELECT Name, FLOOR(Salary / 1000)
FROM Employees;

-- Q8. Absolute difference from 40000
SELECT Name, ABS(Salary - 40000)
FROM Employees;


-- SECTION C: DATE FUNCTIONS

-- Q9. Current date and time
SELECT NOW();

-- Q10. Current date
SELECT CURDATE();

-- Q11. Days between attendance date and current date
SELECT
    Attendance_Date,
    DATEDIFF(CURDATE(), Attendance_Date)
FROM Attendance;

-- Q12. Extract year and month from payroll date
SELECT
    Pay_Date,
    YEAR(Pay_Date),
    MONTH(Pay_Date)
FROM Payroll;


-- SECTION D: NULL HANDLING

-- Q13. Employees whose salary is NULL
SELECT *
FROM Employees
WHERE Salary IS NULL;

-- Q14. Employees whose city is NOT NULL
SELECT *
FROM Employees
WHERE City IS NOT NULL;

-- Q15. Replace NULL bonus with zero
SELECT
    Payroll_ID,
    IFNULL(Bonus, 0)
FROM Payroll;

-- Q16. Replace NULL leave status with Pending
SELECT
    Leave_ID,
    COALESCE(Status, 'Pending')
FROM Leave_Requests;


-- SECTION E: CASE STATEMENT

-- Q17. Categorize employees by salary
SELECT
    Name,
    Salary,
    CASE
        WHEN Salary >= 50000 THEN 'High'
        WHEN Salary >= 35000 THEN 'Medium'
        ELSE 'Low'
    END AS Salary_Category
FROM Employees;

-- Q18. Categorize attendance status
SELECT
    Attendance_ID,
    Status,
    CASE
        WHEN Status = 'Present' THEN 'Attended'
        WHEN Status = 'Absent' THEN 'Not Attended'
        WHEN Status = 'Leave' THEN 'On Leave'
        ELSE 'Unknown'
    END AS Attendance_Result
FROM Attendance;

-- Q19. Count Present and Absent records separately
SELECT
    COUNT(
        CASE WHEN Status = 'Present' THEN 1 END
    ) AS Present_Count,
    COUNT(
        CASE WHEN Status = 'Absent' THEN 1 END
    ) AS Absent_Count
FROM Attendance;

-- Q20. Sort employees by salary category
SELECT
    Name,
    Salary
FROM Employees
ORDER BY
    CASE
        WHEN Salary >= 50000 THEN 1
        WHEN Salary >= 35000 THEN 2
        ELSE 3
    END,
    Salary DESC;
