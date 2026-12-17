
USE employee_management_db;

-- 1. Departments
INSERT INTO Departments
(Department_Name, Location)
VALUES
('IT', 'Chennai'),
('HR', 'Coimbatore'),
('AI', 'Bangalore'),
('Finance', 'Mumbai'),
('Data Science', 'Hyderabad');

-- 2. Employees
INSERT INTO Employees
(Name, Age, Salary, Department_ID, City)
VALUES
('Arun', 24, 35000, 1, 'Chennai'),
('Ravi', 27, 45000, 2, 'Coimbatore'),
('Kavin', 23, 30000, 3, 'Bangalore'),
('Rahul', 29, 55000, 1, 'Chennai'),
('Nagu', 22, 28000, 5, 'Hyderabad'),
('Priya', 26, 42000, 2, 'Coimbatore'),
('Divya', 25, 38000, 3, 'Bangalore'),
('Vijay', 30, 60000, 4, 'Mumbai'),
('Ajay', 28, 48000, 1, 'Chennai'),
('Sneha', 24, 32000, 5, 'Hyderabad');

-- 3. Attendance
INSERT INTO Attendance
(Emp_ID, Attendance_Date, Status, Check_In, Check_Out)
VALUES
(1, '2026-12-01', 'Present', '09:00:00', '18:00:00'),
(2, '2026-12-01', 'Present', '09:15:00', '18:00:00'),
(3, '2026-12-01', 'Absent', NULL, NULL),
(4, '2026-12-01', 'Present', '09:00:00', '18:10:00'),
(5, '2026-12-01', 'Leave', NULL, NULL),
(6, '2026-12-01', 'Present', '09:05:00', '18:00:00'),
(7, '2026-12-01', 'Present', '09:00:00', '18:00:00'),
(8, '2026-12-01', 'Present', '08:55:00', '18:00:00'),
(9, '2026-12-01', 'Absent', NULL, NULL),
(10, '2026-12-01', 'Present', '09:10:00', '18:00:00');

-- 4. Payroll
INSERT INTO Payroll
(Emp_ID, Salary, Bonus, Deduction, Pay_Date)
VALUES
(1, 35000, 2000, 500, '2026-12-01'),
(2, 45000, 3000, 1000, '2026-12-01'),
(3, 30000, 1500, 500, '2026-12-01'),
(4, 55000, 5000, 1000, '2026-12-01'),
(5, 28000, 1000, 300, '2026-12-01'),
(6, 42000, 2500, 500, '2026-12-01'),
(7, 38000, 2000, 400, '2026-12-01'),
(8, 60000, 6000, 1500, '2026-12-01'),
(9, 48000, 3500, 800, '2026-12-01'),
(10, 32000, 1500, 300, '2026-12-01');

-- 5. Leave Requests
INSERT INTO Leave_Requests
(Emp_ID, Leave_Type, Start_Date, End_Date, Status)
VALUES
(1, 'Casual Leave', '2026-12-10', '2026-12-11', 'Approved'),
(2, 'Sick Leave', '2026-12-12', '2026-12-12', 'Pending'),
(3, 'Earned Leave', '2026-12-15', '2026-12-17', 'Approved'),
(4, 'Casual Leave', '2026-12-20', '2026-12-20', 'Rejected'),
(5, 'Sick Leave', '2026-12-22', '2026-12-23', 'Pending');

-- 6. Performance
INSERT INTO Performance
(Emp_ID, Review_Date, Rating, Comments)
VALUES
(1, '2026-12-01', 4.5, 'Excellent coding skills'),
(2, '2026-12-01', 4.2, 'Good performance'),
(3, '2026-12-01', 3.8, 'Improving technical skills'),
(4, '2026-12-01', 4.7, 'Excellent team leader'),
(5, '2026-12-01', 4.0, 'Good employee'),
(6, '2026-12-01', 4.3, 'Good communication'),
(7, '2026-12-01', 4.1, 'Consistent performance'),
(8, '2026-12-01', 4.8, 'Outstanding performance'),
(9, '2026-12-01', 4.4, 'Strong problem solving'),
(10, '2026-12-01', 3.9, 'Good progress');

-- 7. Job Roles
INSERT INTO Job_Roles
(Role_Title, Description)
VALUES
('Python Developer', 'Backend development'),
('AI Engineer', 'AI model development'),
('Data Analyst', 'Data analysis'),
('HR Executive', 'Human resource management'),
('Finance Analyst', 'Financial reporting');

-- Verify records
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Attendance;
SELECT * FROM Payroll;
SELECT * FROM Leave_Requests;
SELECT * FROM Performance;
SELECT * FROM Job_Roles;
