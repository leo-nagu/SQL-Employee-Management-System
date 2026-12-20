
USE employee_management_db;

-- 1. Check Employees table structure
DESC Employees;

-- 2. Check Departments table structure
DESC Departments;

-- 3. View Employees table constraints
SHOW CREATE TABLE Employees;

-- 4. View Departments table constraints
SHOW CREATE TABLE Departments;

-- 5. Create a table with NOT NULL constraint
CREATE TABLE IF NOT EXISTS Student_Details (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL
);

-- 6. Create a table with UNIQUE constraint
CREATE TABLE IF NOT EXISTS User_Accounts (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    Email VARCHAR(100) UNIQUE
);

-- 7. Create a table with CHECK constraint
CREATE TABLE IF NOT EXISTS Products (
    Product_ID INT PRIMARY KEY AUTO_INCREMENT,
    Product_Name VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) CHECK (Price > 0)
);

-- 8. Create a table with DEFAULT constraint
CREATE TABLE IF NOT EXISTS Leave_Status (
    Leave_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT,
    Status VARCHAR(20) DEFAULT 'Pending'
);

-- 9. Create a table with FOREIGN KEY
CREATE TABLE IF NOT EXISTS Employee_Projects (
    Project_ID INT PRIMARY KEY AUTO_INCREMENT,
    Project_Name VARCHAR(100) NOT NULL,
    Emp_ID INT,
    FOREIGN KEY (Emp_ID) REFERENCES Employees(Emp_ID)
);

-- 10. Create a table with COMPOSITE PRIMARY KEY
CREATE TABLE IF NOT EXISTS Employee_Attendance_Demo (
    Emp_ID INT,
    Attendance_Date DATE,
    Status VARCHAR(20),
    PRIMARY KEY (Emp_ID, Attendance_Date),
    FOREIGN KEY (Emp_ID) REFERENCES Employees(Emp_ID)
);

-- 11. Insert student data
INSERT INTO Student_Details
(Student_ID, Student_Name)
VALUES
(101, 'Arun'),
(102, 'Ravi');

-- 12. Insert user data
INSERT INTO User_Accounts (Email)
VALUES ('arun@gmail.com');

-- 13. Insert product data
INSERT INTO Products (Product_Name, Price)
VALUES ('Laptop', 55000);

-- 14. Insert leave status without specifying Status
INSERT INTO Leave_Status (Emp_ID)
VALUES (1);

-- 15. Insert employee project
INSERT INTO Employee_Projects (Project_Name, Emp_ID)
VALUES ('AI Project', 1);

-- 16. View inserted data
SELECT * FROM Student_Details;
SELECT * FROM User_Accounts;
SELECT * FROM Products;
SELECT * FROM Leave_Status;
SELECT * FROM Employee_Projects;

-- 17. View Employee Attendance structure
DESC Employee_Attendance_Demo;
