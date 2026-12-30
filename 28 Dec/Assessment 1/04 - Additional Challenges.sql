USE EmployeeDB;
GO

-- Q1
SELECT COUNT(*) AS TotalEmployees
FROM Employees;
GO

-- Q2
SELECT MAX(Salary) AS HighestSalary,
       MIN(Salary) AS LowestSalary
FROM Employees;
GO

-- Q3
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
GO

-- Q4
SELECT SUM(Salary) AS TotalMonthlySalary
FROM Employees;
GO

-- Q5
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;
GO

-- Q6
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;
GO

-- Q7
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;
GO

-- Q8
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);
GO
