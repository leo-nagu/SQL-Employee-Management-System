
USE employee_management_db;

-- ==========================================
-- DAY 13: STORED PROCEDURES, INDEXES,
--         AND TRANSACTIONS
-- ==========================================


-- SECTION A: STORED PROCEDURES

-- Q1. Get All Employees
DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employees;
END //

DELIMITER ;

CALL GetAllEmployees();


-- Q2. Get Employee By ID
DELIMITER //

CREATE PROCEDURE GetEmployeeByID(IN emp_id INT)
BEGIN
    SELECT *
    FROM Employees
    WHERE Emp_ID = emp_id;
END //

DELIMITER ;


-- Q3. Get Employees By Department
DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_id INT)
BEGIN
    SELECT *
    FROM Employees
    WHERE Department_ID = dept_id;
END //

DELIMITER ;


-- Q4. Get High Salary Employees
DELIMITER //

CREATE PROCEDURE GetHighSalaryEmployees()
BEGIN
    SELECT *
    FROM Employees
    WHERE Salary > 40000;
END //

DELIMITER ;


-- Q5. Get Employee Count Using OUT
DELIMITER //

CREATE PROCEDURE GetEmployeeCount(OUT total INT)
BEGIN
    SELECT COUNT(*)
    INTO total
    FROM Employees;
END //

DELIMITER ;

CALL GetEmployeeCount(@total);
SELECT @total;


-- ==========================================
-- SECTION B: INDEXES
-- ==========================================

-- Q6. Create Index on City
CREATE INDEX idx_emp_city
ON Employees(City);


-- Q7. Composite Index
CREATE INDEX idx_dept_salary
ON Employees(Department_ID, Salary);


-- Q8. Display Indexes
SHOW INDEX FROM Employees;


-- Q9. Drop Index
DROP INDEX idx_emp_city
ON Employees;


-- Q10. EXPLAIN Query
EXPLAIN
SELECT *
FROM Employees
WHERE Salary > 40000;


-- ==========================================
-- SECTION C: TRANSACTIONS
-- ==========================================

-- Q11. COMMIT
START TRANSACTION;

UPDATE Employees
SET Salary = 40000
WHERE Emp_ID = 1;

COMMIT;


-- Q12. ROLLBACK
START TRANSACTION;

UPDATE Employees
SET Salary = 50000
WHERE Emp_ID = 2;

ROLLBACK;


-- Q13. Insert Employee and Commit
START TRANSACTION;

INSERT INTO Employees
(Name, Age, Salary, Department_ID, City)
VALUES
('Karthik', 25, 35000, 1, 'Chennai');

COMMIT;


-- Q14. Delete and Rollback
START TRANSACTION;

DELETE FROM Employees
WHERE Emp_ID = 10;

ROLLBACK;


-- Q15. SAVEPOINT
START TRANSACTION;

UPDATE Employees
SET Salary = 40000
WHERE Emp_ID = 3;

SAVEPOINT sp1;

UPDATE Employees
SET Salary = 45000
WHERE Emp_ID = 4;

ROLLBACK TO sp1;

COMMIT;


-- ==========================================
-- SECTION D: REAL-WORLD PRACTICAL
-- ==========================================

-- Q16. Department Employees
DELIMITER //

CREATE PROCEDURE GetDepartmentEmployees(IN dept_id INT)
BEGIN
    SELECT
        e.Name,
        e.Salary,
        d.Department_Name
    FROM Employees e
    INNER JOIN Departments d
        ON e.Department_ID = d.Department_ID
    WHERE d.Department_ID = dept_id;
END //

DELIMITER ;


-- Q17. Department Average Salary
DELIMITER //

CREATE PROCEDURE GetDepartmentAverageSalary(IN dept_id INT)
BEGIN
    SELECT AVG(Salary) AS average_salary
    FROM Employees
    WHERE Department_ID = dept_id;
END //

DELIMITER ;


-- Q18. Index on Age
CREATE INDEX idx_emp_age
ON Employees(Age);

SELECT *
FROM Employees
WHERE Age > 25;


-- Q19. Transaction with SAVEPOINT
START TRANSACTION;

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Emp_ID = 5;

SAVEPOINT sp1;

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Emp_ID = 6;

ROLLBACK TO sp1;

COMMIT;


-- Q20. Get Salary By Employee ID
DELIMITER //

CREATE PROCEDURE GetSalaryByID(
    IN p_emp_id INT,
    OUT p_salary DECIMAL(10,2)
)
BEGIN
    SELECT Salary
    INTO p_salary
    FROM Employees
    WHERE Emp_ID = p_emp_id;
END //

DELIMITER ;

CALL GetSalaryByID(1, @salary);
SELECT @salary;

-- ==========================================
-- DAY 13 COMPLETED
-- ==========================================
