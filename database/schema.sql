
CREATE DATABASE IF NOT EXISTS employee_management_db;

USE employee_management_db;

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Age INT,
    Salary DECIMAL(10,2),
    Department_ID INT,
    City VARCHAR(50),

    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID)
);


-- EMPLOYEE MANAGEMENT SYSTEM
-- Database Schema

CREATE DATABASE IF NOT EXISTS employee_management_db;
USE employee_management_db;

-- 1. Departments Table
CREATE TABLE IF NOT EXISTS Departments (
    Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

-- 2. Employees Table
CREATE TABLE IF NOT EXISTS Employees (
    Emp_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Age INT,
    Salary DECIMAL(10,2),
    Department_ID INT,
    City VARCHAR(50),
    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);

-- 3. Attendance Table
CREATE TABLE IF NOT EXISTS Attendance (
    Attendance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(20),
    Check_In TIME,
    Check_Out TIME,
    FOREIGN KEY (Emp_ID)
        REFERENCES Employees(Emp_ID)
);

-- 4. Payroll Table
CREATE TABLE IF NOT EXISTS Payroll (
    Payroll_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT NOT NULL,
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2) DEFAULT 0,
    Deduction DECIMAL(10,2) DEFAULT 0,
    Pay_Date DATE,
    FOREIGN KEY (Emp_ID)
        REFERENCES Employees(Emp_ID)
);

-- 5. Leave Requests Table
CREATE TABLE IF NOT EXISTS Leave_Requests (
    Leave_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT NOT NULL,
    Leave_Type VARCHAR(50),
    Start_Date DATE,
    End_Date DATE,
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (Emp_ID)
        REFERENCES Employees(Emp_ID)
);

-- 6. Performance Table
CREATE TABLE IF NOT EXISTS Performance (
    Performance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT NOT NULL,
    Review_Date DATE,
    Rating DECIMAL(3,1),
    Comments VARCHAR(255),
    FOREIGN KEY (Emp_ID)
        REFERENCES Employees(Emp_ID)
);

-- 7. Job Roles Table
CREATE TABLE IF NOT EXISTS Job_Roles (
    Role_ID INT PRIMARY KEY AUTO_INCREMENT,
    Role_Title VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

-- Verify all tables
SHOW TABLES;



