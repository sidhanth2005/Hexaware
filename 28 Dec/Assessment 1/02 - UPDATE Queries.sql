USE EmployeeDB;
GO

-- Q1
UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';
GO

-- Q2
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';
GO

-- Q3
UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';
GO

-- Q4
UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';
GO

-- Q5
UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';
GO

-- Q6
UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;
GO

-- Q7
UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';
GO

SELECT * FROM Employees;
GO
