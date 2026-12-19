
USE employee_management_db;

-- Q1: Select database
USE employee_management_db;

-- Q2: Count employees by city
SELECT City, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY City;

-- Q3: Total salary by department
SELECT Department_ID, SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department_ID
HAVING SUM(Salary) > 70000;

-- Q4: Cities with at least 2 employees
SELECT City, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY City
HAVING COUNT(*) >= 2;

-- Q5: Employee details for salary above 30000
SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       SUM(Salary) AS Total_Salary
FROM Employees
WHERE Salary > 30000
GROUP BY Department_ID;

-- Q6: Department salary report
SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department_ID
ORDER BY Total_Salary DESC;

-- Q7: Department aggregate report
SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       SUM(Salary) AS Total_Salary,
       AVG(Salary) AS Average_Salary,
       MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY Department_ID;

-- Q8: Conditional aggregation
SELECT Department_ID,
       SUM(CASE
               WHEN Salary > 40000 THEN 1
               ELSE 0
           END) AS High_Salary_Employees
FROM Employees
GROUP BY Department_ID;

-- Q9: Departments meeting salary and employee conditions
SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       AVG(Salary) AS Average_Salary
FROM Employees
WHERE Salary > 30000
GROUP BY Department_ID
HAVING AVG(Salary) > 35000
   AND COUNT(*) >= 2;

-- Q10: Department salary summary
SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       SUM(Salary) AS Total_Salary,
       AVG(Salary) AS Average_Salary
FROM Employees
WHERE Salary > 30000
GROUP BY Department_ID
HAVING COUNT(*) > 1
ORDER BY Average_Salary DESC;
