USE EmployeeDB;
GO

-- Q1
DELETE FROM Employees
WHERE EmployeeName = 'Neha';
GO

-- Q2
DELETE FROM Employees
WHERE IsActive = 0;
GO

-- Q3
DELETE FROM Employees
WHERE Salary < 45000;
GO

-- Q4
DELETE FROM Employees
WHERE Department = 'Finance';
GO

SELECT * FROM Employees;
GO
