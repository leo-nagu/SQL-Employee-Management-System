USE employee_management_db;

-- 1. CROSS JOIN: Employees and Departments
SELECT
    e.Name,
    d.Department_Name
FROM Employees e
CROSS JOIN Departments d;


-- 2. CROSS JOIN: Employees and Job Roles
SELECT
    e.Name,
    j.Role_Title
FROM Employees e
CROSS JOIN Job_Roles j;


-- 3. CROSS JOIN: Count all combinations
SELECT COUNT(*) AS Total_Combinations
FROM Employees
CROSS JOIN Departments;


-- 4. SELF JOIN: Employees in the same department
SELECT
    e1.Name,
    e2.Name,
    e1.Department_ID
FROM Employees e1
INNER JOIN Employees e2
ON e1.Department_ID = e2.Department_ID
WHERE e1.Emp_ID < e2.Emp_ID;


-- 5. SELF JOIN: Employees in the same city
SELECT
    e1.Name,
    e2.Name,
    e1.City
FROM Employees e1
INNER JOIN Employees e2
ON e1.City = e2.City
WHERE e1.Emp_ID < e2.Emp_ID;


-- 6. SELF JOIN: Compare employee salaries
SELECT
    e1.Name,
    e2.Name,
    e1.Salary,
    e2.Salary
FROM Employees e1
INNER JOIN Employees e2
ON e1.Department_ID = e2.Department_ID
WHERE e1.Salary > e2.Salary;


-- 7. Multiple JOIN: Employees and Departments
SELECT
    e.Name,
    d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;


-- 8. Multiple JOIN: Employees, Departments and Attendance
SELECT
    e.Name,
    d.Department_Name,
    a.Status
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
INNER JOIN Attendance a
ON e.Emp_ID = a.Emp_ID;


-- 9. Multiple JOIN: Employees, Departments and Payroll
SELECT
    e.Name,
    d.Department_Name,
    p.Bonus
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
INNER JOIN Payroll p
ON e.Emp_ID = p.Emp_ID;


-- 10. Multiple JOIN: Five tables
SELECT
    e.Name,
    d.Department_Name,
    a.Status,
    p.Bonus,
    pf.Rating
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
INNER JOIN Attendance a
ON e.Emp_ID = a.Emp_ID
INNER JOIN Payroll p
ON e.Emp_ID = p.Emp_ID
INNER JOIN Performance pf
ON e.Emp_ID = pf.Emp_ID;