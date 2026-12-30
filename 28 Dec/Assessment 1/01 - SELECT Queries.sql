USE EmployeeDB;
GO

-- Q1
SELECT *
FROM Employees;
GO

-- Q2
SELECT EmployeeName, Salary
FROM Employees;
GO

-- Q3
SELECT *
FROM Employees
WHERE Department = 'IT';
GO

-- Q4
SELECT *
FROM Employees
WHERE Salary > 50000;
GO

-- Q5
SELECT *
FROM Employees
WHERE City = 'Hyderabad';
GO

-- Q6
SELECT *
FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;
GO

-- Q7
SELECT *
FROM Employees
WHERE EmployeeName LIKE 'A%';
GO

-- Q8
SELECT *
FROM Employees
WHERE Department IN ('IT', 'HR');
GO

-- Q9
SELECT *
FROM Employees
WHERE JoiningDate > '2023-01-01';
GO

-- Q10
SELECT *
FROM Employees
ORDER BY Salary DESC;
GO

-- Q11
SELECT TOP 3 *
FROM Employees
ORDER BY Salary DESC;
GO

-- Q12
SELECT DISTINCT Department
FROM Employees;
GO

-- Q13
SELECT *
FROM Employees
WHERE Department = 'IT'
  AND Salary > 60000;
GO

-- Q14
SELECT *
FROM Employees
WHERE Department <> 'Sales';
GO

-- Q15
SELECT *
FROM Employees
WHERE EmployeeName LIKE '%a';
GO
